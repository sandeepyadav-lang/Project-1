codeunit 50109 "Purch.-Post DAT"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post Invoice Events", OnPostLedgerEntryOnBeforeGenJnlPostLine, '', false, false)]
    local procedure "Purch. Post Invoice Events_OnPostLedgerEntryOnBeforeGenJnlPostLine"(var GenJnlLine: Record "Gen. Journal Line"; var PurchHeader: Record "Purchase Header"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line"; PreviewMode: Boolean; SuppressCommit: Boolean; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        //Pradeep@BEG---09/12/2020---Start
        //BEGSuba 10282019
        GenJnlLine."Booking ID Filter" := PurchHeader."Booking ID Filter";  //PurchLineACY
        GenJnlLine."Voucher No Filter" := PurchHeader."Voucher No Filter";
        GenJnlLine.TRX_Date := PurchHeader.TRX_Date;
        GenJnlLine.SRVDTFRM := PurchHeader.SRVDTFRM;
        GenJnlLine.Validate("Dimension Set ID", PurchHeader."Dimension Set ID");
        GenJnlLine."Customer/Supplier Name" := PurchHeader."Buy-from Vendor Name";
        // GenJnlLine."Customer/Supplier Name" := CopyStr(PurchHeader."Buy-from Vendor Name", 1, 20);
        GenJnlLine.VALIDATE("Tax Area Code", PurchHeader."Tax Area Code");
        GenJnlLine."Item Type Code" := PurchHeader."No.";
        GenJnlLine."Org.System Line no." := TotalPurchLineLCY."Line No.";
        recuser.Reset();
        recuser.SETRANGE(recuser."User Name", USERID);
        IF recuser.FindSet() THEN;
        GenJnlLine."User Id" := CopyStr(USERID, 1, 50);
        GenJnlLine."User Created Date" := CURRENTDATETIME;
        GenJnlLine."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        //BEGSuba 10282019
        //Pradeep@BEG---09/12/2020---End
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchInvHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnBeforePurchInvHeaderInsert"(var PurchInvHeader: Record "Purch. Inv. Header"; var PurchHeader: Record "Purchase Header"; CommitIsSupressed: Boolean)
    begin
        PurchInvHeader."User Created Date" := CreateDateTime(WorkDate(), TIME);
        //BEGSuba 10292019
        //Commented by Pradeep@BEG---09122020---Start
        // {
        PurchInvHeader."Booking ID Filter" := PurchHeader."Booking ID Filter";
        PurchInvHeader."Voucher No Filter" := PurchHeader."Voucher No Filter";
        PurchInvHeader.SRVDTFRM := PurchHeader.SRVDTFRM;
        PurchInvHeader.TRX_Date := PurchHeader.TRX_Date;
        PurchInvHeader."Agent Reference" := PurchHeader."Agent Reference";
        // }
        //Commented by Pradeep@BEG---09122020---End
        recuser.Reset();
        recuser.SETRANGE("User Name", UserId);
        IF recuser.FindSet() THEN;
        PurchInvHeader."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        //BEGSuba 10292019
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePurchCrMemoHeaderInsert, '', false, false)]
    local procedure "Purch.-Post_OnBeforePurchCrMemoHeaderInsert"(var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchHeader: Record "Purchase Header"; CommitIsSupressed: Boolean)
    begin
        //BEGSuba 10292019
        PurchCrMemoHdr."User Created Date" := CREATEDATETIME(WorkDate(), TIME);
        // {   //Commented by Pradeep@BEG---09122020----Start
        PurchCrMemoHdr."Booking ID Filter" := PurchHeader."Booking ID Filter";
        PurchCrMemoHdr."Voucher No Filter" := PurchHeader."Voucher No Filter";
        PurchCrMemoHdr.TRX_Date := PurchHeader.TRX_Date;
        PurchCrMemoHdr.SRVDTFRM := PurchHeader.SRVDTFRM;
        PurchCrMemoHdr."Agent Reference" := PurchHeader."Agent Reference";
        // }   //Commented by Pradeep@BEG---09122020----Start
        recuser.RESET();
        recuser.SETRANGE("User Name", USERID);
        IF recuser.FINDSET() THEN;
        PurchCrMemoHdr."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        //BEGSuba 10292019
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post Invoice Events", OnPrepareGenJnlLineOnAfterCopyToGenJnlLine, '', false, false)]
    local procedure "Purch. Post Invoice Events_OnPrepareGenJnlLineOnAfterCopyToGenJnlLine"(var GenJnlLine: Record "Gen. Journal Line"; PurchHeader: Record "Purchase Header"; InvoicePostingBuffer: Record "Invoice Posting Buffer" temporary)
    begin
        //BEGSuba 10282019  //Pradeep@BEG---09/12/2020---Start
        IF InvoicePostingBuffer."Booking ID Filter" = '' THEN
            GenJnlLine."Booking ID Filter" := InvoicePostingBuffer."Booking ID Filter";
        IF InvoicePostingBuffer."Voucher No Filter" = '' THEN
            GenJnlLine."Voucher No Filter" := InvoicePostingBuffer."Voucher No Filter";
        IF InvoicePostingBuffer.SRVDTFRM = 0D THEN
            GenJnlLine.SRVDTFRM := InvoicePostingBuffer.SRVDTFRM;
        IF InvoicePostingBuffer."Customer/Supplier Name" = '' THEN
            GenJnlLine."Customer/Supplier Name" := InvoicePostingBuffer."Customer/Supplier Name";
        IF InvoicePostingBuffer."Tax Area Code" = '' THEN
            GenJnlLine."Tax Area Code" := InvoicePostingBuffer."Tax Area Code";
        IF InvoicePostingBuffer."Item Type Code" = '' THEN
            GenJnlLine."Item Type Code" := InvoicePostingBuffer."Item Type Code";
        IF InvoicePostingBuffer."Org.System Line No." = 0 THEN
            GenJnlLine."Org.System Line no." := InvoicePostingBuffer."Org.System Line No.";
        //  }
        // {
        recuser.Reset();
        recuser.SETRANGE(recuser."User Name", UserId);
        IF recuser.FindSet() THEN;
        GenJnlLine."User Id" := CopyStr(UserId, 1, 50);
        GenJnlLine."User Created Date" := CREATEDATETIME(WorkDate(), Time);
        GenJnlLine."User Created Name" := CopyStr(recuser."Full Name", 1, 50);
        // }  ////Pradeep@BEG---09/12/2020---End
        //BEGSuba 10282019
    end;




    var
        recuser: Record User;
}