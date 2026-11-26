codeunit 50103 "Receipt Allocation Management"
{
    Permissions = TableData "Cust. Ledger Entry" = rimd;
    TableNo = "Receipt Allocation Header";

    trigger OnRun()
    begin
        ReceiptAllocationHeader := Rec;
        Code();
        Rec := ReceiptAllocationHeader;
    end;

    var
        ReceiptAllocationHeader: Record "Receipt Allocation Header";

    local procedure "Code"()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        CASE ReceiptAllocationHeader."Allocation Type" OF
            ReceiptAllocationHeader."Allocation Type"::"Allocation Receipts":
                BEGIN
                    ValidationForAllocationReceipts();
                    CreateAndPostAllocationReceipt();
                    ReceiptAllocationHeader.Posted := TRUE;
                    ReceiptAllocationHeader.MODIFY(TRUE);
                END;
            ReceiptAllocationHeader."Allocation Type"::"Apply Unallocated":
                BEGIN
                    ValidateForUnallocationReceipts();
                    CreateAndPostUnallocationReceipts();
                    ReceiptAllocationHeader.Posted := TRUE;
                    ReceiptAllocationHeader.Modify();
                END;
            ReceiptAllocationHeader."Allocation Type"::" ":
                ERROR('Please, Select proper allocation type');
        END;
    end;

    local procedure ValidationForAllocationReceipts()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.TESTFIELD("Default Unallocation Group");
        ReceiptAllocationHeader.TESTFIELD("Customer Code");
        ReceiptAllocationHeader.TESTFIELD("Posting Date");
        ReceiptAllocationHeader.TESTFIELD("Bal. A/C No.");
        ReceiptAllocationHeader.TESTFIELD("Cheque No.");
        ReceiptAllocationHeader.TESTFIELD("Cheque Date");
        ReceiptAllocationHeader.TESTFIELD(Amount);
    end;

    local procedure CreateAndPostAllocationReceipt()
    var
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        GenJournalLine: Record "Gen. Journal Line";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        TotalApplyToAmtLines: Decimal;
        LineNo: Integer;
        "Count": Integer;
    begin
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        ReceiptAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalApplyToAmtLines := ReceiptAllocationLines."Apply to Amount (LCY)";
        IF TotalApplyToAmtLines = 0 THEN
            ERROR('Total Amout to Apply (LCY) should not be Zero(0)');

        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJournalLine.DeleteAll();
        LineNo := 0;
        Count := 0;
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        IF ReceiptAllocationLines.FindFirst() THEN
            REPEAT
                Count += 1;
                GenJournalLine.Init();
                GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                GenJournalLine."Line No." := LineNo + 10000;
                GenJournalLine.VALIDATE("Document No.", ReceiptAllocationHeader."No.");
                GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::Payment);
                GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Customer);
                GenJournalLine.VALIDATE("Account No.", ReceiptAllocationHeader."Customer Code");
                GenJournalLine.VALIDATE("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
                GenJournalLine.VALIDATE("Bal. Account No.", ReceiptAllocationHeader."Bal. A/C No.");
                GenJournalLine.VALIDATE("Posting Date", ReceiptAllocationHeader."Posting Date");
                GenJournalLine.VALIDATE("Currency Code", ReceiptAllocationHeader."Currency Code");
                IF (ReceiptAllocationLines."Remaning Amount (LCY)" > ReceiptAllocationLines."Apply to Amount (LCY)") OR
                   (ReceiptAllocationLines."Remaning Amount (LCY)" = ReceiptAllocationLines."Apply to Amount (LCY)") THEN
                    GenJournalLine.VALIDATE(Amount, -(ReceiptAllocationLines."Apply to Amount (LCY)"))
                ELSE
                    GenJournalLine.VALIDATE(Amount, -(ReceiptAllocationLines."Remaning Amount (LCY)"));


                CustLedgerEntry.Reset();
                CustLedgerEntry.SETCURRENTKEY("Customer No.", "Document No.", Open);
                CustLedgerEntry.SETRANGE("Customer No.", ReceiptAllocationLines."Customer No.");
                CustLedgerEntry.SETRANGE("Document No.", ReceiptAllocationLines."Document No.");
                CustLedgerEntry.SETRANGE(Open, TRUE);
                IF CustLedgerEntry.FindFirst() THEN BEGIN
                    CustLedgerEntry.CALCFIELDS("Remaining Amount", "Remaining Amt. (LCY)");
                    CustLedgerEntry.VALIDATE("Applies-to ID", ReceiptAllocationLines."Header No." + '_' + FORMAT(Count));
                    IF (ReceiptAllocationLines."Remaning Amount (LCY)" > ReceiptAllocationLines."Apply to Amount (LCY)") OR
                      (ReceiptAllocationLines."Remaning Amount (LCY)" = ReceiptAllocationLines."Apply to Amount (LCY)") THEN
                        CustLedgerEntry.VALIDATE("Amount to Apply", ReceiptAllocationLines."Apply to Amount (LCY)" * (CustLedgerEntry."Remaining Amount" / CustLedgerEntry."Remaining Amt. (LCY)"))
                    ELSE
                        CustLedgerEntry.VALIDATE("Amount to Apply", ReceiptAllocationLines."Remaning Amount (LCY)" * (CustLedgerEntry."Remaining Amount" / CustLedgerEntry."Remaining Amt. (LCY)"));
                    GenJournalLine.VALIDATE("Dimension Set ID", CustLedgerEntry."Dimension Set ID");
                    CustLedgerEntry.Modify();
                END ELSE
                    ERROR('Customer Ledger Entry not Open for Customer No. %1,Document No. %2', ReceiptAllocationLines."Customer No.", ReceiptAllocationLines."Document No.");
                GenJournalLine.VALIDATE("Applies-to ID", ReceiptAllocationHeader."No." + '_' + FORMAT(Count));
                GenJournalLine.INSERT(TRUE);
                GenJnlPostLine.RunWithCheck(GenJournalLine);

                GenJournalLine.DELETE(TRUE);
            UNTIL ReceiptAllocationLines.Next() = 0;


        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        IF ReceiptAllocationLines.FindFirst() THEN
            REPEAT
                IF ReceiptAllocationLines."Remaning Amount (LCY)" < ReceiptAllocationLines."Apply to Amount (LCY)" THEN BEGIN
                    GenJournalLine.Init();
                    GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                    GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                    GenJournalLine."Line No." := LineNo + 20000;
                    GenJournalLine.VALIDATE("Document No.", ReceiptAllocationHeader."No.");
                    GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::Payment);
                    GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Customer);
                    GenJournalLine.VALIDATE("Account No.", ReceiptAllocationHeader."Customer Code");
                    GenJournalLine.VALIDATE("Bal. Account Type", GenJournalLine."Bal. Account Type"::"Bank Account");
                    GenJournalLine.VALIDATE("Bal. Account No.", ReceiptAllocationHeader."Bal. A/C No.");
                    GenJournalLine.VALIDATE("Posting Date", ReceiptAllocationHeader."Posting Date");
                    GenJournalLine.VALIDATE("Currency Code", ReceiptAllocationHeader."Currency Code");
                    GenJournalLine.VALIDATE(Amount, -(ReceiptAllocationLines."Apply to Amount (LCY)" - ReceiptAllocationLines."Remaning Amount (LCY)"));
                    //GenJournalLine.VALIDATE(Amount,-(ReceiptAllocationHeader."Amount (LCY)"));
                    SalesReceivablesSetup.Get();
                    GenJournalLine.VALIDATE("Posting Group", SalesReceivablesSetup."Default Unallocation Group");
                    CustLedgerEntry.Reset();
                    CustLedgerEntry.SETCURRENTKEY("Customer No.", "Document No.", Open);
                    CustLedgerEntry.SETRANGE("Customer No.", ReceiptAllocationLines."Customer No.");
                    CustLedgerEntry.SETRANGE("Document No.", ReceiptAllocationLines."Document No.");
                    //CustLedgerEntry.SETRANGE(Open,TRUE);
                    IF CustLedgerEntry.FindFirst() THEN
                        GenJournalLine.VALIDATE("Dimension Set ID", CustLedgerEntry."Dimension Set ID");
                    GenJournalLine.INSERT(TRUE);
                    GenJournalLine.Reset();
                    GenJnlPostLine.RunWithCheck(GenJournalLine);

                    GenJournalLine.DELETE(TRUE);
                END;
            UNTIL ReceiptAllocationLines.Next() = 0;
    end;

    local procedure ValidateForUnallocationReceipts()
    var
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        TotalAmtToApplyPayment: Decimal;
        TotalAmtToApplyInvoice: Decimal;
    begin
        ReceiptAllocationHeader.TESTFIELD("No.");
        ReceiptAllocationHeader.TESTFIELD("Allocation Type", ReceiptAllocationHeader."Allocation Type"::"Apply Unallocated");
        ReceiptAllocationHeader.TESTFIELD("Customer Code");
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        ReceiptAllocationLines.SETRANGE("Document Type", ReceiptAllocationLines."Document Type"::Payment);
        ReceiptAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalAmtToApplyPayment := ReceiptAllocationLines."Apply to Amount (LCY)";
        ReceiptAllocationLines.SETRANGE("Document Type", ReceiptAllocationLines."Document Type"::Invoice);
        ReceiptAllocationLines.CALCSUMS("Apply to Amount (LCY)");
        TotalAmtToApplyInvoice := ReceiptAllocationLines."Apply to Amount (LCY)";
        //MESSAGE('TotalAmtToApplyInvoice-%1 , TotalAmtToApplyPayment - %2',TotalAmtToApplyInvoice,TotalAmtToApplyPayment);
        IF TotalAmtToApplyInvoice <> TotalAmtToApplyPayment THEN
            ERROR('Selected Unallocation receipts Payment & Application entries "Apply To Amount (LCY)" not matched');
    end;

    local procedure CreateAndPostUnallocationReceipts()
    var
        GenJournalLine: Record "Gen. Journal Line";
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        CustLedgerEntry: Record "Cust. Ledger Entry";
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
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE("Document Type", ReceiptAllocationLines."Document Type"::Payment);
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        IF ReceiptAllocationLines.FindFirst() THEN
            REPEAT
                LineNos += 10000;

                GenJournalLine.Init();
                GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
                GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
                GenJournalLine."Line No." := LineNos;
                GenJournalLine.VALIDATE("Document No.", ReceiptAllocationHeader."No.");
                GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::"Rec. Allocation");
                GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Customer);
                GenJournalLine.VALIDATE("Account No.", ReceiptAllocationHeader."Customer Code");
                //GenJournalLine.VALIDATE("Bal. Account Type" ,GenJournalLine."Bal. Account Type"::"Bank Account");
                //GenJournalLine.VALIDATE("Bal. Account No.", ReceiptAllocationHeader."Bal. A/C No.");
                GenJournalLine.VALIDATE("Posting Date", ReceiptAllocationHeader."Posting Date");
                GenJournalLine.VALIDATE("Currency Code", ReceiptAllocationHeader."Currency Code");
                GenJournalLine.VALIDATE(Amount, (ReceiptAllocationLines."Apply to Amount (LCY)"));
                GenJournalLine.VALIDATE("Applies-to Doc. Type", GenJournalLine."Document Type"::Payment);
                GenJournalLine.VALIDATE("Applies-to Doc. No.", ReceiptAllocationLines."Document No.");
                //GenJournalLine.VALIDATE("Applies-to ID",ReceiptAllocationHeader."No.");
                GenJournalLine.VALIDATE("Posting Group", ReceiptAllocationLines."Customer Posting Group");
                GenJournalLine.INSERT(TRUE);
                TotalInvAmt += GenJournalLine.Amount;
            UNTIL ReceiptAllocationLines.Next() = 0;

        LineNos += 10000;
        GenJournalLine.Init();
        GenJournalLine.VALIDATE("Journal Template Name", 'GENERAL');
        GenJournalLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        GenJournalLine."Line No." := LineNos;
        GenJournalLine.VALIDATE("Document No.", ReceiptAllocationHeader."No.");
        GenJournalLine.VALIDATE("Document Type", GenJournalLine."Document Type"::"Rec. Allocation");
        GenJournalLine.VALIDATE("Account Type", GenJournalLine."Account Type"::Customer);
        GenJournalLine.VALIDATE("Account No.", ReceiptAllocationHeader."Customer Code");
        GenJournalLine.VALIDATE("Posting Date", ReceiptAllocationHeader."Posting Date");
        GenJournalLine.VALIDATE("Currency Code", ReceiptAllocationHeader."Currency Code");
        GenJournalLine.VALIDATE(Amount, -(TotalInvAmt));
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SETRANGE("Header No.", ReceiptAllocationHeader."No.");
        ReceiptAllocationLines.SETRANGE("Allocation Type", ReceiptAllocationHeader."Allocation Type");
        ReceiptAllocationLines.SETRANGE(Selected, TRUE);
        ReceiptAllocationLines.SETRANGE("Document Type", ReceiptAllocationLines."Document Type"::Invoice);
        IF ReceiptAllocationLines.FindFirst() THEN
            REPEAT
                CustLedgerEntry.Reset();
                CustLedgerEntry.SETCURRENTKEY("Customer No.", "Document No.", Open);
                CustLedgerEntry.SETRANGE("Customer No.", ReceiptAllocationLines."Customer No.");
                CustLedgerEntry.SETRANGE("Document No.", ReceiptAllocationLines."Document No.");
                CustLedgerEntry.SETRANGE(Open, TRUE);
                IF CustLedgerEntry.FindFirst() THEN BEGIN
                    CustLedgerEntry.VALIDATE("Applies-to ID", ReceiptAllocationLines."Header No.");
                    CustLedgerEntry.VALIDATE("Amount to Apply", ReceiptAllocationLines."Apply to Amount (LCY)");
                    CustLedgerEntry.Modify();
                END ELSE
                    ERROR('Customer Ledger Entry not Open for Customer No. %1,Document No. %2', ReceiptAllocationLines."Customer No.", ReceiptAllocationLines."Document No.");
            UNTIL ReceiptAllocationLines.Next() = 0;
        GenJournalLine.VALIDATE("Applies-to ID", ReceiptAllocationHeader."No.");
        GenJournalLine.INSERT(TRUE);

        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        IF GenJournalLine.FindFirst() THEN
            REPEAT
                GenJnlPostLine.RunWithCheck(GenJournalLine);
            UNTIL GenJournalLine.Next() = 0;
        // Error('123');
        GenJournalLine.Reset();
        GenJournalLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJournalLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJournalLine.DELETE(TRUE);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckDocType, '', false, false)]
    local procedure OnBeforeCheckDocType(GenJournalLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
        if GenJournalLine."Document Type" = GenJournalLine."Document Type"::"Rec. Allocation" then
            IsHandled := true;
    end;
}