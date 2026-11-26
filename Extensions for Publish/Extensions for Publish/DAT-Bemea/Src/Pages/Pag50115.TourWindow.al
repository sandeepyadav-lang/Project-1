page 50115 "Tour Window"
{
    Caption = 'Tour Window';
    ApplicationArea = All;
    PageType = Document;
    UsageCategory = Documents;
    SourceTable = "Tour Window";

    layout
    {
        area(content)
        {
            group("Tour Window")
            {
                Caption = 'Tour Window';
                field("Booking Ref. No."; Rec."Booking Ref. No.")
                {
                    Caption = 'Booking Ref. No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking Ref. No. field.';
                }
                field("Voucher No."; Rec."Voucher No.")
                {
                    Caption = 'Voucher No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher No. field.';
                }
                field("Agent Code"; Rec."Agent Code")
                {
                    Caption = 'Agent Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Code field.';
                }
                field("Vendor Code"; Rec."Vendor Code")
                {
                    Caption = 'Vendor Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Code field.';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    Caption = 'Salesperson Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Salesperson Code field.';
                }
                field("Travel Date"; Rec."Travel Date")
                {
                    Caption = 'Travel Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Travel Date field.';
                }
            }
            group(Transactions)
            {
                Caption = 'Transactions';
#pragma warning disable AL0269
                part("AR Transactions"; "Tour Window CL Entries")
                {
                    Caption = 'AR Transactions';
                    ApplicationArea = All;
                }
                part("AP Transactions"; "Tour Window VL Entries")
                {
                    Caption = 'AP Transactions';
                    ApplicationArea = All;
                }
#pragma warning restore AL0269
            }
            group("Receipts & Payments")
            {
                Caption = 'Receipts & Payments';
            }
        }
        area(factboxes)
        {
            part("Customer Sales Lines"; "Customer Sales Lines")
            {
                Caption = 'Customer Sales Lines';
                ApplicationArea = All;
            }
            part("Vendor Purchase Lines"; "Vendor Purchase Lines")
            {
                Caption = 'Vendor Purchase Lines';
                ApplicationArea = All;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = All;
            }
        }
    }
}