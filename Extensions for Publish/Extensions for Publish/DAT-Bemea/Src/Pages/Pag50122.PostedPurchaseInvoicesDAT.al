page 50122 "Posted Purchase Invoices -DAT"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "Purch. Inv. Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Buy-from Vendor No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field(Type; Rec.Type)
                {
                    Caption = 'Type';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                }
                field(Amount; Rec.Amount)
                {
                    Caption = 'Amount';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Caption = 'Amount Including VAT';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Amount Including VAT field.';
                }
                field("Customised PO No."; Rec."Customised PO No.")
                {
                    Caption = 'Customised PO No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customised PO No. field.';
                }
                field("Customised PO Line No."; Rec."Customised PO Line No.")
                {
                    Caption = 'Customised PO Line No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customised PO Line No. field.';
                }
                field(TRX_Date; Rec.TRX_Date)
                {
                    Caption = 'TRX_Date';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the TRX_Date field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Booking ID Filter"; Rec."Booking ID Filter")
                {
                    Caption = 'Booking ID Filter';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Booking ID Filter field.';
                }
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    Caption = 'Voucher No Filter';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field("Agent Reference"; Rec."Agent Reference")
                {
                    Caption = 'Agent Reference';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Agent Reference field.';
                }
                field("Check-In Date"; Rec."Check-In Date")
                {
                    Caption = 'Check-In Date';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Check-In Date field.';
                }
                field("Check-Out Date"; Rec."Check-Out Date")
                {
                    Caption = 'Check-Out Date';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Check-Out Date field.';
                }
            }
        }
    }
}