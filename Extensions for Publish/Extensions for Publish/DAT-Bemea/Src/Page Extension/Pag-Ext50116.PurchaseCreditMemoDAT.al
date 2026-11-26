pageextension 50116 "PurchaseCreditMemo_DAT" extends "Purchase Credit Memo"
{
    layout
    {
        addafter(Status)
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
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            field("Techno Heaven"; Rec."Techno Heaven")
            {
                Caption = 'Techno Heaven';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Techno Heaven field.';
            }
            field("Travel Box"; Rec."Travel Box")
            {
                Caption = 'Travel Box';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Travel Box field.';
            }
        }
    }
}