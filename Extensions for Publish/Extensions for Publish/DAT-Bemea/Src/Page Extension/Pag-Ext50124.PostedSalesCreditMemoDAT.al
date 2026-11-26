pageextension 50124 "PostedSalesCreditMemo_DAT" extends "Posted Sales Credit Memo"
{
    layout
    {
        addafter("Document Date")
        {
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
            field("Pax Name"; Rec."Pax Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Pax Name field.';
            }
        }
        addafter("Pre-Assigned No.")
        {
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            // DD- Discussed with Jawad - 10-11-2025 - START
            field("Manual - Credit Memo"; Rec."Manual - Credit Memo")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
                trigger OnValidate()
                begin
                    CurrPage.SalesCrMemoLines.PAGE.Update(false);
                end;
            }
            // DD- Discussed with Jawad - 10-11-2025 - END
            field("Techno Heaven"; Rec."Techno Heaven")
            {
                Caption = 'Techno Heaven';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Techno Heaven field.';
            }
            field("Travel Box"; Rec."Travel Box")
            {
                Caption = 'Travel Box';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Travel Box field.';
            }
        }
    }
    actions
    {
        addafter(Print)
        {
            action(PrintBulkInvoices)
            {
                ApplicationArea = All;
                Caption = 'Print Bulk Invoices';
                Image = Report2;
                ToolTip = 'Executes the Print Bulk Invoices action.';

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Cr.Memo Header";
                begin
                    SalesInvHeader.Reset();
                    SalesInvHeader.SETRANGE("No.", Rec."No.");
                    IF SalesInvHeader.FindSet() THEN
                        REPORT.RUN(Report::"Standard Sales - Credit Memo", TRUE, FALSE, SalesInvHeader);
                end;
            }
            action(PostedsalesCredimemoDAT)
            {
                ApplicationArea = all;
                Caption = 'Posted Sales Credit Memo - DAT';
                Image = Invoice;
                ToolTip = 'Executes the Posted Sales Credit Memo - DAT action.';

                trigger OnAction()
                var
                    SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                begin
                    SalesCrMemoHeader.Reset();
                    SalesCrMemoHeader.SetRange("No.", Rec."No.");
                    If SalesCrMemoHeader.FindFirst() then
                        Report.Run(Report::"Posted Sales Credit Memo - DAT", true, false, SalesCrMemoHeader);
                end;
            }
        }
        addafter(Print_Promoted)
        {
            actionref(PrintBulkInvoices_Promoted; PrintBulkInvoices)
            {
            }
        }
        addafter(SendCustom_Promoted)
        {
            actionref(PostedsalesCredimemoDAT_Promoted; PostedsalesCredimemoDAT)
            {
            }
        }
    }
}