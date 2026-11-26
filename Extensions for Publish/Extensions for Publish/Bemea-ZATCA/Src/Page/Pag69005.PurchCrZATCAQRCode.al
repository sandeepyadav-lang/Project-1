page 69005 "Purch. Cr. ZATCA QR Code"
{
    ApplicationArea = All;
    Caption = 'Purch. Cr.Memo ZATCA QR Code';
    PageType = CardPart;
    SourceTable = "Sales Cr.Memo Header";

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
