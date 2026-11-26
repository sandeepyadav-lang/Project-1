codeunit 50202 "Update Cust. Ledger Entries"
{
    Permissions = tabledata "Cust. Ledger Entry" = rimd;

    var
        AppliedEntries: Record "Cust. Ledger Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        Heading: Text[50];
        Text000: Label 'Document';
        CustomerLedgerEntryNo: Integer;

    procedure RecordChanged(Rec: Record "Cust. Ledger Entry"; xCustLedgerEntry: Record "Cust. Ledger Entry") IsChanged: Boolean
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        if (Rec."Excess Amount" <> xCustLedgerEntry."Excess Amount") then begin
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
            if CustLedgerEntry.FindFirst() then begin
                CustLedgerEntry.Validate("Excess Amount", Rec."Excess Amount");
                CustLedgerEntry.Modify(true);
                UpdateReletedEntries(Rec, Rec."Excess Amount");
            end;
        end;
    end;

    procedure UpdateReletedEntries(Rec: Record "Cust. Ledger Entry"; ExcessAmount: Decimal)
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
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
                if Rec."Excess Amount" <> ExcessAmount then begin
                    Rec."Excess Amount" := ExcessAmount;
                    Rec.Modify();
                end;
            until Rec.Next() = 0;
    end;

    // procedure GetCustomerLedgerEntryNo(EntryNo: Integer)
    // begin
    //     CustomerLedgerEntryNo := EntryNo;
    // end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", OnAfterInsertEvent, '', false, false)]
    procedure OnAfterInsertCustLedgerEntryEvent(var Rec: Record "Cust. Ledger Entry")
    begin
        UpdateAppliedAmout(Rec);
        UpdateTransectionAmount(Rec);
    end;

    // DD- to Update the Transection Amount when the Customer ledger entry is inserted - START
    procedure UpdateTransectionAmount(Rec: Record "Cust. Ledger Entry")
    var
        OrgCustLedgerEntry: Record "Cust. Ledger Entry";
        Amount_Applied_Customer: Page "Amount Applied - Customer";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        Heading: Text[50];
        Text000: Label 'Document';
        AppliedFilters: Text;
    begin
        OrgCustLedgerEntry.Reset();
        OrgCustLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
        if OrgCustLedgerEntry.FindFirst() then;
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
        if Rec.FindSet() then
            repeat
                OrgCustLedgerEntry.CalcFields("Original Amount");
                if Rec."Transection Amount" <> OrgCustLedgerEntry."Original Amount" then begin
                    Rec.Validate("Transection Amount", OrgCustLedgerEntry."Original Amount");
                    Rec.Modify();
                end;
            until Rec.Next() = 0;
    End;
    // DD- to Update the Transection Amount when the Customer ledger entry is inserted - END

    procedure UpdateAppliedAmout(Rec: Record "Cust. Ledger Entry")
    var
        OrgCustLedgerEntry: Record "Cust. Ledger Entry";
        Amount_Applied_Customer: Page "Amount Applied - Customer";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        AppliedFilters: Text;
    begin
        //DD - For Get Applied Entries - START
        OrgCustLedgerEntry.Reset();
        OrgCustLedgerEntry.SetRange("Entry No.", Rec."Entry No.");
        if OrgCustLedgerEntry.FindFirst() then;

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

                AppliedEntries.Reset();
                AppliedEntries.SetRange("Entry No.", Rec."Entry No.");
                if AppliedEntries.FindSet() then begin

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Payment_And_Invoice(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Rec. Allocation") then
                        Updatefor_Payment_And_Rec_Allocation(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::"Rec. Allocation") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Rec_Allocation_And_Payment(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::"Rec. Allocation") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Rec_Allocation_And_Invoice(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Invoice_And_Payment(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Rec. Allocation") then
                        Updatefor_Invoice_And_Rec_Allocation(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Invoice) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Credit Memo") then
                        Updatefor_Invocie_And_Credit_Memo(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::"Credit Memo") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Invoice) then
                        Updatefor_Credit_Memo_And_Invoice(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::"Credit Memo") and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Refund) then
                        Updatefor_Credit_Memo_And_Refund(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Refund) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::"Credit Memo") then
                        Updatefor_Refund_And_Credit_Memo(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Payment) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Refund) then
                        Updatefor_Payment_And_Refund(OrgCustLedgerEntry, AppliedEntries);

                    if (OrgCustLedgerEntry."Document Type" = OrgCustLedgerEntry."Document Type"::Refund) and (AppliedEntries."Document Type" = AppliedEntries."Document Type"::Payment) then
                        Updatefor_Refund_And_Payment(OrgCustLedgerEntry, AppliedEntries);
                end;
            until Rec.Next() = 0;
    end;

    local procedure Updatefor_Payment_And_Invoice(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 1
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::Payment);
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Payment_And_Rec_Allocation(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 2
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Rec. Allocation");
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Rec_Allocation_And_Payment(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 3
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Rec. Allocation");
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Rec_Allocation_And_Invoice(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 4
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Rec. Allocation");
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invoice_And_Payment(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 5
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::Payment);
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invoice_And_Rec_Allocation(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 6
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Rec. Allocation");
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Invocie_And_Credit_Memo(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 7
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Credit Memo");
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Credit_Memo_And_Invoice(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 8
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Credit Memo");
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Credit_Memo_And_Refund(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 9
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Credit Memo");
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Refund_And_Credit_Memo(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 10
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::"Credit Memo");
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", AppliedEntries."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Payment_And_Refund(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 11
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::Refund);
        DetailedCustLedgEntry.SetRange("Document No.", AppliedEntries."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure Updatefor_Refund_And_Payment(Var CustomerLedgerEntry: Record "Cust. Ledger Entry"; Var AppliedEntries: Record "Cust. Ledger Entry")
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    begin
        // 12
        DetailedCustLedgEntry.Reset();
        DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
        DetailedCustLedgEntry.SetRange("Document Type", DetailedCustLedgEntry."Document Type"::Refund);
        DetailedCustLedgEntry.SetRange("Document No.", CustomerLedgerEntry."Document No.");
        DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry."Entry No.");
        if DetailedCustLedgEntry.FindSet() then begin
            DetailedCustLedgEntry.CalcSums("Amount (LCY)");
            if AppliedEntries."Amount Applied (LCY)" <> DetailedCustLedgEntry."Amount (LCY)" then begin
                AppliedEntries.validate("Amount Applied (LCY)", DetailedCustLedgEntry."Amount (LCY)");
                AppliedEntries.Validate("Applied Date", WorkDate());
                AppliedEntries.Validate("Applied Entry No.", GetNewEntryNo());
                AppliedEntries.Modify();
            end;
        end;
    end;

    local procedure GetNewEntryNo(): Integer
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetCurrentKey("Applied Entry No.");
        CustLedgerEntry.SetAscending("Applied Entry No.", true);
        if CustLedgerEntry.FindLast() then
            exit(CustLedgerEntry."Applied Entry No." + 1)
        else
            exit(1);
    end;
}