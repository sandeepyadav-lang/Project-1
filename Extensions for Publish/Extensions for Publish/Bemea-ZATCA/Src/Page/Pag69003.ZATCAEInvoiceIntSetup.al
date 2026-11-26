page 69003 "ZATCA E-Invoice Int. Setup"
{
    ApplicationArea = All;
    Caption = 'ZATCA E-Invoice Integration Setup';
    PageType = Card;
    SourceTable = "Zatca E-Invoice Int. Setup";
    UsageCategory = Administration;
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Visible = Visible;
                field(URL; Rec.URL)
                {
                    ToolTip = 'Specifies the value of the URL field.';
                    MultiLine = true;
                }
                field(Username; Rec.Username)
                {
                    ToolTip = 'Specifies the value of the Username field.';
                    Visible = false;
                }
                field(Password; Rec.Password)
                {
                    ToolTip = 'Specifies the value of the Password field.';
                    Visible = false;
                }
                field("E-Invoice Start From"; Rec."E-Invoice Start From")
                {
                    ToolTip = 'Specifies the value of the E-Invoice Start From field.';
                }
            }
            //Added By VG 19/01/2026
            group(Setup)
            {
                Caption = 'Setup';
                field("Default Tax Category"; Rec."Default Tax Category")
                {
                    ToolTip = 'Specifies the value of the Default Tax Category field.';
                }
            }
            //Added By VG 19/01/2026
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
