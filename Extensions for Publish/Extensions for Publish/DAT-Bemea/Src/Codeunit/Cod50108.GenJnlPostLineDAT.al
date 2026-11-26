codeunit 50108 "Gen. Jnl.-Post Line DAT"
{
    Permissions = tabledata "G/L Entry" = rimd;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterRunWithCheck, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterRunWithCheck"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJnlLine: Record "Gen. Journal Line")
    begin
        IF GenJnlLine."Tax Area Code" = '' THEN               //Pradeep@BEG---14/12/2020
            UpdateGLentriesFIeldsValue(GenJnlLine);    //Pradeep@BEG---14/12/2020
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterRunWithoutCheck, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterRunWithoutCheck"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJnlLine: Record "Gen. Journal Line")
    begin
        IF GenJnlLine."Tax Area Code" = '' THEN               //Pradeep@BEG---14/12/2020
            UpdateGLentriesFIeldsValue(GenJnlLine);    //Pradeep@BEG---14/12/2020
    end;

    procedure UpdateGLentriesFIeldsValue(GenJournalLine: Record "Gen. Journal Line");
    var
        GLEntry: Record "G/L Entry";
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
    begin
        if GenJournalLine."Tax Area Code" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            GLEntry.SetFilter("Tax Area Code", '%1', '');
            if GLEntry.FindSet() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then begin
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    GLEntry.ModifyAll("Tax Area Code", SalesInvoiceHeader."Tax Area Code");
                    exit;
                end;
                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then begin
                    //GenJnLineField."Tax Area Code":=SalesCrMemoHeader."Tax Area Code";
                    GLEntry.ModifyAll("Tax Area Code", SalesCrMemoHeader."Tax Area Code");
                    exit;
                end;

                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then begin
                    //GenJnLineField."Tax Area Code":=recPH."Tax Area Code";
                    GLEntry.ModifyAll("Tax Area Code", PurchInvHeader."Tax Area Code");
                    exit;
                end;

                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then begin
                    //GenJnLineField."Tax Area Code":=PurchCrMemoHdr."Tax Area Code";
                    GLEntry.ModifyAll("Tax Area Code", PurchCrMemoHdr."Tax Area Code");
                    exit;
                end;
            end;
        end;
        //UpdateFromTemplate(GenJnLineField);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitVAT, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitVAT"(var GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var VATPostingSetup: Record "VAT Posting Setup"; var AddCurrGLEntryVATAmt: Decimal)
    begin
        GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeInitVAT, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeInitVAT"(var GenJournalLine: Record "Gen. Journal Line"; var GLEntry: Record "G/L Entry"; var VATPostingSetup: Record "VAT Posting Setup"; var IsHandled: Boolean; var LCYCurrency: Record Currency; var AddCurrencyCode: Code[10]; var AddCurrGLEntryVATAmt: Decimal)
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin

        //BEGNIYAZ
        GLEntry.TRX_Date := GenJournalLine.TRX_Date;
        GLEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
        GLEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter";
        GLEntry."Agent Reference" := GenJournalLine."Agent Reference";
        GLEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";
        if GenJournalLine."Customer/Supplier Name" <> '' then
            GLEntry."Customer/Supplier Name" := GenJournalLine."Customer/Supplier Name" //BEGsuba10282019
        else begin
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Customer then begin
                Customer.Reset();
                Customer.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Customer.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Customer.Name;
                    GenJournalLine."Customer/Supplier Name" := Customer.Name;
                end;
            end;
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Vendor then begin
                Vendor.Reset();
                Vendor.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Vendor.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Vendor.Name;
                    GenJournalLine."Customer/Supplier Name" := Vendor.Name;
                    // GLEntry."Customer/Supplier Name" := CopyStr(Vendor.Name, 1, 50);
                end;
            end;
        end;
        IF GenJournalLine."Tax Area Code" = '' THEN BEGIN
            repurch.SETRANGE("Booking ID Filter", GenJournalLine."Booking ID Filter");
            repurch.SETRANGE("Voucher No Filter", GenJournalLine."Voucher No Filter");
            IF repurch.FINDSET() THEN
                GLEntry."Tax Area Code" := repurch."Tax Area Code"
            ELSE BEGIN
                resales.SETRANGE(BookingRef_ID, GenJournalLine."Booking ID Filter");
                resales.SETRANGE("Voucher No Filter", GenJournalLine."Voucher No Filter");
                IF resales.FINDSET() THEN
                    GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
            END;
        END
        ELSE
            // IF GenJnlLine."Tax Area Code" <> '' THEN BEGIN
            GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
        GLEntry."Item Type Code" := GenJournalLine."Item Type Code";
        GLEntry."Org.System Line no." := GenJournalLine."Org.System Line no.";
        GLEntry."User ID" := GenJournalLine."User Id";
        GLEntry."User Created Date" := GenJournalLine."User Created Date";
        GLEntry."User Created Name" := GenJournalLine."User Created Name";
        //GLEntry."Staging Line No." :=
        //BEGNIYAZ
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitGLEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitGLEntry"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line"; Amount: Decimal; AddCurrAmount: Decimal; UseAddCurrAmount: Boolean; var CurrencyFactor: Decimal; var GLRegister: Record "G/L Register")
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        //BEGSuba 10282019
        GLEntry.TRX_Date := GenJournalLine.TRX_Date;
        GLEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
        GLEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter";
        GLEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";
        if GenJournalLine."Customer/Supplier Name" <> '' then
            GLEntry."Customer/Supplier Name" := GenJournalLine."Customer/Supplier Name"
        else begin
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Customer then begin
                Customer.Reset();
                Customer.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Customer.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Customer.Name;
                    GenJournalLine."Customer/Supplier Name" := Customer.Name;
                end;
            end;
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Vendor then begin
                Vendor.Reset();
                Vendor.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Vendor.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Vendor.Name;
                    GenJournalLine."Customer/Supplier Name" := Vendor.Name;
                    // GLEntry."Customer/Supplier Name" := CopyStr(Vendor.Name, 1, 50);
                end;
            end;
        end;
        IF GenJournalLine."Tax Area Code" = '' THEN BEGIN
            repurch.SETRANGE("Booking ID Filter", GenJournalLine."Booking ID Filter");
            repurch.SETRANGE("Voucher No Filter", GenJournalLine."Voucher No Filter");
            IF repurch.FINDSET() THEN
                GLEntry."Tax Area Code" := repurch."Tax Area Code"
            ELSE BEGIN
                resales.SETRANGE(BookingRef_ID, GenJournalLine."Booking ID Filter");
                resales.SETRANGE("Voucher No Filter", GenJournalLine."Voucher No Filter");
                IF resales.FINDSET() THEN
                    GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
            END;
        END
        ELSE
            GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
        GLEntry."Item Type Code" := GenJournalLine."Item Type Code";
        GLEntry."Org.System Line no." := GenJournalLine."Org.System Line no.";
        GLEntry."User ID" := GenJournalLine."User Id";
        GLEntry."User Created Date" := GenJournalLine."User Created Date";
        GLEntry."User Created Name" := GenJournalLine."User Created Name";
        //BEGSuba 10282019

        // InitGLEntryVAT Procedure code

        GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnInsertGLEntryOnBeforeAssignTempGLEntryBuf, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnInsertGLEntryOnBeforeAssignTempGLEntryBuf"(var GLEntry: Record "G/L Entry"; GenJournalLine: Record "Gen. Journal Line"; GLRegister: Record "G/L Register")
    begin
        if not GLEntry.Reversed then begin
            //BEGSuba 10282019
            GLEntry.TRX_Date := GenJournalLine.TRX_Date;
            GLEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
            GLEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter";
            GLEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";
            GLEntry."Customer/Supplier Name" := GenJournalLine."Customer/Supplier Name";
            IF GenJournalLine."Tax Area Code" = '' THEN BEGIN
                repurch.SETRANGE("Booking ID Filter", GenJournalLine."Booking ID Filter");
                repurch.SETRANGE("Voucher No Filter", GenJournalLine."Voucher No Filter");
                IF repurch.FINDSET() THEN
                    GLEntry."Tax Area Code" := repurch."Tax Area Code";
            END ELSE
                GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
            GLEntry."Item Type Code" := GenJournalLine."Item Type Code";
            GLEntry."Org.System Line no." := GenJournalLine."Org.System Line no.";
            GLEntry."User ID" := GenJournalLine."User Id";
            GLEntry."User Created Date" := GenJournalLine."User Created Date";
            GLEntry."User Created Name" := GenJournalLine."User Created Name";
            //BEGSuba 10282019
        end
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterCreateGLEntryBalAcc, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterCreateGLEntryBalAcc"(var Sender: Codeunit "Gen. Jnl.-Post Line"; GenJnlLine: Record "Gen. Journal Line"; GLEntry: Record "G/L Entry")
    begin
        GLEntry."Voucher No Filter" := GenJnlLine."Voucher No Filter";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInitCustLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInitCustLedgEntry"(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var GLRegister: Record "G/L Register")
    begin
        CustLedgerEntry.Currency := CustLedgerEntry."Currency Code";
        GLSetup.Get();
        IF CustLedgerEntry.Currency = '' THEN
            CustLedgerEntry.Currency := GLSetup."LCY Code";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterInsertDtldCustLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterInsertDtldCustLedgEntry"(var DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldCVLedgEntryBuffer: Record "Detailed CV Ledg. Entry Buffer"; Offset: Integer)
    begin
        DtldCustLedgEntry.Currency := DtldCustLedgEntry."Currency Code";
        GLSetup.Get();
        IF DtldCustLedgEntry.Currency = '' THEN
            DtldCustLedgEntry.Currency := GLSetup."LCY Code";
    end;


    var
        GLSetup: Record "General Ledger Setup";
        recGLE: Record "G/L Entry";
        resales: Record "Sales Invoice Line";
        repurch: Record "Purch. Inv. Line";
}