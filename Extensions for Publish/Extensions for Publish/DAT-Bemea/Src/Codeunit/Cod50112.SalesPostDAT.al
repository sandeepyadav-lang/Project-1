codeunit 50112 "Sales-Post DAT"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", OnPostLedgerEntryOnBeforeGenJnlPostLine, '', false, false)]
    local procedure "Sales Post Invoice Events_OnPostLedgerEntryOnBeforeGenJnlPostLine"(var GenJnlLine: Record "Gen. Journal Line"; var SalesHeader: Record "Sales Header"; var TotalSalesLine: Record "Sales Line"; var TotalSalesLineLCY: Record "Sales Line"; PreviewMode: Boolean; SuppressCommit: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        //BEGNIYAZ
        GenJnlLine.TRX_Date := SalesHeader.TRX_Date;
        GenJnlLine.SRVDTFRM := SalesHeader.SRVDTFRM;
        GenJnlLine."Agent Reference" := SalesHeader."Agent Reference";
        GenJnlLine."Booking ID Filter" := SalesHeader."Booking ID Filter";
        //BEGNIYAZ
        // {
        //Pradeep@BEG---07/12/2020---Start
        IF recCustomer.GET(SalesHeader."Sell-to Customer No.") THEN
            GenJnlLine."Customer/Supplier Name" := recCustomer.Name;
        // GenJnlLine."Customer/Supplier Name" := CopyStr(recCustomer.Name, 1, 50);
        GenJnlLine."Voucher No Filter" := TotalSalesLineLCY."Voucher No Filter";
        GenJnlLine."Tax Area Code" := TotalSalesLineLCY."Tax Area Code";
        GenJnlLine."Org.System Line no." := TotalSalesLineLCY."Line No.";
        //Pradeep@BEG---07/12/2020---Start
        // }
        //BEGSuba  10282019
        GenJnlLine."Voucher No Filter" := TotalSalesLineLCY."Voucher No Filter";
        recCustomer.GET(SalesHeader."Sell-to Customer No.");
        GenJnlLine."Customer/Supplier Name" := recCustomer.Name;
        // GenJnlLine."Customer/Supplier Name" := CopyStr(recCustomer.Name, 1, 50);
        GenJnlLine."Tax Area Code" := TotalSalesLineLCY."Tax Area Code";
        GenJnlLine."Item Type Code" := TotalSalesLineLCY."No.";
        GenJnlLine."Org.System Line no." := TotalSalesLineLCY."Line No.";
        GenJnlLine."User Id" := CopyStr(UserId, 1, 50);
        recuser.SETRANGE(recuser."User Name", UserId);
        IF recuser.FindSet() THEN;
        GenJnlLine."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        GenJnlLine."User Created Date" := CurrentDateTime;

        //BEGSUba 10282019
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterInsertInvoiceHeader, '', false, false)]
    local procedure "Sales-Post_OnAfterInsertInvoiceHeader"(var SalesHeader: Record "Sales Header"; var SalesInvHeader: Record "Sales Invoice Header")
    begin
        //BEGSuba 10282019
        SalesInvHeader."Voucher No Filter" := SalesHeader."Voucher No Filter"; //
        SalesInvHeader."User ID" := CopyStr(UserId, 1, 50);
        recuser.Reset();
        recuser.SETRANGE("User Name", UserId);
        IF recuser.FindSet() THEN;
        SalesInvHeader."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        SalesInvHeader."User Created Date" := CREATEDATETIME(WorkDate(), Time);
        //BEGSuba 10282019
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterInsertCrMemoHeader, '', false, false)]
    local procedure "Sales-Post_OnAfterInsertCrMemoHeader"(var SalesHeader: Record "Sales Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        //BEGSuba 10292019
        SalesCrMemoHeader."Voucher No Filter" := SalesHeader."Voucher No Filter"; //
        SalesCrMemoHeader."User ID" := CopyStr(UserId, 1, 50);
        recuser.Reset();
        recuser.SETRANGE(recuser."User Name", USERID);
        IF recuser.FindSet() THEN;
        SalesCrMemoHeader."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        SalesCrMemoHeader."User Created Date" := CREATEDATETIME(WorkDate(), Time);
        //BEGSuba 10292019
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", OnPrepareGenJnlLineOnAfterCopyToGenJnlLine, '', false, false)]
    local procedure "Sales Post Invoice Events_OnPrepareGenJnlLineOnAfterCopyToGenJnlLine"(var GenJnlLine: Record "Gen. Journal Line"; SalesHeader: Record "Sales Header"; InvoicePostingBuffer: Record "Invoice Posting Buffer" temporary)
    begin
        //BEGSuba  10282019
        GenJnlLine."Voucher No Filter" := InvoicePostingBuffer."Voucher No Filter";
        recCustomer.GET(SalesHeader."Sell-to Customer No.");
        GenJnlLine."Customer/Supplier Name" := recCustomer.Name;
        // GenJnlLine."Customer/Supplier Name" := CopyStr(recCustomer.Name, 1, 50);
        GenJnlLine."Tax Area Code" := InvoicePostingBuffer."Tax Area Code";
        GenJnlLine."Item Type Code" := InvoicePostingBuffer."Item Type Code";
        GenJnlLine."Org.System Line no." := InvoicePostingBuffer."Org.System Line No.";
        GenJnlLine."User Id" := CopyStr(UserId, 1, 50);
        recuser.SETRANGE(recuser."User Name", UserId);
        IF recuser.FindSet() THEN;
        GenJnlLine."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        GenJnlLine."User Created Date" := CREATEDATETIME(WorkDate(), Time);
        //BEGSUba 10282019
    end;


    var
        recCustomer: Record Customer;
        recuser: Record User;
}