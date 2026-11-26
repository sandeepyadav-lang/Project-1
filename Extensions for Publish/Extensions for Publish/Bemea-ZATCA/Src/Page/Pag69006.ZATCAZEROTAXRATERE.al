page 69006 "ZATCA ZERO TAX RATE RE"
{
    ApplicationArea = All;
    Caption = 'ZATCA Phase-2 Zero Tax Rate Reason Codes';
    PageType = List;
    SourceTable = "ZATCA ZERO TAX RATE RE";
    UsageCategory = Lists;
    Editable = true;

    layout
    {
        area(Content)
        {

            repeater(General)
            {
                Visible = Visible;
                field("Tax Exemption ReasonCode"; Rec."Tax Exemption ReasonCode")
                {
                    ToolTip = 'Specifies the value of the TextExemptionCode field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field("Arabic Description"; Rec."Arabic Description")
                {
                    ToolTip = 'Specifies the value of the ArabicDescription field.', Comment = '%';
                }
                field("TaxCategory"; Rec."Tax Category")
                {
                    ToolTip = 'Specifies the value of the TextCategory field.', Comment = '%';
                }
                field("Default Tax Category"; Rec."Default Tax Category")
                {
                    ToolTip = 'Specifies the value of the Default Tax Category field.', Comment = '%';
                }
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
