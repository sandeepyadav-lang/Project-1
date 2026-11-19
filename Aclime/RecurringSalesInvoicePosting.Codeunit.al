codeunit 50107 "Recurring Invoice Posting"
{
    SingleInstance = true;

    var
        FromRecurringSalesInvoice: Boolean;

    procedure SetIsFromRecurringSalesInvoice(SetRecurringSalesInvoice: Boolean)
    begin
        FromRecurringSalesInvoice := SetRecurringSalesInvoice;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostSalesDoc, '', false, false)]
    local procedure OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    var
        RecurringSalesInvoice: Record "Recurring Sales Invoice";
    begin
        if PreviewMode or (SalesInvHdrNo = '') or (SalesHeader."Recurring Sales Entry No." = 0) then
            exit;

        if RecurringSalesInvoice.Get(SalesHeader."Recurring Sales Entry No.") then begin
            RecurringSalesInvoice."Last Posted Sales Invoice No." := SalesInvHdrNo;
            RecurringSalesInvoice.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopySalesDocOnAfterTransferPostedInvoiceFields, '', false, false)]
    local procedure OnCopySalesDocOnAfterTransferPostedInvoiceFields(var ToSalesHeader: Record "Sales Header"; SalesInvoiceHeader: Record "Sales Invoice Header"; OldSalesHeader: Record "Sales Header")
    var
        PaymentTerms: Record "Payment Terms";
        RecurringSalesInvoice: Record "Recurring Sales Invoice";
    begin
        if ToSalesHeader."Document Type" <> ToSalesHeader."Document Type"::Quote then
            exit;
        if ToSalesHeader."Recurring Sales Entry No." = 0 then
            exit;
        if not RecurringSalesInvoice.Get(ToSalesHeader."Recurring Sales Entry No.") then
            exit;
        if not FromRecurringSalesInvoice then
            exit;
        ToSalesHeader.Validate("Order Date", RecurringSalesInvoice."Renewal Date");
        ToSalesHeader.Validate("Document Date", RecurringSalesInvoice."Renewal Date");
        ToSalesHeader.Validate("Shipment Date", OldSalesHeader."Shipment Date");
        if RecurringSalesInvoice."Relationship Manager" <> '' then
            ToSalesHeader.Validate("Salesperson Code", RecurringSalesInvoice."Relationship Manager");
        if ToSalesHeader."Payment Terms Code" <> '' then begin
            PaymentTerms.Get(ToSalesHeader."Payment Terms Code");
            ToSalesHeader.Validate("Due Date", CalcDate(PaymentTerms."Due Date Calculation", ToSalesHeader."Document Date"));
        end else
            ToSalesHeader.Validate("Due Date", RecurringSalesInvoice."Renewal Date");
    end;
}
