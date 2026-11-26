pageextension 50121 "UserSetup_DAT" extends "User Setup"
{
    layout
    {
        addafter(Email)
        {
            field("Open Voucher"; Rec."Open Voucher")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Open Voucher field.';
            }
        }
    }
}