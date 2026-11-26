pageextension 50109 "ItemList_DAT" extends "Item List"
{
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("Tax Group Code"; Rec."Tax Group Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the tax group that is used to calculate and post sales tax.';
            }
            field("GL Account No."; Rec."GL Account No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the GL Account No. field.';
            }
            field("Deferred GL Account No."; Rec."Deferred GL Account No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Deferred GL Account No. field.';
            }
            field("Tax GL Account No."; Rec."Tax GL Account No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax GL Account No. field.';
            }
            field("Deferred Tax GL Account No."; Rec."Deferred Tax GL Account No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Deferred Tax GL Account No. field.';
            }
        }
    }
}