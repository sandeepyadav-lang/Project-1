pageextension 69008 PstdSalesCrMemoUpdateExt extends "Pstd. Sales Cr. Memo - Update"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Customer PO No."; Rec."Customer PO No.")
            {
                ApplicationArea = all;
                Visible = Visible;
                Editable = true;
                ToolTip = 'Specifies the value of the Customer PO No. field.';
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