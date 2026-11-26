// codeunit 69006 "ZATCA Sales E-CR Memo"
// {
//     Permissions = tabledata "Sales Cr.Memo Header" = rimd;

//     trigger OnRun()
//     begin
//         ProcessPostedSalesCreditMemo();
//     end;

//     var
//         Customer: Record Customer;
//         ZatcaEInvoiceIntLogs: Record "Zatca E-Invoice Int. Logs";
//         eInvoiceManagement: Codeunit "Zatca Sales E-Invoice Mgt.";

//     local procedure ProcessPostedSalesCreditMemo()
//     var
//         SalesCrMemoHeader: Record "Sales Cr.Memo Header";
//     begin
//         SalesCrMemoHeader.Reset();
//         if SalesCrMemoHeader.FindSet() then
//             repeat
//                 ZatcaEInvoiceIntLogs.Reset();
//                 ZatcaEInvoiceIntLogs.SetRange("Document Type", ZatcaEInvoiceIntLogs."Document Type"::"Credit Memo");
//                 ZatcaEInvoiceIntLogs.SetRange("Document No.", SalesCrMemoHeader."No.");
//                 ZatcaEInvoiceIntLogs.SetRange(Status, ZatcaEInvoiceIntLogs.Status::Success);
//                 if not ZatcaEInvoiceIntLogs.FindFirst() then begin

//                     Clear(Customer);
//                     Customer.Get(SalesCrMemoHeader."Sell-to Customer No.");
//                     if Customer.Type = Customer.Type::B2B then begin
//                         eInvoiceManagement.SetCrMemoHeader(SalesCrMemoHeader);
//                         eInvoiceManagement.SetCustomerType(true);
//                         eInvoiceManagement.SetIsJobQueue(true);
//                         if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
//                             StoreCrMemoError(SalesCrMemoHeader);
//                     end else
//                         if Customer.Type = Customer.Type::B2C then begin
//                             eInvoiceManagement.SetCrMemoHeader(SalesCrMemoHeader);
//                             eInvoiceManagement.SetCustomerType(false);
//                             eInvoiceManagement.SetIsJobQueue(true);
//                             if not eInvoiceManagement.ProcessZatcaSalesEInvoiceMgt() then
//                                 StoreCrMemoError(SalesCrMemoHeader);
//                         end;
//                 end;
//             until SalesCrMemoHeader.Next() = 0;
//     end;

//     local procedure StoreCrMemoError(Rec: Record "Sales Cr.Memo Header")
//     var
//         SalesCrMemoHeader: Record "Sales Cr.Memo Header";
//     begin
//         Clear(SalesCrMemoHeader);
//         SalesCrMemoHeader.Get(Rec."No.");
//         SalesCrMemoHeader."Error Message" := CopyStr(GetLastErrorText, 1, 2048);
//         SalesCrMemoHeader.Modify();
//     end;
// }