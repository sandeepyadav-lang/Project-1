pageextension 50113 "SalesOrderSubform_DAT" extends "Sales Order Subform"
{
    layout
    {
        addafter(Description)
        {
            //VG [Customer want same as chestertons]
            field("DAT Description"; Rec."DAT Description")
            {
                ApplicationArea = All;
            }
            //VG [Customer want same as chestertons]
            field("Check In Date"; Rec."Check In Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Check In Date field.';
            }
            field("Check Out Date"; Rec."Check Out Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Check In Date field.';
            }
        }
        moveafter("Line No."; "Tax Area Code")
        moveafter("Tax Area Code"; "Tax Group Code")
        addafter("Tax Group Code")
        {
            field("Reverse VAT Percentage"; Rec."Reverse VAT Percentage")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Reverse VAT Percentage field.';
            }
            field("Base Percentage"; Rec."Base Percentage")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Base Percentage field.';
            }
            field("VAT Calculation Based"; Rec."VAT Calculation Based")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the VAT Calculation Based field.';
            }
        }
    }
}