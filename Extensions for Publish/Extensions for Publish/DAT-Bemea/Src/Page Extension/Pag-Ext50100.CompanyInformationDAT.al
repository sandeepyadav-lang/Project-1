pageextension 50100 "CompanyInformation_DAT" extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Tax Invoice"; Rec."Tax Invoice")
            {
                Caption = 'Tax Invoice';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Invoice field.';
            }
        }
        addafter(IBAN)
        {
            field("Bank No(LCY)"; Rec."Bank No(LCY)")
            {
                CaptionML = ENU = 'Bank 1 (LCY)';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Bank No(LCY) field.';
            }
            field("Bank No.(USD)"; Rec."Bank No.(USD)")
            {
                CaptionML = ENU = 'Bank 1 (USD)';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Bank No.(USD) field.';
            }
            field("Bank No2(LCY)"; Rec."Bank No2(LCY)")
            {
                CaptionML = ENU = 'Bank 2 (LCY)';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Bank No2(LCY) field.';
            }
            field("Bank No2(USD)"; Rec."Bank No2(USD)")
            {
                CaptionML = ENU = 'Bank 2 (USD)';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Bank No2(USD) field.';
            }
        }
        addafter("User Experience")
        {
            group("Control Diglog")
            {
                Caption = 'Control Diglog';
                field("Hide Diglog"; Rec."Hide Diglog")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Hide Diglog - Config. Packge field.';
                }
            }
        }
    }
}