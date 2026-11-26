pageextension 69006 "Company Information" extends "Company Information"
{
    layout
    {
        addafter("System Indicator")
        {
            group("E-Invoicing")
            {
                field(ZATCA; Rec.ZATCA)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ZATCA field.';
                }
            }
        }
        addafter("Phone No.")
        {
            field("P.O. Box"; Rec."P.O. Box")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the P.O. Box field.';
            }
        }
    }
}