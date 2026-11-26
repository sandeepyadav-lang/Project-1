pageextension 50112 "SalesCreditMemo_DAT" extends "Sales Credit Memo"
{
    layout
    {
        addafter("Applies-to ID")
        {
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field("Pax Name"; Rec."Pax Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Pax Name field.';
            }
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
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            // DD- Discussed with Jawad - 10-11-2025 - START
            field("Manual - Credit Memo"; Rec."Manual - Credit Memo")
            {
                Caption = 'Stand. VAT Calculation';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
                trigger OnValidate()
                begin
                    CurrPage.SalesLines.PAGE.Update(false);
                end;
            }
            // DD- Discussed with Jawad - 10-11-2025 - END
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
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Manual - Credit Memo" := true;
    end;
}