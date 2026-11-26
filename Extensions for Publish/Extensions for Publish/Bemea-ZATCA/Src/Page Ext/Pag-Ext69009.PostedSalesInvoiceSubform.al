pageextension 69009 PostedSalesInvoiceSubform extends "Posted Sales Invoice Subform"
{

    layout
    {
        addlast(Control1)
        {
            field("ZATCA Tax Exempt. Reason Code"; Rec."ZATCA Tax Exempt. Reason Code")
            {
                Visible = Visible;
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Exemption Reason Code field.';
            }
            field("ZATCA Tax Exemption Reason"; Rec."ZATCA Tax Exemption Reason")
            {
                Visible = Visible;
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Exemption Reason field.';
            }
            field("ZATCA Tax Category"; Rec."ZATCA Tax Category")
            {
                ApplicationArea = all;
                Visible = Visible;
                ToolTip = 'Specifies the value of the Tax Category field.';
            }
        }
    }

    actions
    {
        addafter(DocAttach)
        {
            action(UpdateZATCAdetails)
            {
                ApplicationArea = All;
                Caption = 'Update ZATCA Details';
                Image = UpdateDescription;
                Visible = Visible;
                Enabled = Enabled;
                ToolTip = 'Executes the Update ZATCA Details action.';

                trigger OnAction()
                var
                    UpdateZATCADetails: Report "Update ZATCA Details";
                begin
                    UpdateZATCADetails.SetPostedSalesInvoice(Rec);
                    UpdateZATCADetails.SetDocument(false);
                    UpdateZATCADetails.RunModal();
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
    begin
        Visiblity();
        Enablity(Rec);
    end;

    trigger OnAfterGetRecord()
    var
    begin
        Visiblity();
        Enablity(Rec);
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

    procedure Enablity(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetRange("No.", SalesInvoiceLine."Document No.");
        if SalesInvoiceHeader.FindFirst() then
            if SalesInvoiceHeader."ZATCA E-Invoice ID" <> '' then
                Enabled := false
            else
                Enabled := true;
    end;

    var
        Visible: boolean;
        Enabled: Boolean;



}