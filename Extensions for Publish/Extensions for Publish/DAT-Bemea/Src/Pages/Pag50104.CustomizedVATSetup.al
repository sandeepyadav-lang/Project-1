page 50104 "Customized VAT Setup"
{
    PageType = List;
    SourceTable = "Customized VAT Setup";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tax Area Code"; Rec."Tax Area Code")
                {
                    Caption = 'Tax Area Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tax Area Code field.';
                }
                field("Tax Group Code"; Rec."Tax Group Code")
                {
                    Caption = 'Tax Group Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tax Group Code field.';
                }
                field("From Date"; Rec."From Date")
                {
                    Caption = 'From Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Date field.';
                }
                field(Calculation; Rec.Calculation)
                {
                    Caption = 'Calculation';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Calculation field.';
                }
                field("Reverse VAT percentage"; Rec."Reverse VAT percentage")
                {
                    Caption = 'Reverse VAT percentage';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reverse VAT percentage field.';
                }
                field("Base Percentage"; Rec."Base Percentage")
                {
                    Caption = 'Base Percentage';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Base Percentage field.';
                }
                field("Fixed Amount"; Rec."Fixed Amount")
                {
                    Caption = 'Fixed Amount';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Fixed Amount field.';
                }
            }
        }
    }
}