codeunit 50105 "Recurring Sales Quote Mgt."
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        RecurringSalesInvoice: Record "Recurring Sales Invoice";
    begin
        RecurringSalesInvoice.SetRange("Business Status", RecurringSalesInvoice."Business Status"::Active);
        RecurringSalesInvoice.SetFilter("Renewal Date", '<>%1&<=%2', 0D, WorkDate());
        if RecurringSalesInvoice.FindSet(true) then
            repeat
                CreateQuote(RecurringSalesInvoice);
            until RecurringSalesInvoice.Next() = 0;
    end;

    procedure CreateQuote(var RecurringSalesInvoice: Record "Recurring Sales Invoice")
    var
        SalesHeader: Record "Sales Header";
        PaymentTerms: Record "Payment Terms";
        RecuringInvoicePosting: Codeunit "Recurring Invoice Posting";
    begin
        RecurringSalesInvoice.TestField("Customer No.");
        RecurringSalesInvoice.TestField("Last Posted Sales Invoice No.");
        RecurringSalesInvoice.TestField("Renewal Date");
        RecurringSalesInvoice.TestField("License Renewal Date");
        SalesHeader.Init();
        SalesHeader."Document Type" := SalesHeader."Document Type"::Quote;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Recurring Sales Entry No.", RecurringSalesInvoice."Entry No.");
        SalesHeader.Modify();
        RecuringInvoicePosting.SetIsFromRecurringSalesInvoice(true);
        if not TryCopySalesDocument(SalesHeader, RecurringSalesInvoice."Last Posted Sales Invoice No.") then begin
            RecuringInvoicePosting.SetIsFromRecurringSalesInvoice(false);
            Error(GetLastErrorText());
        end;
        RecuringInvoicePosting.SetIsFromRecurringSalesInvoice(false);

        RecurringSalesInvoice."Last Quotation No." := SalesHeader."No.";
        RecurringSalesInvoice."Renewal Date" := CalcDate(RecurringSalesInvoice."Renewal Frequency", RecurringSalesInvoice."Renewal Date");
        RecurringSalesInvoice."License Renewal Date" := CalcDate(RecurringSalesInvoice."License Renewal Frequency", RecurringSalesInvoice."License Renewal Date");
        RecurringSalesInvoice.Modify(true);
    end;

    [TryFunction]
    local procedure TryCopySalesDocument(var SalesHeader: Record "Sales Header"; PostedInvoiceNo: Code[20])
    var
        CopyDocumentMgt: Codeunit "Copy Document Mgt.";
    begin
        CopyDocumentMgt.SetProperties(true, true, false, false, true, false, false);
        // CopyDocumentMgt.SetHideProcessWindow(true);
        CopyDocumentMgt.CopySalesDoc(
            "Sales Document Type From"::"Posted Invoice",
            PostedInvoiceNo,
            SalesHeader);
    end;
}
