codeunit 69004 "Event Management"
{
    [EventSubscriber(ObjectType::Page, Page::"Posted Sales Inv. - Update", OnAfterRecordChanged, '', false, false)]
    local procedure OnAfterRecordChangedPostedSalesInvoice(var SalesInvoiceHeader: Record "Sales Invoice Header"; xSalesInvoiceHeader: Record "Sales Invoice Header"; var IsChanged: Boolean)
    begin
        IsChanged := (SalesInvoiceHeader."Customer PO No." <> xSalesInvoiceHeader."Customer PO No.") or (SalesInvoiceHeader."Manual - Invoice" <> xSalesInvoiceHeader."Manual - Invoice");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Inv. Header - Edit", OnOnRunOnBeforeTestFieldNo, '', false, false)]
    local procedure OnOnRunOnBeforeTestFieldNoPostedSalesInvoice(var SalesInvoiceHeader: Record "Sales Invoice Header"; SalesInvoiceHeaderRec: Record "Sales Invoice Header")
    begin
        SalesInvoiceHeader."Customer PO No." := SalesInvoiceHeaderRec."Customer PO No.";
        SalesInvoiceHeader."Manual - Invoice" := SalesInvoiceHeaderRec."Manual - Invoice";
    end;

    [EventSubscriber(ObjectType::Page, Page::"Pstd. Sales Cr. Memo - Update", OnAfterRecordChanged, '', false, false)]
    local procedure OnAfterRecordChangedPostedsalescreditmemo(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; xSalesCrMemoHeader: Record "Sales Cr.Memo Header"; var IsChanged: Boolean)
    begin
        IsChanged := (SalesCrMemoHeader."Customer PO No." <> xSalesCrMemoHeader."Customer PO No.") or (SalesCrMemoHeader."Manual - Credit Memo" <> xSalesCrMemoHeader."Manual - Credit Memo");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Credit Memo Hdr. - Edit", OnBeforeSalesCrMemoHeaderModify, '', false, false)]
    local procedure OnBeforeSalesCrMemoHeaderModify(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; FromSalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        SalesCrMemoHeader."Customer PO No." := FromSalesCrMemoHeader."Customer PO No.";
        SalesCrMemoHeader."Manual - Credit Memo" := FromSalesCrMemoHeader."Manual - Credit Memo";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Correct Posted Sales Invoice", OnBeforeSalesHeaderInsert, '', false, false)]
    local procedure OnBeforeSalesHeaderInsert(var SalesHeader: Record "Sales Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; CancellingOnly: Boolean)
    begin
        SalesHeader."Customer PO No." := SalesInvoiceHeader."Customer PO No.";
    end;
}