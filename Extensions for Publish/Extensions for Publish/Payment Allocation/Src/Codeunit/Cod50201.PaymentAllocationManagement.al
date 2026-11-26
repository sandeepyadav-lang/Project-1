codeunit 50201 "Payment Allocation Management"
{
    Permissions = TableData "Vendor Ledger Entry" = rimd;
    TableNo = "Payment Allocation Header";

    trigger OnRun()
    begin
        PaymentAllocationHeader := Rec;
        Code();
        Rec := PaymentAllocationHeader;
    end;

    var
        PaymentAllocationHeader: Record "Payment Allocation Header";

    local procedure "Code"()
    begin
        CASE PaymentAllocationHeader."Allocation Type" OF
            PaymentAllocationHeader."Allocation Type"::"Allocation Payment":
                BEGIN
                    ValidationForAllocationPayments();
                    CreateAndPostAllocationPayments();
                    PaymentAllocationHeader.Posted := TRUE;
                    PaymentAllocationHeader.MODIFY(TRUE);
                END;
            PaymentAllocationHeader."Allocation Type"::"Apply Unallocated":
                BEGIN
                    ValidateForUnallocationPayments();
                    CreateAndPostUnallocationPayments();
                    PaymentAllocationHeader.Posted := TRUE;
                    PaymentAllocationHeader.Modify();
                END;
            PaymentAllocationHeader."Allocation Type"::" ":
                ERROR('Please, Select proper allocation type');
        END;
    end;

    local procedure ValidationForAllocationPayments()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.TESTFIELD("Default Unallocation Group");
        PaymentAllocationHeader.TESTFIELD("Vendor Code");
        PaymentAllocationHeader.TESTFIELD("Posting Date");
        PaymentAllocationHeader.TESTFIELD("Bal. A/C No.");
        PaymentAllocationHeader.TESTFIELD("Cheque No.");
        PaymentAllocationHeader.TESTFIELD("Cheque Date");
        PaymentAllocationHeader.TESTFIELD(Amount);
    end;

    local procedure CreateAndPostAllocationPayments()
    var
        PaymentAllocationLines: Record "Payment Allocation Lines";
        GenJournalLine: Record "Gen. Journal Line";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        TotalApplyToAmtLines: Decimal;
        LineNo: Integer;
        "Count": Integer;
    begin
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        PaymentAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalApplyToAmtLines := PaymentAllocationLines."Apply to Amount (LCY)";
        IF TotalApplyToAmtLines = 0 THEN
            ERROR('Total Amout to Apply (LCY) should not be Zero(0)');

        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJournalLine.DeleteAll();
        LineNo := 0;
        Count := 0;
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        IF PaymentAllocationLines.FindFirst() THEN
            REPEAT
                Count += 1;
                GenJournalLine.Init();
                GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                GenJournalLine."Line No." := LineNo + 10000;
                GenJournalLine.VALIDATE("Document No.", PaymentAllocationHeader."No.");
                GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::Payment);
                GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Vendor);
                GenJournalLine.VALIDATE("Account No.", PaymentAllocationHeader."Vendor Code");
                GenJournalLine.VALIDATE("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
                GenJournalLine.VALIDATE("Bal. Account No.", PaymentAllocationHeader."Bal. A/C No.");
                GenJournalLine.VALIDATE("Posting Date", PaymentAllocationHeader."Posting Date");
                GenJournalLine.VALIDATE("Currency Code", PaymentAllocationHeader."Currency Code");
                IF (PaymentAllocationLines."Remaning Amount (LCY)" > PaymentAllocationLines."Apply to Amount (LCY)") OR
                   (PaymentAllocationLines."Remaning Amount (LCY)" = PaymentAllocationLines."Apply to Amount (LCY)") THEN
                    GenJournalLine.VALIDATE(Amount, -(PaymentAllocationLines."Apply to Amount (LCY)"))
                ELSE
                    GenJournalLine.VALIDATE(Amount, -(PaymentAllocationLines."Remaning Amount (LCY)"));


                VendorLedgerEntry.Reset();
                VendorLedgerEntry.SETCURRENTKEY("Vendor No.", "Document No.", Open);
                VendorLedgerEntry.SETRANGE("Vendor No.", PaymentAllocationLines."Vendor No.");
                VendorLedgerEntry.SETRANGE("Document No.", PaymentAllocationLines."Document No.");
                VendorLedgerEntry.SETRANGE(Open, TRUE);
                IF VendorLedgerEntry.FindFirst() THEN BEGIN
                    VendorLedgerEntry.CALCFIELDS("Remaining Amount", "Remaining Amt. (LCY)");
                    VendorLedgerEntry.VALIDATE("Applies-to ID", PaymentAllocationLines."Header No." + '_' + FORMAT(Count));
                    IF (PaymentAllocationLines."Remaning Amount (LCY)" > PaymentAllocationLines."Apply to Amount (LCY)") OR
                      (PaymentAllocationLines."Remaning Amount (LCY)" = PaymentAllocationLines."Apply to Amount (LCY)") THEN
                        VendorLedgerEntry.VALIDATE("Amount to Apply", PaymentAllocationLines."Apply to Amount (LCY)" * (VendorLedgerEntry."Remaining Amount" / VendorLedgerEntry."Remaining Amt. (LCY)"))
                    ELSE
                        VendorLedgerEntry.VALIDATE("Amount to Apply", PaymentAllocationLines."Remaning Amount (LCY)" * (VendorLedgerEntry."Remaining Amount" / VendorLedgerEntry."Remaining Amt. (LCY)"));
                    GenJournalLine.VALIDATE("Dimension Set ID", VendorLedgerEntry."Dimension Set ID");
                    VendorLedgerEntry.Modify();
                END ELSE
                    ERROR('Customer Ledger Entry not Open for Customer No. %1,Document No. %2', PaymentAllocationLines."Vendor No.", PaymentAllocationLines."Document No.");
                GenJournalLine.VALIDATE("Applies-to ID", PaymentAllocationHeader."No." + '_' + FORMAT(Count));
                GenJournalLine.INSERT(TRUE);
                GenJnlPostLine.RunWithCheck(GenJournalLine);
                GenJournalLine.DELETE(TRUE);
            UNTIL PaymentAllocationLines.Next() = 0;


        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        IF PaymentAllocationLines.FindFirst() THEN
            REPEAT
                IF PaymentAllocationLines."Remaning Amount (LCY)" < PaymentAllocationLines."Apply to Amount (LCY)" THEN BEGIN
                    GenJournalLine.Init();
                    GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                    GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                    GenJournalLine."Line No." := LineNo + 20000;
                    GenJournalLine.VALIDATE("Document No.", PaymentAllocationHeader."No.");
                    GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::Payment);
                    GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Vendor);
                    GenJournalLine.VALIDATE("Account No.", PaymentAllocationHeader."Vendor Code");
                    GenJournalLine.VALIDATE("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
                    GenJournalLine.VALIDATE("Bal. Account No.", PaymentAllocationHeader."Bal. A/C No.");
                    GenJournalLine.VALIDATE("Posting Date", PaymentAllocationHeader."Posting Date");
                    GenJournalLine.VALIDATE("Currency Code", PaymentAllocationHeader."Currency Code");
                    GenJournalLine.VALIDATE(Amount, -(PaymentAllocationLines."Apply to Amount (LCY)" - PaymentAllocationLines."Remaning Amount (LCY)"));
                    PurchasesPayablesSetup.Get();
                    GenJournalLine.VALIDATE("Posting Group", PurchasesPayablesSetup."Default Unallocation Group");
                    VendorLedgerEntry.Reset();
                    VendorLedgerEntry.SETCURRENTKEY("Vendor No.", "Document No.", Open);
                    VendorLedgerEntry.SETRANGE("Vendor No.", PaymentAllocationLines."Vendor No.");
                    VendorLedgerEntry.SETRANGE("Document No.", PaymentAllocationLines."Document No.");
                    IF VendorLedgerEntry.FindFirst() THEN
                        GenJournalLine.VALIDATE("Dimension Set ID", VendorLedgerEntry."Dimension Set ID");
                    GenJournalLine.INSERT(TRUE);
                    GenJournalLine.Reset();
                    GenJnlPostLine.RunWithCheck(GenJournalLine);
                    GenJournalLine.DELETE(TRUE);
                END;
            UNTIL PaymentAllocationLines.Next() = 0;
    end;

    local procedure ValidateForUnallocationPayments()
    var
        PaymentAllocationLines: Record "Payment Allocation Lines";
        TotalAmtToApplyPayment: Decimal;
        TotalAmtToApplyInvoice: Decimal;
    begin
        PaymentAllocationHeader.TESTFIELD("No.");
        PaymentAllocationHeader.TESTFIELD("Allocation Type", PaymentAllocationHeader."Allocation Type"::"Apply Unallocated");
        PaymentAllocationHeader.TESTFIELD("Vendor Code");
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        PaymentAllocationLines.SETRANGE("Document Type", PaymentAllocationLines."Document Type"::Payment);
        PaymentAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalAmtToApplyPayment := PaymentAllocationLines."Apply to Amount (LCY)";
        PaymentAllocationLines.SETRANGE("Document Type", PaymentAllocationLines."Document Type"::Invoice);
        PaymentAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalAmtToApplyInvoice := PaymentAllocationLines."Apply to Amount (LCY)";
        IF TotalAmtToApplyInvoice <> TotalAmtToApplyPayment THEN
            ERROR('Selected Unallocation Payments & Application entries "Apply To Amount (LCY)" not matched');
    end;

    local procedure CreateAndPostUnallocationPayments()
    var
        GenJournalLine: Record "Gen. Journal Line";
        PaymentAllocationLines: Record "Payment Allocation Lines";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        TotalInvAmt: Decimal;
        LineNos: Integer;
    begin
        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJournalLine.DeleteAll();
        TotalInvAmt := 0;
        LineNos := 0;
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE("Document Type", PaymentAllocationLines."Document Type"::Payment);
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        IF PaymentAllocationLines.FindFirst() THEN
            REPEAT
                LineNos += 10000;

                GenJournalLine.Init();
                GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                GenJournalLine."Line No." := LineNos;
                GenJournalLine.VALIDATE("Document No.", PaymentAllocationHeader."No.");
                GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::"Pay. Allocation");
                GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Vendor);
                GenJournalLine.VALIDATE("Account No.", PaymentAllocationHeader."Vendor Code");
                GenJournalLine.VALIDATE("Posting Date", PaymentAllocationHeader."Posting Date");
                GenJournalLine.VALIDATE("Currency Code", PaymentAllocationHeader."Currency Code");
                GenJournalLine.VALIDATE(Amount, (PaymentAllocationLines."Apply to Amount (LCY)"));
                GenJournalLine.VALIDATE("Applies-to Doc. Type", GenJournalLine."Document Type"::Payment);
                GenJournalLine.VALIDATE("Applies-to Doc. No.", PaymentAllocationLines."Document No.");
                GenJournalLine.VALIDATE("Posting Group", PaymentAllocationLines."Vendor Posting Group");
                GenJournalLine.INSERT(TRUE);
                TotalInvAmt += GenJournalLine.Amount;
            UNTIL PaymentAllocationLines.Next() = 0;

        LineNos += 10000;
        GenJournalLine.Init();
        GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
        GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        GenJournalLine."Line No." := LineNos;
        GenJournalLine.VALIDATE("Document No.", PaymentAllocationHeader."No.");
        GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::"Pay. Allocation");
        GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Vendor);
        GenJournalLine.VALIDATE("Account No.", PaymentAllocationHeader."Vendor Code");
        GenJournalLine.VALIDATE("Posting Date", PaymentAllocationHeader."Posting Date");
        GenJournalLine.VALIDATE("Currency Code", PaymentAllocationHeader."Currency Code");
        GenJournalLine.VALIDATE(Amount, -(TotalInvAmt));
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SETRANGE("Header No.", PaymentAllocationHeader."No.");
        PaymentAllocationLines.SETRANGE("Allocation Type", PaymentAllocationHeader."Allocation Type");
        PaymentAllocationLines.SETRANGE(Selected, TRUE);
        PaymentAllocationLines.SETRANGE("Document Type", PaymentAllocationLines."Document Type"::Invoice);
        IF PaymentAllocationLines.FindFirst() THEN
            REPEAT
                VendorLedgerEntry.Reset();
                VendorLedgerEntry.SETCURRENTKEY("Vendor No.", "Document No.", Open);
                VendorLedgerEntry.SETRANGE("Vendor No.", PaymentAllocationLines."Vendor No.");
                VendorLedgerEntry.SETRANGE("Document No.", PaymentAllocationLines."Document No.");
                VendorLedgerEntry.SETRANGE(Open, TRUE);
                IF VendorLedgerEntry.FindFirst() THEN BEGIN
                    VendorLedgerEntry.VALIDATE("Applies-to ID", PaymentAllocationLines."Header No.");
                    VendorLedgerEntry.VALIDATE("Amount to Apply", PaymentAllocationLines."Apply to Amount (LCY)");
                    VendorLedgerEntry.Modify();
                END ELSE
                    ERROR('Customer Ledger Entry not Open for Customer No. %1,Document No. %2', PaymentAllocationLines."Vendor No.", PaymentAllocationLines."Document No.");
            UNTIL PaymentAllocationLines.Next() = 0;
        GenJournalLine.VALIDATE("Applies-to ID", PaymentAllocationHeader."No.");
        GenJournalLine.INSERT(TRUE);

        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        IF GenJournalLine.FindFirst() THEN
            REPEAT
                GenJnlPostLine.RunWithCheck(GenJournalLine);
            UNTIL GenJournalLine.Next() = 0;
        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJournalLine.DELETE(TRUE);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckDocType, '', false, false)]
    local procedure OnBeforeCheckDocType(GenJournalLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
        if GenJournalLine."Document Type" = GenJournalLine."Document Type"::"Pay. Allocation" then
            IsHandled := true;
    end;
}