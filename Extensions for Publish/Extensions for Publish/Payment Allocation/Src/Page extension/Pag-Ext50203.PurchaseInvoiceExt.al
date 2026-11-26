pageextension 50203 PurchaseInvoiceExt extends "Purchase Invoice"
{
    layout
    {
        addafter("Agent Reference")
        {
            field("Your Reference"; Rec."Your Reference")
            {
                Caption = 'Your Reference';
                ApplicationArea = all;
                ToolTip = 'Specifies the vendor''s reference.';
            }
        }
    }
}