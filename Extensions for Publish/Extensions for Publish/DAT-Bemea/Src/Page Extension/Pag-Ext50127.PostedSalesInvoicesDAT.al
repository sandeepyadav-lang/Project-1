pageextension 50127 "PostedSalesInvoices_DAT" extends "Posted Sales Invoices"
{
    layout
    {
        addafter("Payment Terms Code")
        {
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
        }
        addafter("Coupled to Dataverse")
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
        addafter(Print)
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
                        REPORT.RUN(Report::"Standard Sales - Invoice", true, false, SalesInvHeader);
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
        addafter(ActivityLog)
        {
            action(PackageInvoice)
            {
                ApplicationArea = All;
                Caption = 'Package Invoice';
                Image = PrintDocument;
                ToolTip = 'Executes the Package Invoice action.';

                trigger OnAction()
                begin
                    SalesInvHeader.Reset();
                    SalesInvHeader.SETRANGE("No.", Rec."No.");
                    IF SalesInvHeader.FindSet() THEN
                        REPORT.RUN(Report::"Sales - Package Invoice", true, false, SalesInvHeader);
                end;
            }
            //DD- Go-Live-Modification
            // action(UpdateAgent_Ref)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Update Agent Ref.';
            //     Image = UpdateDescription;
            //     ToolTip = 'Executes the Update Agent Ref. action.';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.UpdateAgentRef();
            //     end;
            // }
            //DD- Go-Live-Modification
        }
        addafter(AttachAsPDF_Promoted)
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
            //DD- Go-Live-Modification
            // actionref(UpdateAgent_Ref_Promoted; UpdateAgent_Ref)
            // {
            // }
            //DD- Go-Live-Modification
        }
        addafter(Print_Promoted)
        {
            actionref(PrintBulkInvoices_Promoted; PrintBulkInvoices)
            {
            }
        }
    }
    var
        SalesInvHeader: Record "Sales Invoice Header";
}