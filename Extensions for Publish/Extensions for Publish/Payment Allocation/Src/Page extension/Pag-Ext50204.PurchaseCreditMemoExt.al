pageextension 50204 PurchaseCreditMemoExt extends "Purchase Credit Memo"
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