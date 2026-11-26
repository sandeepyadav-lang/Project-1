codeunit 69005 "ZATCA E-Invoice"
{
    Permissions = tabledata "Sales Invoice Header" = rimd,
                  tabledata "Sales Cr.Memo Header" = rimd,
                  tabledata "Sales Cr.Memo Line" = rimd,
                  tabledata "Sales Invoice Line" = rimd;

    trigger OnRun()
    begin
        ProcessPostedSalesInvoice();
        ProcessPostedSalesCreditMemo();
    end;

    var
        Customer: Record Customer;
        ZatcaEInvoiceIntLogs: Record "Zatca E-Invoice Int. Logs";
        eInvoiceManagement: Codeunit "Zatca Sales E-Invoice Mgt.";

    // Process posted Sales Invoices - START
    local procedure ProcessPostedSalesInvoice()
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.Reset();
        if SalesInvoiceHeader.FindSet() then
            repeat
                ZatcaEInvoiceIntLogs.Reset();
                ZatcaEInvoiceIntLogs.SetRange("Document Type", ZatcaEInvoiceIntLogs."Document Type"::Invoice);
                ZatcaEInvoiceIntLogs.SetRange("Document No.", SalesInvoiceHeader."No.");
                ZatcaEInvoiceIntLogs.SetRange(Status, ZatcaEInvoiceIntLogs.Status::Success);
                if not ZatcaEInvoiceIntLogs.FindFirst() then begin

                    Clear(Customer);
                    Customer.Get(SalesInvoiceHeader."Sell-to Customer No.");
                    if Customer.Type = Customer.Type::B2B then begin
                        UpdateSalesInvoices(SalesInvoiceHeader);
                        eInvoiceManagement.SetSalesInvHeader(SalesInvoiceHeader);
                        eInvoiceManagement.SetCustomerType(true);
                        eInvoiceManagement.SetIsJobQueue(true);
                        if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
                            StoreInvoiceError(SalesInvoiceHeader);
                    end else
                        if Customer.Type = Customer.Type::B2C then begin
                            UpdateSalesInvoices(SalesInvoiceHeader);
                            eInvoiceManagement.SetSalesInvHeader(SalesInvoiceHeader);
                            eInvoiceManagement.SetCustomerType(false);
                            eInvoiceManagement.SetIsJobQueue(true);
                            if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
                                StoreInvoiceError(SalesInvoiceHeader);
                        end;
                end;
            until SalesInvoiceHeader.Next() = 0;
    end;

    local procedure StoreInvoiceError(Rec: Record "Sales Invoice Header")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        Clear(SalesInvoiceHeader);
        SalesInvoiceHeader.Get(Rec."No.");
        SalesInvoiceHeader."Error Message" := CopyStr(GetLastErrorText, 1, 2048);
        SalesInvoiceHeader.Modify();
    end;
    // Process posted Sales Invoices - END


    // Process posted Sales Credit Memo - START
    local procedure ProcessPostedSalesCreditMemo()
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        SalesCrMemoHeader.Reset();
        if SalesCrMemoHeader.FindSet() then
            repeat
                ZatcaEInvoiceIntLogs.Reset();
                ZatcaEInvoiceIntLogs.SetRange("Document Type", ZatcaEInvoiceIntLogs."Document Type"::"Credit Memo");
                ZatcaEInvoiceIntLogs.SetRange("Document No.", SalesCrMemoHeader."No.");
                ZatcaEInvoiceIntLogs.SetRange(Status, ZatcaEInvoiceIntLogs.Status::Success);
                if not ZatcaEInvoiceIntLogs.FindFirst() then begin

                    Clear(Customer);
                    Customer.Get(SalesCrMemoHeader."Sell-to Customer No.");
                    if Customer.Type = Customer.Type::B2B then begin
                        UpdateSalesCreditMemo(SalesCrMemoHeader);
                        eInvoiceManagement.SetCrMemoHeader(SalesCrMemoHeader);
                        eInvoiceManagement.SetCustomerType(true);
                        eInvoiceManagement.SetIsJobQueue(true);
                        if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
                            StoreCrMemoError(SalesCrMemoHeader);
                    end else
                        if Customer.Type = Customer.Type::B2C then begin
                            UpdateSalesCreditMemo(SalesCrMemoHeader);
                            eInvoiceManagement.SetCrMemoHeader(SalesCrMemoHeader);
                            eInvoiceManagement.SetCustomerType(false);
                            eInvoiceManagement.SetIsJobQueue(true);
                            if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
                                StoreCrMemoError(SalesCrMemoHeader);
                        end;
                end;
            until SalesCrMemoHeader.Next() = 0;
    end;

    local procedure StoreCrMemoError(Rec: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        Clear(SalesCrMemoHeader);
        SalesCrMemoHeader.Get(Rec."No.");
        SalesCrMemoHeader."Error Message" := CopyStr(GetLastErrorText, 1, 2048);
        SalesCrMemoHeader.Modify();
    end;
    // Process posted Sales Credit Memo - END

    procedure UpdateSalesInvoices(var SalesInvoiceHeader: Record "Sales Invoice Header")
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        ZATCAZEROTAXRATERE: Record "ZATCA ZERO TAX RATE RE";
        VATProdPostingGroup: Text[21];
    begin
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", SalesInvoiceHeader."No.");
        if SalesInvoiceLine.FindSet() then
            repeat
                VATProdPostingGroup := '';
                VATProdPostingGroup := '@' + SalesInvoiceLine."VAT Prod. Posting Group";
                ZATCAZEROTAXRATERE.Reset();
                ZATCAZEROTAXRATERE.SetFilter("Tax Category", '%1', VATProdPostingGroup);
                ZATCAZEROTAXRATERE.SetRange("Default Tax Category", true);
                if ZATCAZEROTAXRATERE.FindFirst() then begin
                    SalesInvoiceLine."ZATCA Tax Exempt. Reason Code" := ZATCAZEROTAXRATERE."Tax Exemption ReasonCode";
                    SalesInvoiceLine."ZATCA Tax Exemption Reason" := ZATCAZEROTAXRATERE.Description;
                    SalesInvoiceLine."ZATCA Tax Category" := ZATCAZEROTAXRATERE."Tax Category";
                    SalesInvoiceLine.Modify();
                end;
            until SalesInvoiceLine.Next() = 0;
    end;


    procedure UpdateSalesCreditMemo(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ZATCAZEROTAXRATERE: Record "ZATCA ZERO TAX RATE RE";
        VATProdPostingGroup: Text[21];
    begin
        VATProdPostingGroup := '';
        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", SalesCrMemoHeader."No.");
        if SalesCrMemoLine.FindSet() then
            repeat
                VATProdPostingGroup := '@' + SalesCrMemoLine."VAT Prod. Posting Group";
                ZATCAZEROTAXRATERE.Reset();
                ZATCAZEROTAXRATERE.SetFilter("Tax Category", '%1', VATProdPostingGroup);
                ZATCAZEROTAXRATERE.SetRange("Default Tax Category", true);
                if ZATCAZEROTAXRATERE.FindFirst() then begin
                    SalesCrMemoLine."ZATCA Tax Exempt. Reason Code" := ZATCAZEROTAXRATERE."Tax Exemption ReasonCode";
                    SalesCrMemoLine."ZATCA Tax Exemption Reason" := ZATCAZEROTAXRATERE.Description;
                    SalesCrMemoLine."ZATCA Tax Category" := ZATCAZEROTAXRATERE."Tax Category";
                    SalesCrMemoLine.Modify();
                end;
            until SalesCrMemoLine.Next() = 0;
    end;
}