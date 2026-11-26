page 69002 "Sales Inv. ZATCA QR Code"
{
    ApplicationArea = All;
    Caption = 'Sales Inv. ZATCA QR Code';
    PageType = CardPart;
    SourceTable = "Sales Invoice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                ShowCaption = false;
                field("ZATCA E-Invoice ID"; Rec."ZATCA E-Invoice ID")
                {
                    ToolTip = 'Specifies the value of the ZATCA E-Invoice ID field.';
                    Caption = 'E-Invoice ID:';

                }
                field("ZATCA E-Invoice QR Code"; Rec."ZATCA E-Invoice QR Code")
                {
                    ToolTip = 'Specifies the value of the ZATCA E-Invoice QR Code field.';
                    ShowCaption = false;
                }
            }
        }
    }
}
