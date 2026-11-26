pageextension 50135 "BankAccountCard_DAT" extends "Bank Account Card"
{
    layout
    {
        addafter("Direct Debit Msg. Nos.")
        {
            field("Bank Acccont Name"; Rec."Bank Acccont Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Bank Acccont Name field.';
            }
        }
        addafter("Positive Pay Export Code")
        {
            field("Account Name"; Rec."Account Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Account Name field.';
            }
            field("Account Type"; Rec."Account Type")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Account Type field.';
            }
        }
    }
}