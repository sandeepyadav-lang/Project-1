
page 50210 "Purchase Invoice Staging Card"
{
    Caption = 'Purchase Invoice Staging Card';
    PageType = Card;
    ApplicationArea = all;
    UsageCategory = Administration;
    SourceTable = "Purchase Header - Staging2";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    Caption = 'Document type';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document type field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Buy-from Vendor No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';

                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    Caption = 'Pay-from Vendor No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Pay-from Vendor No. field.';
                }
                field("Posting Description"; Rec."Posting Description")
                {
                    Caption = 'Posting Description';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Description field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    Caption = 'Order Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Order Date field.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Due Date field.';
                }
                field(TRX_Date; Rec.TRX_Date)
                {
                    Caption = 'TRX_Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TRX_Date field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Booking ID Filter"; Rec."Booking ID Filter")
                {
                    Caption = 'Booking ID Filter';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Booking ID Filter field.';
                }
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    Caption = 'Voucher No Filter';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field("Vendor Invoice No."; Rec."Vendor Invoice No.")
                {
                    Caption = 'Vendor Invoice No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Invoice No. field.';
                }
                field("Vendor Cr. Memo No."; Rec."Vendor Cr. Memo No.")
                {
                    Caption = 'Vendor Cr. Memo No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Cr. Memo No. field.';
                }
                field("Your Reference"; Rec."Your Reference")
                {
                    Caption = 'Your Reference';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Your Reference field.';
                }
                field("From Template"; Rec."From Template")
                {
                    Caption = 'From Template';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the From Template field.';
                }
                field(Created; Rec.Created)
                {
                    Caption = 'Created';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Created field.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    Caption = 'Invoiced';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoiced field.';
                }
                field("Travel Box"; Rec."Travel Box")
                {
                    Caption = 'Travel Box';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Travel Box field.';
                }
                field("Techno Heaven"; Rec."Techno Heaven")
                {
                    Caption = 'Techno Heaven';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Techno Heaven field.';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Status';
                    ApplicationArea = All;
                    Style = Strong;
                    ToolTip = 'Specifies the value of the Status field.';
                }
            }
            group(Lines)
            {
                field("Line No."; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field(Type; Rec.Type)
                {
                    Caption = 'Type';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    Caption = 'Item No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Prod. Posting Group field.';
                }
                field("VAT Difference"; Rec."VAT Difference")
                {
                    Caption = 'VAT Difference';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Difference field.';
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Amount field.';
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
            }
            group("Invoice Details")
            {
                Caption = 'Invoice Details';
                field("Currency Code"; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    Caption = 'Currency Factor';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Factor field.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 1 Code field.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Shortcut Dimension 2 Code field.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Import Staging Invoice")
            {
                Caption = 'Import Staging Invoice - Excel';
                Image = ImportExcel;
                ApplicationArea = ALL;
                ToolTip = 'Executes the Import Staging Invoice - Excel action.';

                trigger OnAction()
                begin
                    Staging2Management.ReadExcelSheet();
                end;
            }
            action("Create Invoice")
            {
                Caption = 'Create Invoice';
                Image = "Invoicing-New";
                ApplicationArea = ALL;
                Visible = Rec."Document Type" = Rec."Document Type"::Invoice;
                ToolTip = 'Executes the Create Invoice action.';

                trigger OnAction()
                begin
                    Staging2Management.CreatePurchaseRecord(Rec);
                end;
            }
            action("Create Credit Memo")
            {
                Caption = 'Create Creadit Memo';
                Image = "Invoicing-New";
                ApplicationArea = ALL;
                Visible = Rec."Document Type" = Rec."Document Type"::"Credit Memo";
                ToolTip = 'Executes the Create Creadit Memo action.';

                trigger OnAction()
                begin
                    Staging2Management.CreatePurchaseRecord(Rec);
                end;
            }
            action("Update Purchase Document")
            {
                Caption = 'Update Purchase Document';
                Image = UpdateXML;
                ApplicationArea = ALL;
                ToolTip = 'Executes the Update Purchase Document action.';

                trigger OnAction()
                begin
                    Staging2Management.UpdatePurchaseDocument(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Staging Process';
                ShowAs = SplitButton;
                actionref("Import Staging Invoice_promoted"; "Import Staging Invoice")
                {
                }
                actionref("Create Invoice_Promoted"; "Create Invoice")
                {
                }
                actionref("Create Credit Memo_Promoted"; "Create Credit Memo")
                {
                }
                actionref("Update Purchase Document_Promoted"; "Update Purchase Document")
                {
                }
            }
        }

    }
    var
        Staging2Management: Codeunit "Staging 2 Management";
}