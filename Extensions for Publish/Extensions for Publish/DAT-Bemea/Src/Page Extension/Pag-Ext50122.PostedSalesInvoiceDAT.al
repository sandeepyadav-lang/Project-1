pageextension 50122 "PostedSalesInvoice_DAT" extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Due Date")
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
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
        }
        addafter(Closed)
        {
            // DD- Discussed with Jawad - 10-11-2025 - START
            field("Manual - Invoice"; Rec."Manual - Invoice")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Stand. VAT Calculation field.';
                trigger OnValidate()
                begin
                    CurrPage.SalesInvLines.PAGE.Update(false);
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
                ApplicationArea = all;
                Caption = 'Print Bulk Invoices';
                Image = Report2;
                ToolTip = 'Executes the Print Bulk Invoices action.';

                trigger OnAction()
                begin
                    SalesInvHeader.Reset();
                    SalesInvHeader.SETRANGE("No.", Rec."No.");
                    IF SalesInvHeader.FindSet() THEN
                        REPORT.RUN(Report::"Standard Sales - Invoice", TRUE, FALSE, SalesInvHeader);
                end;

            }
            action(PostedsalesInvoiceDAT)
            {
                ApplicationArea = all;
                Caption = 'Posted Sales Invoice - DAT';
                Image = Invoice;
                ToolTip = 'Executes the Posted Sales Invoice - DAT action.';

                trigger OnAction()
                var
                    SalesinvoiceHeader: Record "Sales invoice Header";
                begin
                    SalesinvoiceHeader.Reset();
                    SalesinvoiceHeader.SetRange("No.", Rec."No.");
                    If SalesinvoiceHeader.FindFirst() then
                        Report.Run(Report::"Posted Sales Invoice - DAT", true, false, SalesinvoiceHeader);
                end;
            }
            action("Tour Package Invoice DAT")
            {
                ApplicationArea = all;
                Caption = 'Tour Package Invoice - DAT';
                Image = Invoice;
                ToolTip = 'Executes the Tour Package Invoice - DAT action.';

                trigger OnAction()
                var
                    SalesinvoiceHeader: Record "Sales invoice Header";
                begin
                    SalesinvoiceHeader.Reset();
                    SalesinvoiceHeader.SetRange("No.", Rec."No.");
                    If SalesinvoiceHeader.FindFirst() then
                        Report.Run(Report::"Tour Package Invoice - DAT", true, false, SalesinvoiceHeader);
                end;
            }
            action("Tour Service Invoice DAT")
            {
                ApplicationArea = all;
                Caption = 'Tour Service Invoice - DAT';
                Image = Invoice;
                ToolTip = 'Executes the Tour Service Invoice - DAT action.';

                trigger OnAction()
                var
                    SalesinvoiceHeader: Record "Sales invoice Header";
                begin
                    SalesinvoiceHeader.Reset();
                    SalesinvoiceHeader.SetRange("No.", Rec."No.");
                    If SalesinvoiceHeader.FindFirst() then
                        Report.Run(Report::"Tour Service Invoice - DAT", true, false, SalesinvoiceHeader);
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
            actionref(PostedsalesInvoiceDAT_Promoted; PostedsalesInvoiceDAT)
            {
            }
            actionref(TourPackageInvoiceDAT_Promoted; "Tour Package Invoice DAT")
            {
            }
            actionref(TourServiceInvoiceDAT_Promoted; "Tour Service Invoice DAT")
            {
            }
        }
    }
}