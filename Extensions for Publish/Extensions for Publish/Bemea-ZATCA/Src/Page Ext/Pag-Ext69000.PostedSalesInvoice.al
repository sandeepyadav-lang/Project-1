pageextension 69000 PostedSalesInvoice extends "Posted Sales Invoice"
{
    layout
    {
        addafter("Order No.")
        {
            field("Customer PO No."; Rec."Customer PO No.")
            {
                ApplicationArea = all;
                Visible = Visible;
                Editable = true;
                ToolTip = 'Specifies the value of the Customer PO No. field.';
            }
        }
        addlast(General)
        {
            field("Error Message"; Rec."Error Message")
            {
                Caption = 'Error Message';
                ApplicationArea = all;
                Visible = Visible;
            }
        }
        addafter(IncomingDocAttachFactBox)
        {
            part("QR Code"; "Sales Inv. ZATCA QR Code")
            {
                Caption = 'ZATCA QR Code';
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
                Visible = Visible;
            }
        }
    }

    actions
    {
        addafter(Print)
        {
            action("Generate ZATCA E-Invoice B2B")
            {
                ApplicationArea = Basic, Suite;
                Image = ExportFile;
                Promoted = true;
                Visible = Visible;
                PromotedCategory = Category4;
                ToolTip = 'Specifies the function through which Json file will be generated.';

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                    Customer: Record Customer;
                    ZatcaEInvoiceIntLogs: Record "Zatca E-Invoice Int. Logs";
                    eInvoiceManagement: Codeunit "Zatca Sales E-Invoice Mgt.";
                begin
                    ZatcaEInvoiceIntLogs.Reset();
                    ZatcaEInvoiceIntLogs.SetRange("Document Type", ZatcaEInvoiceIntLogs."Document Type"::Invoice);
                    ZatcaEInvoiceIntLogs.SetRange("Document No.", Rec."No.");
                    ZatcaEInvoiceIntLogs.SetRange(Status, ZatcaEInvoiceIntLogs.Status::Success);
                    if ZatcaEInvoiceIntLogs.FindFirst() then
                        exit;

                    Clear(Customer);
                    Customer.Get(Rec."Sell-to Customer No.");
                    if Customer.Type <> Customer.Type::B2B then
                        exit;

                    SalesInvHeader.Reset();
                    SalesInvHeader.SetRange("No.", Rec."No.");
                    if SalesInvHeader.FindFirst() then begin
                        Clear(eInvoiceManagement);
                        SalesInvHeader.Mark(true);
                        eInvoiceManagement.SetSalesInvHeader(SalesInvHeader);
                        eInvoiceManagement.SetCustomerType(true);
                        eInvoiceManagement.Run();
                    end;
                end;
            }
            action("Generate ZATCA E-Invoice B2C")
            {
                ApplicationArea = Basic, Suite;
                Visible = Visible;
                Image = ExportFile;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Specifies the function through which Json file will be generated.';

                trigger OnAction()
                var
                    SalesInvHeader: Record "Sales Invoice Header";
                    Customer: Record Customer;
                    ZatcaEInvoiceIntLogs: Record "Zatca E-Invoice Int. Logs";
                    eInvoiceManagement: Codeunit "Zatca Sales E-Invoice Mgt.";
                begin
                    ZatcaEInvoiceIntLogs.Reset();
                    ZatcaEInvoiceIntLogs.SetRange("Document Type", ZatcaEInvoiceIntLogs."Document Type"::Invoice);
                    ZatcaEInvoiceIntLogs.SetRange("Document No.", Rec."No.");
                    ZatcaEInvoiceIntLogs.SetRange(Status, ZatcaEInvoiceIntLogs.Status::Success);
                    if ZatcaEInvoiceIntLogs.FindFirst() then
                        exit;

                    Clear(Customer);
                    Customer.Get(Rec."Sell-to Customer No.");
                    if Customer.Type <> Customer.Type::B2C then
                        exit;

                    SalesInvHeader.Reset();
                    SalesInvHeader.SetRange("No.", Rec."No.");
                    if SalesInvHeader.FindFirst() then begin
                        Clear(eInvoiceManagement);
                        SalesInvHeader.Mark(true);
                        eInvoiceManagement.SetSalesInvHeader(SalesInvHeader);
                        eInvoiceManagement.SetCustomerType(false);
                        eInvoiceManagement.Run();
                    end;
                end;
            }
            action("View ZATCA E-Invoice Logs")
            {
                ApplicationArea = Basic, Suite;
                Visible = Visible;
                Image = History;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Specifies the function through which Json file will be generated.';
                RunObject = page "ZATCA E-Invoice Int. Logs";
            }
            action("Update ZATCA")
            {
                ApplicationArea = All;
                Image = UpdateDescription;
                Promoted = true;
                Visible = Visible;
                PromotedCategory = Category4;
                ToolTip = 'Executes the Update ZATCA action.';

                trigger OnAction()
                var
                    ZATCAEInvoice: Codeunit "ZATCA E-Invoice";
                begin
                    ZATCAEInvoice.UpdateSalesInvoices(Rec);
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
    begin
        Visiblity();
    end;

    trigger OnAfterGetRecord()
    var
    begin
        Visiblity();
    end;

    procedure Visiblity()
    var
        CompanyInformation: record "Company Information";
    begin
        CompanyInformation.Get();
        if companyinformation.ZATCA = true then
            Visible := true
        else
            visible := false;
    end;

    var
        Visible: boolean;
}
