pageextension 69011 PostedSalesInvoices extends "Posted Sales Invoices"
{
    actions
    {
        addafter(Print)
        {
            action("Update ZATCA")
            {
                ApplicationArea = All;
                Image = UpdateDescription;
                Promoted = true;
                Visible = Visible;
                PromotedCategory = Category4;
                ToolTip = 'Executes the Update ZATCA action.';

                trigger OnAction()
                var
                    SalesInvoiceHeader: Record "Sales Invoice Header";
                    ZATCAEInvoice: Codeunit "ZATCA E-Invoice";
                begin
                    SalesInvoiceHeader.Reset();
                    CurrPage.SetSelectionFilter(SalesInvoiceHeader);
                    if SalesInvoiceHeader.FindSet() then
                        repeat
                            ZATCAEInvoice.UpdateSalesInvoices(SalesInvoiceHeader);
                        until SalesInvoiceHeader.Next() = 0;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
    begin
        Visiblity();
    end;

    trigger OnAfterGetRecord()
    var
    begin
        Visiblity();
    end;

    procedure Visiblity()
    var
        CompanyInformation: record "Company Information";
    begin
        CompanyInformation.Get();
        if companyinformation.ZATCA = true then
            Visible := true
        else
            visible := false;
    end;

    var
        Visible: boolean;
}