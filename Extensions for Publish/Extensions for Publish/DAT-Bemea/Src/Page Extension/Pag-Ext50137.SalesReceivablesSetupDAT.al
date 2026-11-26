pageextension 50137 "SalesReceivablesSetup_DAT" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Salesperson Dimension Code")
        {
            field("Booking Reference"; Rec."Booking Reference")
            {
                ToolTip = 'Specifies the value of the Booking Reference field.';
                ApplicationArea = all;
            }
            field("Voucher No."; Rec."Voucher No.")
            {
                ToolTip = 'Specifies the value of the Voucher No. field.';
                ApplicationArea = all;
            }
        }
        addafter("Direct Debit Mandate Nos.")
        {
            field("Receipt Allocation No. Series"; Rec."Receipt Allocation No. Series")
            {
                ToolTip = 'Specifies the value of the Receipt Allocation No. Series field.';
                ApplicationArea = all;
            }
            field("Default Unallocation Group"; Rec."Default Unallocation Group")
            {
                ToolTip = 'Specifies the value of the Default Unallocation Group field.';
                ApplicationArea = all;
            }
        }
    }
}