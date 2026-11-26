page 50107 "Receipt Allocation List"
{
    CardPageID = "Receipt Allocation Card";
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "Receipt Allocation Header";
    SourceTableView = where(Posted = const(false));
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Caption = 'Allocation Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Allocation Type field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Customer Code"; Rec."Customer Code")
                {
                    Caption = 'Customer Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Code field.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    Caption = 'Customer Name';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Name field.';
                }
            }
        }
    }
}