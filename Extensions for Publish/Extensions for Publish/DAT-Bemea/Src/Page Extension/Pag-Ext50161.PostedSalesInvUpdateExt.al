// DD- Discussed with Jawad - 10-11-2025 - START
pageextension 50161 PostedSalesInvUpdate_Ext extends "Posted Sales Inv. - Update"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Manual - Invoice"; Rec."Manual - Invoice")
            {
                Caption = 'Stand. VAT Calculation';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
                Editable = true;
            }
        }
    }
}
// DD- Discussed with Jawad - 10-11-2025 - END