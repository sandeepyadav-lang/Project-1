page 50209 "Purchase Inv. Staging List"
{
    // DAT001   >> Created New Page Object

    Caption = 'Purchase Invoices Staging List';
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageID = "Purchase Invoice Staging Card";
    Editable = true;
    PageType = List;
    SourceTable = "Purchase Header - Staging2";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Buy-from Vendor No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the vendor who delivered the items.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    Caption = 'Pay-to Vendor No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the vendor that you received the invoice from.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code of the currency of the amounts on the purchase lines.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the posting of the purchase document will be recorded.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    Caption = 'Due Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies when the purchase invoice is due for payment.';
                }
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
                    ToolTip = 'Specifies the value of the No. field.';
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
                    ToolTip = 'Specifies whether the record is open, waiting to be approved, invoiced for prepayment, or released to the next stage of processing.';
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
            action("Export Template")
            {
                Caption = 'Export Template';
                Image = ImportExcel;
                ApplicationArea = ALL;
                ToolTip = 'Executes the Export Template for Staging Purchase invocie.';

                trigger OnAction()
                begin
                    Staging2Management.ExportStagingPurchaseInvoice();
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
                actionref("Export Template_Promoted"; "Export Template")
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

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        NextRecNotFound: Boolean;
    begin
        if not Rec.Find(Which) then
            exit(false);

        if ShowHeader() then
            exit(true);

        repeat
            NextRecNotFound := Rec.Next() <= 0;
            if ShowHeader() then
                exit(true);
        until NextRecNotFound;

        exit(false);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        NewStepCount: Integer;
    begin
        repeat
            NewStepCount := Rec.Next(Steps);
        until (NewStepCount = 0) or ShowHeader();

        exit(NewStepCount);
    end;

    var
        ReportPrint: Codeunit "Test Report-Print";
        PurchaseHeaderStaging: Record "Purchase Header - Staging2";
        CustomisedPurchPostnew: Codeunit "Customised Purch. - Post-new";
        Staging2Management: Codeunit "Staging 2 Management";
        JobQueueActive: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        SkipLinesWithoutVAT: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        ReadyToPostQst: Label '%1 out of %2 selected orders are ready for post. \Do you want to continue and post them?', Comment = '%1 - selected count, %2 - total count';



    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookManagement: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);

        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);

        WorkflowWebhookManagement.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
    end;

    procedure SkipShowingLinesWithoutVAT()
    begin
        SkipLinesWithoutVAT := true;
    end;

    local procedure ShowHeader(): Boolean
    var
        CashFlowManagement: Codeunit "Cash Flow Management";
    begin
        if not SkipLinesWithoutVAT then
            exit(true);

        //EXIT(CashFlowManagement.GetTaxAmountFromPurchaseOrder(Rec) <> 0); //DAT001 - Commented
    end;
}