codeunit 50204 "Update Vendor Ledger Entries"
{
    Permissions = tabledata "Vendor Ledger Entry" = rimd;

    var
        AppliedEntries: Record "Vendor Ledger Entry";
        CreateVendLedgEntry: Record "Vendor Ledger Entry";
        Heading: Text[50];
        Text000: Label 'Document';

    procedure RecordChanged(Rec: Record "Vendor Ledger Entry"; xVendorLedgerEntry: Record "Vendor Ledger Entry") IsChanged: Boolean
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        if (Rec."Excess Amount" <> xVendorLedgerEntry."Excess Amount") then begin
            VendorLedgerEntry.Reset();
            VendorLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
            if VendorLedgerEntry.FindFirst() then begin
                VendorLedgerEntry.Validate("Excess Amount", Rec."Excess Amount");
                VendorLedgerEntry.Modify(true);
                UpdateReletedEntries(Rec, Rec."Excess Amount");
            end;
        end;
    end;

    procedure UpdateReletedEntries(Rec: Record "Vendor Ledger Entry"; ExcessAmount: Decimal)
    var
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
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
                if Rec."Excess Amount" <> ExcessAmount then begin
                    Rec."Excess Amount" := ExcessAmount;
                    Rec.Modify();
                end;
            until Rec.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", OnAfterInsertEvent, '', false, false)]
    procedure OnAfterInsertVendorLedgerEntryEvent(var Rec: Record "Vendor Ledger Entry")
    begin
        UpdateAppliedAmout(Rec);
        UpdateTransectionAmount(Rec);
    end;

    // DD- to Update the Transection Amount when the Vendor ledger entry is inserted - START
    procedure UpdateTransectionAmount(Rec: Record "Vendor Ledger Entry")
    var
        OrgVendorLedgerEntry: Record "Vendor Ledger Entry";
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
    begin
        OrgVendorLedgerEntry.Reset();
        OrgVendorLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
        if OrgVendorLedgerEntry.FindFirst() then;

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

        if Rec.FindSet() then
            repeat
                OrgVendorLedgerEntry.CalcFields("Original Amount");
                if Rec."Transection Amount" <> OrgVendorLedgerEntry."Original Amount" then begin
                    Rec.Validate("Transection Amount", OrgVendorLedgerEntry."Original Amount");
                    Rec.Modify();
                end;
            until Rec.Next() = 0;
    End;
    // DD- to Update the Transection Amount when the Vendor ledger entry is inserted - END

    procedure UpdateAppliedAmout(Rec: Record "Vendor Ledger Entry")
    var
        OrgVendorLedgerEntry: Record "Vendor Ledger Entry";
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
    begin
        //DD - For Get Applied Entries - START
        OrgVendorLedgerEntry.Reset();
        OrgVendorLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
        if OrgVendorLedgerEntry.FindFirst() then;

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

                AppliedEntries.Reset();
                AppliedEntries.SetRange("Entry No.", Rec."Entry No.");
                if AppliedEntries.FindSet() then begin

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Payment_And_Invoice(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Pay. Allocation") then
                        Updatefor_Payment_And_Pay_Allocation(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::"Pay. Allocation") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Pay_Allocation_And_Payment(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::"Pay. Allocation") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Pay_Allocation_And_Invoice(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Invoice_And_Payment(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Pay. Allocation") then
                        Updatefor_Invoice_And_Pay_Allocation(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Credit Memo") then
                        Updatefor_Invocie_And_Credit_Memo(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::"Credit Memo") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Credit_Memo_And_Invoice(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::"Credit Memo") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Refund) then
                        Updatefor_Credit_Memo_And_Refund(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Refund) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Credit Memo") then
                        Updatefor_Refund_And_Credit_Memo(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Refund) then
                        Updatefor_Payment_And_Refund(OrgVendorLedgerEntry, AppliedEntries);

                    if (OrgVendorLedgerEntry."Document Type" = OrgVendorLedgerEntry."Document Type"::Refund) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Refund_And_Payment(OrgVendorLedgerEntry, AppliedEntries);
                end;
            until Rec.Next() = 0;
    end;


    local procedure Updatefor_Payment_And_Invoice(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 1
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::Payment);
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Payment_And_Pay_Allocation(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 2
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Pay. Allocation");
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Pay_Allocation_And_Payment(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 3
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Pay. Allocation");
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Pay_Allocation_And_Invoice(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 4
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Pay. Allocation");
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invoice_And_Payment(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 5
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::Payment);
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invoice_And_Pay_Allocation(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 6
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Pay. Allocation");
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", VendorLedgerEntry."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invocie_And_Credit_Memo(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 7
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Credit Memo");
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Credit_Memo_And_Invoice(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 8
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Credit Memo");
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Credit_Memo_And_Refund(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 9
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Credit Memo");
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Refund_And_Credit_Memo(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 10
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::"Credit Memo");
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Payment_And_Refund(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 11
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::Refund);
        DetailedVendorLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", VendorLedgerEntry."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Refund_And_Payment(Var VendorLedgerEntry: Record "Vendor Ledger Entry"; Var AppliedEntries: Record "Vendor Ledger Entry")
    var
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
    begin
        // 12
        DetailedVendorLedgEntry.Reset();
        DetailedVendorLedgEntry.SetRange("Entry Type", DetailedVendorLedgEntry."Entry Type"::Application);
        DetailedVendorLedgEntry.SetRange("Document Type", DetailedVendorLedgEntry."Document Type"::Refund);
        DetailedVendorLedgEntry.SetRange("Document No.", VendorLedgerEntry."Document No.");
        DetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.", VendorLedgerEntry."Entry No.");
        if DetailedVendorLedgEntry.FindSet() then begin
            DetailedVendorLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedVendorLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedVendorLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure GetNewEntryNo(): Integer
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetCurrentKey("Applied Entry No.");
        VendorLedgerEntry.SetAscending("Applied Entry No.", true);
        if VendorLedgerEntry.FindLast() then
            exit(VendorLedgerEntry."Applied Entry No." + 1)
        else
            exit(1);
    end;
}