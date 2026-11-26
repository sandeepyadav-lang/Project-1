pageextension 69004 "Sales Cr Memo Subform" extends "Sales Cr. Memo Subform"
{
    layout
    {
        // Add changes to page layout here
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
        // Add changes to page actions here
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