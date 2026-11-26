pageextension 50128 "PostedSalesCreditMemos_DAT" extends "Posted Sales Credit Memos"
{
    layout
    {
        addafter("Document Exchange Status")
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
        }
    }
    actions
    {
        addafter("&Print")
        {
            action(PrintBulkInvoices)
            {
                ApplicationArea = All;
                Caption = 'Print Bulk Invoices';
                Image = Report2;
                ToolTip = 'Executes the Print Bulk Invoices action.';

                trigger OnAction()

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
        addafter("&Print_Promoted")
        {
            actionref(PrintBulkInvoices_Promoted; PrintBulkInvoices)
            {
            }
        }
        addafter(AttachAsPDF_Promoted)
        {
            actionref(PostedsalesCredimemoDAT_Promoted; PostedsalesCredimemoDAT)
            {
            }

        }
    }
    var
        SalesInvHeader: Record "Sales Cr.Memo Header";
}