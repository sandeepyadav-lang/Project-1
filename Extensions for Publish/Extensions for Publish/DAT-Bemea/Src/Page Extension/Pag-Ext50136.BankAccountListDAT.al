pageextension 50136 "BankAccountList_DAT" extends "Bank Account List"
{
    layout
    {
        addafter("Search Name")
        {
            field(Balance; Rec.Balance)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the bank account''s current balance denominated in the applicable foreign currency.';
            }
            field("Bank Acccont Name"; Rec."Bank Acccont Name")
            {
                ApplicationArea = Basic, Suite;
                CaptionML = ENU = '<Bank Acc Name>';
                ToolTip = 'Specifies the value of the Bank Acccont Name field.';
            }
            field("Balance (LCY)"; Rec."Balance (LCY)")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the bank account''s current balance in LCY.';
            }
        }
    }
}