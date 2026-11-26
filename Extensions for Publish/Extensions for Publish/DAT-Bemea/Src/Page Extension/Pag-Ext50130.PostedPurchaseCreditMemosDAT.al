pageextension 50130 "PostedPurchaseCreditMemos_DAT" extends "Posted Purchase Credit Memos"
{
    layout
    {
        addafter("Applies-to Doc. Type")
        {
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
        }
    }
}