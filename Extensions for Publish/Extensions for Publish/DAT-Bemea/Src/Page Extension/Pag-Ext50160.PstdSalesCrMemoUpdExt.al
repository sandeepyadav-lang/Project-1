// DD- Discussed with Jawad - 10-11-2025 - START
pageextension 50160 PstdSalesCrMemoUpdExt extends "Pstd. Sales Cr. Memo - Update"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Manual - Credit Memo"; Rec."Manual - Credit Memo")
            {
                Caption = 'Stand. VAT Calculation';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
            }
        }
    }
}
// DD- Discussed with Jawad - 10-11-2025 - END