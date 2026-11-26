pageextension 50111 "SalesInvoice_DAT" extends "Sales Invoice"
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("Requested Delivery Date"; Rec."Requested Delivery Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the date that the customer has asked for the order to be delivered.';
            }
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
        }
        addafter("Job Queue Status")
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
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            field("Manual - Invoice"; Rec."Manual - Invoice")
            {
                Caption = 'Stand. VAT Calculation';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
                trigger OnValidate()
                begin
                    CurrPage.SalesLines.PAGE.Update(false);
                end;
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Manual - Invoice" := true;
    end;
}