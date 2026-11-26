codeunit 50205 "Validate Excess Amount-Payment"
{
    Permissions = tabledata "Vendor Ledger Entry" = rimd;

    var
        Applied_VendorLedgerEntries: Record "Vendor Ledger Entry";
        Error001Err: Label 'The inserted Excess Amount is more than the Excess Amount Limit. The Excess Amount limit is %1.', Comment = '%1=ExcessAmountLimit';
        InsertedExcessAmount: Decimal;
        Heading: Text[50];
        Text000: Label 'Document';

    procedure ValidateExcessAmount(Rec: Record "Vendor Ledger Entry")
    begin
        if Rec."Excess Amount" < 0 then
            Error('The Excess Amount Must have a positive value.');
        InsertedExcessAmount := Rec."Excess Amount";

        Clear(Applied_VendorLedgerEntries);
        if Applied_VendorLedgerEntries.Get(Rec."Entry No.") then;

        FindOrgVendorLedgerentry(Rec);
    end;

    local procedure FindOrgVendorLedgerentry(Var Rec: Record "Vendor Ledger Entry")
    var
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
        CreateVendLedgEntry: Record "Vendor Ledger Entry";
    begin
        //DD - For Get Applied Entries - START
        Rec.Reset();
        if Rec."Entry No." <> 0 then begin
            CreateVendLedgEntry := Rec;
            if CreateVendLedgEntry."Document Type" = CreateVendLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateVendLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateVendLedgEntry."Document No.";

            DtldVendLedgEntry1.SetCurrentKey("Vendor Ledger Entry No.");
            DtldVendLedgEntry1.SetRange("Vendor Ledger Entry No.", CreateVendLedgEntry."Entry No.");
            DtldVendLedgEntry1.SetRange(Unapplied, false);
            if DtldVendLedgEntry1.Find('-') then
                repeat
                    if DtldVendLedgEntry1."Vendor Ledger Entry No." =
                       DtldVendLedgEntry1."Applied Vend. Ledger Entry No."
                    then begin
                        DtldVendLedgEntry2.Init();
                        DtldVendLedgEntry2.SetCurrentKey("Applied Vend. Ledger Entry No.", "Entry Type");
                        DtldVendLedgEntry2.SetRange(
                          "Applied Vend. Ledger Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        DtldVendLedgEntry2.SetRange("Entry Type", DtldVendLedgEntry2."Entry Type"::Application);
                        DtldVendLedgEntry2.SetRange(Unapplied, false);
                        if DtldVendLedgEntry2.Find('-') then
                            repeat
                                if DtldVendLedgEntry2."Vendor Ledger Entry No." <>
                                   DtldVendLedgEntry2."Applied Vend. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldVendLedgEntry2."Vendor Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldVendLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldVendLedgEntry1.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateVendLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateVendLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateVendLedgEntry."Entry No.");
            if Rec.Find('-') then
                repeat
                    Rec.Mark(true);
                until Rec.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Closed by Entry No.");
        end;

        Rec.MarkedOnly(true);
        //DD - For Get Applied Entries - END
        if Rec.FindSet() then
            repeat

                if (Rec."Document Type" = Rec."Document Type"::"Pay. Allocation") and (Applied_VendorLedgerEntries."Document Type" = Applied_VendorLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Pay_Allocation_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::Payment) and (Applied_VendorLedgerEntries."Document Type" = Applied_VendorLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::"Credit Memo") and (Applied_VendorLedgerEntries."Document Type" = Applied_VendorLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::Refund) and (Applied_VendorLedgerEntries."Document Type" = Applied_VendorLedgerEntries."Document Type"::"Credit Memo") then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

            until Rec.Next() = 0;
    end;

    local procedure FindAndUpdateExcessAmountLimitfor_Pay_Allocation_And_Invoice(Rec: Record "Vendor Ledger Entry")
    var
        PaymentAllocationHeader: Record "Payment Allocation Header";
        PaymentAllocationLines: Record "Payment Allocation Lines";
        ExcessAmountLimit: Decimal;
    begin
        ExcessAmountLimit := 0;
        PaymentAllocationHeader.Reset();
        PaymentAllocationHeader.SetRange(Posted, true);
        PaymentAllocationHeader.SetRange("No.", Rec."Document No.");
        PaymentAllocationHeader.SetRange("Vendor Code", Rec."Vendor No.");
        if PaymentAllocationHeader.FindFirst() then begin
            PaymentAllocationLines.Reset();
            PaymentAllocationLines.SetRange("Header No.", PaymentAllocationHeader."No.");
            PaymentAllocationLines.SetRange("Allocation Type", PaymentAllocationHeader."Allocation Type");
            PaymentAllocationLines.SetRange("Document Type", PaymentAllocationLines."Document Type"::Payment);
            PaymentAllocationLines.SetRange(Selected, true);
            if PaymentAllocationLines.FindSet() then begin
                PaymentAllocationLines.CalcSums("Remaning Amount (LCY)", "Apply to Amount (LCY)");
                ExcessAmountLimit := ((PaymentAllocationLines."Remaning Amount (LCY)" + PaymentAllocationLines."Apply to Amount (LCY)") * -1);
                if InsertedExcessAmount > ExcessAmountLimit then
                    Error(Error001Err, ExcessAmountLimit);
                GetAndComparewithAllAppliedEntries(Rec, ExcessAmountLimit, InsertedExcessAmount);
            end;
        end;
    end;

    local procedure GetAndComparewithAllAppliedEntries(Var Rec: Record "Vendor Ledger Entry"; ExcessAmountLimit: Decimal; NewExcessAmount: Decimal)
    var
        CreateVendLedgEntry: Record "Vendor Ledger Entry";
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        TotalExcessAmount: Decimal;
    begin
        TotalExcessAmount := 0;

        //DD - For Get Applied Entries - START
        Rec.Reset();

        if Rec."Entry No." <> 0 then begin
            CreateVendLedgEntry := Rec;
            if CreateVendLedgEntry."Document Type" = CreateVendLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateVendLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateVendLedgEntry."Document No.";

            DtldVendLedgEntry1.SetCurrentKey("Vendor Ledger Entry No.");
            DtldVendLedgEntry1.SetRange("Vendor Ledger Entry No.", CreateVendLedgEntry."Entry No.");
            DtldVendLedgEntry1.SetRange(Unapplied, false);
            if DtldVendLedgEntry1.Find('-') then
                repeat
                    if DtldVendLedgEntry1."Vendor Ledger Entry No." =
                       DtldVendLedgEntry1."Applied Vend. Ledger Entry No."
                    then begin
                        DtldVendLedgEntry2.Init();
                        DtldVendLedgEntry2.SetCurrentKey("Applied Vend. Ledger Entry No.", "Entry Type");
                        DtldVendLedgEntry2.SetRange(
                          "Applied Vend. Ledger Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        DtldVendLedgEntry2.SetRange("Entry Type", DtldVendLedgEntry2."Entry Type"::Application);
                        DtldVendLedgEntry2.SetRange(Unapplied, false);
                        if DtldVendLedgEntry2.Find('-') then
                            repeat
                                if DtldVendLedgEntry2."Vendor Ledger Entry No." <>
                                   DtldVendLedgEntry2."Applied Vend. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldVendLedgEntry2."Vendor Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldVendLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldVendLedgEntry1.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateVendLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateVendLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateVendLedgEntry."Entry No.");
            if Rec.Find('-') then
                repeat
                    Rec.Mark(true);
                until Rec.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Closed by Entry No.");
        end;

        Rec.MarkedOnly(true);

        //DD - For Get Applied Entries - END
        if Rec.FindSet() then
            repeat
                VendorLedgerEntry.Reset();
                VendorLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
                if VendorLedgerEntry.FindFirst() then
                    TotalExcessAmount += VendorLedgerEntry."Excess Amount";
            until Rec.Next() = 0;

        ExcessAmountLimit := ExcessAmountLimit - TotalExcessAmount;

        if NewExcessAmount > ExcessAmountLimit then
            Error(Error001Err, ExcessAmountLimit);
    end;

    local procedure FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec: Record "Vendor Ledger Entry")
    var
        CreateVendLedgEntry: Record "Vendor Ledger Entry";
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
        VendorLedgEntry: Record "Vendor Ledger Entry";
        TotalAppliedAmount: Decimal;
    begin
        TotalAppliedAmount := 0;

        //DD - For Get Applied Entries - START
        Rec.Reset();

        if Rec."Entry No." <> 0 then begin
            CreateVendLedgEntry := Rec;
            if CreateVendLedgEntry."Document Type" = CreateVendLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateVendLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateVendLedgEntry."Document No.";

            DtldVendLedgEntry1.SetCurrentKey("Vendor Ledger Entry No.");
            DtldVendLedgEntry1.SetRange("Vendor Ledger Entry No.", CreateVendLedgEntry."Entry No.");
            DtldVendLedgEntry1.SetRange(Unapplied, false);
            if DtldVendLedgEntry1.Find('-') then
                repeat
                    if DtldVendLedgEntry1."Vendor Ledger Entry No." =
                       DtldVendLedgEntry1."Applied Vend. Ledger Entry No."
                    then begin
                        DtldVendLedgEntry2.Init();
                        DtldVendLedgEntry2.SetCurrentKey("Applied Vend. Ledger Entry No.", "Entry Type");
                        DtldVendLedgEntry2.SetRange(
                          "Applied Vend. Ledger Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        DtldVendLedgEntry2.SetRange("Entry Type", DtldVendLedgEntry2."Entry Type"::Application);
                        DtldVendLedgEntry2.SetRange(Unapplied, false);
                        if DtldVendLedgEntry2.Find('-') then
                            repeat
                                if DtldVendLedgEntry2."Vendor Ledger Entry No." <>
                                   DtldVendLedgEntry2."Applied Vend. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldVendLedgEntry2."Vendor Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldVendLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldVendLedgEntry1.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateVendLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateVendLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateVendLedgEntry."Entry No.");
            if Rec.Find('-') then
                repeat
                    Rec.Mark(true);
                until Rec.Next() = 0;

            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Closed by Entry No.");
        end;

        Rec.MarkedOnly(true);
        //DD - For Get Applied Entries - END

        if Rec.FindSet() then
            repeat
                VendorLedgEntry.Reset();
                VendorLedgEntry.SetRange("Entry No.", Rec."Entry No.");
                if VendorLedgEntry.FindFirst() then begin
                    TotalAppliedAmount += VendorLedgEntry."Amount Applied (LCY)";
                end;
            until Rec.Next() = 0;

        if Rec."Transection Amount" < (TotalAppliedAmount + InsertedExcessAmount) then
            Error(Error001Err, Rec."Transection Amount");
    end;
}