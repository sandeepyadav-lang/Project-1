codeunit 50110 "Purchase Batch Post Mgt. DAT"
{
    PROCEDURE RunBatchForPHS(VAR PurchaseHeader: Record 38; ReplacePostingDate: Boolean; PostingDate: Date; ReplaceDocumentDate: Boolean; CalcInvoiceDiscount: Boolean; Receive: Boolean; Invoice: Boolean);
    VAR
        PurchaseBatchPostMgt: Codeunit "Purchase Batch Post Mgt.";
    BEGIN
        IF ReplacePostingDate AND (PostingDate = 0D) THEN
            ERROR(PostingDateIsNotSetErr);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::Invoice, Invoice);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::Receive, Receive);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::"Calculate Invoice Discount", CalcInvoiceDiscount);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::"Posting Date", PostingDate);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::"Replace Posting Date", ReplacePostingDate);
        BatchProcessingMgt.SetParameter(Enum::"Batch Posting Parameter Type"::"Replace Document Date", ReplaceDocumentDate);

        PurchaseBatchPostMgt.SetBatchProcessor(BatchProcessingMgt);
        COMMIT();
        IF PurchaseBatchPostMgt.RUN(PurchaseHeader) THEN;
        BatchProcessingMgt.ResetBatchID();
    END;

    var
        BatchProcessingMgt: Codeunit "Batch Processing Mgt.";
        PostingDateIsNotSetErr: Label 'Enter the posting date.';
}