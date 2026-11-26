codeunit 50203 "Validate Excess Amount-Receipt"
{
    Permissions = tabledata "Cust. Ledger Entry" = rimd;

    var
        Applied_CustLedgerEntries: Record "Cust. Ledger Entry";
        Error001Err: Label 'The inserted Excess Amount is more than the Excess Amount Limit. The Excess Amount limit is %1.', Comment = '%1=ExcessAmountLimit';
        InsertedExcessAmount: Decimal;
        Heading: Text[50];
        Text000: Label 'Document';

    procedure ValidateExcessAmount(Rec: Record "Cust. Ledger Entry")
    begin
        if Rec."Excess Amount" < 0 then
            Error('The Excess Amount Must have a positive value.');
        InsertedExcessAmount := Rec."Excess Amount";

        Clear(Applied_CustLedgerEntries);
        if Applied_CustLedgerEntries.Get(Rec."Entry No.") then;

        FindOrgCustomerLedgerentry(Rec);
    end;

    local procedure FindOrgCustomerLedgerentry(Var Rec: Record "Cust. Ledger Entry")
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";

    begin
        //DD - For Get Applied Entries - START
        Rec.Reset();
        if Rec."Entry No." <> 0 then begin
            CreateCustLedgEntry := Rec;
            if CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateCustLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateCustLedgEntry."Document No.";

            DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
            DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
            DtldCustLedgEntry1.SetRange(Unapplied, false);
            if DtldCustLedgEntry1.Find('-') then
                repeat
                    if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                       DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                    then begin
                        DtldCustLedgEntry2.Init();
                        DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                        DtldCustLedgEntry2.SetRange(
                          "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                        DtldCustLedgEntry2.SetRange(Unapplied, false);
                        if DtldCustLedgEntry2.Find('-') then
                            repeat
                                if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                                   DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldCustLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldCustLedgEntry1.Next() = 0;
            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateCustLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateCustLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateCustLedgEntry."Entry No.");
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

                if (Rec."Document Type" = Rec."Document Type"::"Rec. Allocation") and (Applied_CustLedgerEntries."Document Type" = Applied_CustLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Rec_Allocation_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::Payment) and (Applied_CustLedgerEntries."Document Type" = Applied_CustLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::"Credit Memo") and (Applied_CustLedgerEntries."Document Type" = Applied_CustLedgerEntries."Document Type"::Invoice) then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

                if (Rec."Document Type" = Rec."Document Type"::Refund) and (Applied_CustLedgerEntries."Document Type" = Applied_CustLedgerEntries."Document Type"::"Credit Memo") then
                    FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec);

            until Rec.Next() = 0;
    end;

    local procedure FindAndUpdateExcessAmountLimitfor_Rec_Allocation_And_Invoice(Rec: Record "Cust. Ledger Entry")
    var
        ReceiptAllocationHeader: Record "Receipt Allocation Header";
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        ExcessAmountLimit: Decimal;
    begin
        ExcessAmountLimit := 0;
        ReceiptAllocationHeader.Reset();
        ReceiptAllocationHeader.SetRange(Posted, true);
        ReceiptAllocationHeader.SetRange("No.", Rec."Document No.");
        ReceiptAllocationHeader.SetRange("Customer Code", Rec."Customer No.");
        if ReceiptAllocationHeader.FindFirst() then begin
            ReceiptAllocationLines.Reset();
            ReceiptAllocationLines.SetRange("Header No.", ReceiptAllocationHeader."No.");
            ReceiptAllocationLines.SetRange("Allocation Type", ReceiptAllocationHeader."Allocation Type");
            ReceiptAllocationLines.SetRange("Document Type", ReceiptAllocationLines."Document Type"::Payment);
            ReceiptAllocationLines.SetRange(Selected, true);
            if ReceiptAllocationLines.FindSet() then begin
                ReceiptAllocationLines.CalcSums("Remaning Amount (LCY)", "Apply to Amount (LCY)");
                ExcessAmountLimit := ((ReceiptAllocationLines."Remaning Amount (LCY)" + ReceiptAllocationLines."Apply to Amount (LCY)") * -1);
                if InsertedExcessAmount > ExcessAmountLimit then
                    Error(Error001Err, ExcessAmountLimit);
                GetAndComparewithAllAppliedEntries(Rec, ExcessAmountLimit, InsertedExcessAmount);
            end;
        end;
    end;

    local procedure GetAndComparewithAllAppliedEntries(Var Rec: Record "Cust. Ledger Entry"; ExcessAmountLimit: Decimal; NewExcessAmount: Decimal)
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        CustLedgEntry: Record "Cust. Ledger Entry";
        TotalExcessAmount: Decimal;
        AppliedFilters: Text;
        Heading: Text[50];
        Text000: Label 'Document';
    begin
        //DD - For Get Applied Entries - START
        TotalExcessAmount := 0;

        Rec.Reset();
        if Rec."Entry No." <> 0 then begin
            CreateCustLedgEntry := Rec;
            if CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateCustLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateCustLedgEntry."Document No.";

            DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
            DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
            DtldCustLedgEntry1.SetRange(Unapplied, false);
            if DtldCustLedgEntry1.Find('-') then
                repeat
                    if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                       DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                    then begin
                        DtldCustLedgEntry2.Init();
                        DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                        DtldCustLedgEntry2.SetRange(
                          "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                        DtldCustLedgEntry2.SetRange(Unapplied, false);
                        if DtldCustLedgEntry2.Find('-') then
                            repeat
                                if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                                   DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldCustLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldCustLedgEntry1.Next() = 0;
            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateCustLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateCustLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateCustLedgEntry."Entry No.");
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
                CustLedgEntry.Reset();
                CustLedgEntry.SetRange("Entry No.", Rec."Entry No.");
                if CustLedgEntry.FindFirst() then
                    TotalExcessAmount += CustLedgEntry."Excess Amount";
            until Rec.Next() = 0;

        ExcessAmountLimit := ExcessAmountLimit - TotalExcessAmount;

        if NewExcessAmount > ExcessAmountLimit then
            Error(Error001Err, ExcessAmountLimit);
    end;

    local procedure FindAndUpdateExcessAmountLimitfor_Payment_And_Invoice(Rec: Record "Cust. Ledger Entry")
    var
        OrgCustLedgerEntry: Record "Cust. Ledger Entry";
        Amount_Applied_Customer: Page "Amount Applied - Customer";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        CustLedgEntry: Record "Cust. Ledger Entry";
        TotalAppliedAmount: Decimal;
        TotalExcessAmount: Decimal;
        AppliedFilters: Text;
        Heading: Text[50];
        Text000: Label 'Document';
    begin
        //DD - For Get Applied Entries - START
        OrgCustLedgerEntry.Reset();
        OrgCustLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
        if OrgCustLedgerEntry.FindFirst() then;
        TotalAppliedAmount := 0;
        TotalExcessAmount := 0;

        Rec.Reset();
        if Rec."Entry No." <> 0 then begin
            CreateCustLedgEntry := Rec;
            if CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::" " then
                Heading := Text000
            else
                Heading := Format(CreateCustLedgEntry."Document Type");
            Heading := Heading + ' ' + CreateCustLedgEntry."Document No.";

            DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
            DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
            DtldCustLedgEntry1.SetRange(Unapplied, false);
            if DtldCustLedgEntry1.Find('-') then
                repeat
                    if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                       DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                    then begin
                        DtldCustLedgEntry2.Init();
                        DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                        DtldCustLedgEntry2.SetRange(
                          "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                        DtldCustLedgEntry2.SetRange(Unapplied, false);
                        if DtldCustLedgEntry2.Find('-') then
                            repeat
                                if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                                   DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                                then begin
                                    Rec.SetCurrentKey("Entry No.");
                                    Rec.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                    if Rec.Find('-') then
                                        Rec.Mark(true);
                                end;
                            until DtldCustLedgEntry2.Next() = 0;
                    end else begin
                        Rec.SetCurrentKey("Entry No.");
                        Rec.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        if Rec.Find('-') then
                            Rec.Mark(true);
                    end;
                until DtldCustLedgEntry1.Next() = 0;
            Rec.SetCurrentKey("Entry No.");
            Rec.SetRange("Entry No.");

            if CreateCustLedgEntry."Closed by Entry No." <> 0 then begin
                Rec."Entry No." := CreateCustLedgEntry."Closed by Entry No.";
                Rec.Mark(true);
            end;

            Rec.SetCurrentKey("Closed by Entry No.");
            Rec.SetRange("Closed by Entry No.", CreateCustLedgEntry."Entry No.");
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
                CustLedgEntry.Reset();
                CustLedgEntry.SetRange("Entry No.", Rec."Entry No.");
                if CustLedgEntry.FindFirst() then begin
                    TotalAppliedAmount += CustLedgEntry."Amount Applied (LCY)";
                end;
            until Rec.Next() = 0;

        if Rec."Transection Amount" < (TotalAppliedAmount + InsertedExcessAmount) then
            Error(Error001Err, Rec."Transection Amount");
    end;
}