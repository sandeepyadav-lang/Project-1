// codeunit 50002 "Zatca Purch. E-Invoice Mgt."
// {
//     Permissions = tabledata "Purch. Inv. Header" = rm,
//                   tabledata "Purch. Cr. Memo Hdr." = rm;

//     trigger OnRun()
//     begin
//         Initialize();

//         if IsInvoice then
//             RunSalesInvoice()
//         else
//             RunSalesCrMemo();

//         if DocumentNo <> '' then
//             SendToZatca(DocumentNo, true)
//         else
//             Error(DocumentNoBlankErr);
//     end;

//     local procedure Initialize()
//     begin
//         Clear(JObject);
//         Clear(JsonArrayData);
//         EInvoiceSetup.Get();
//         TotalAmount_g := 0;
//         TotalDiscountAmount_g := 0;
//         TotalNetAmount_g := 0;
//         TotalTaxAmount_g := 0;
//         TotalInvoiceAmount_g := 0;
//     end;

//     procedure SetPurchInvHeader(PurchInvoiceHeaderBuff: Record "Purch. Inv. Header")
//     begin
//         PurchInvoiceHeader := PurchInvoiceHeaderBuff;
//         IsInvoice := true;
//     end;

//     procedure SetCrMemoHeader(SalesCrMemoHeaderBuff: Record "Sales Cr.Memo Header")
//     begin
//         SalesCrMemoHeader := SalesCrMemoHeaderBuff;
//         IsInvoice := false;
//     end;

//     local procedure RunSalesInvoice()
//     begin
//         if not IsInvoice then
//             exit;
//         if SalesInvoiceHeader."ZATCA E-Invoice QR Code".HasValue then
//             Error('ZATCA E-Invoice QR Code already generated');
//         EInvoiceLog.Init();
//         EInvoiceLog.Type := EInvoiceLog.Type::Purchase;
//         EInvoiceLog."Document Type" := EInvoiceLog."Document Type"::Invoice;
//         EInvoiceLog."Document No." := SalesInvoiceHeader."No.";
//         EInvoiceLog."Posting Date" := SalesInvoiceHeader."Posting Date";
//         EInvoiceLog.Insert();

//         DocumentNo := SalesInvoiceHeader."No.";
//         CurrencyFactor_g := SalesCrMemoHeader."Currency Factor";
//         ReadTransactionDetails();
//         ReadDocumentItemList();
//         ReadDocumentDiscount();
//         ReadDocumentTotalDetails();
//     end;

//     local procedure RunSalesCrMemo()
//     begin
//         if IsInvoice then
//             exit;

//         if SalesCrMemoHeader."ZATCA E-Invoice QR Code".HasValue then
//             Error('ZATCA E-Invoice QR Code already generated');

//         EInvoiceLog.Init();
//         EInvoiceLog.Type := EInvoiceLog.Type::Purchase;
//         EInvoiceLog."Document Type" := EInvoiceLog."Document Type"::"Credit Memo";
//         EInvoiceLog."Document No." := SalesCrMemoHeader."No.";
//         EInvoiceLog."Posting Date" := SalesCrMemoHeader."Posting Date";
//         EInvoiceLog.Insert();
//         returnInvoiceNo := SalesCrMemoHeader."Applies-to Doc. No.";
//         DocumentNo := SalesCrMemoHeader."No.";
//         CurrencyFactor_g := SalesCrMemoHeader."Currency Factor";
//         ReadTransactionDetails();
//         ReadDocumentItemList();
//         ReadDocumentDiscount();
//         ReadDocumentTotalDetails();
//     end;


//     local procedure ReadTransactionDetails()
//     var
//         InvDocType: Text;
//     begin
//         if IsInvoice then
//             WriteTransactionDetails('Invoice', SalesInvoiceHeader."No.", SalesInvoiceHeader."Posting Date", SalesInvoiceHeader."Currency Code", SalesInvoiceHeader."Bill-to Customer No.", SalesInvoiceHeader."Bill-to Name", SalesInvoiceHeader."Bill-to Address", SalesInvoiceHeader."Bill-to Address 2", SalesInvoiceHeader."Bill-to City",
//              SalesInvoiceHeader."Bill-to County", SalesInvoiceHeader."Bill-to Post Code", SalesInvoiceHeader."Bill-to Country/Region Code")
//         else
//             WriteTransactionDetails('Credit-Note', SalesCrMemoHeader."No.", SalesCrMemoHeader."Posting Date", SalesCrMemoHeader."Currency Code", SalesCrMemoHeader."Bill-to Customer No.", SalesCrMemoHeader."Bill-to Name", SalesCrMemoHeader."Bill-to Address", SalesCrMemoHeader."Bill-to Address 2", SalesCrMemoHeader."Bill-to City",
//              SalesCrMemoHeader."Bill-to County", SalesCrMemoHeader."Bill-to Post Code", SalesCrMemoHeader."Bill-to Country/Region Code");
//     end;

//     local procedure WriteTransactionDetails(Kind: Text; var DocumentNo: code[20]; var postingDate: Date; var currency: Code[10]; var clientNo: code[20]; var name: Text; var buildingNo: Text; var street: Text; var city: Text; var district: Text; var postalCode: code[20]; var countryCode: code[20])
//     var
//         JsonObject: JsonObject;
//         JsonArray: JsonArray;
//         GLSetup: Record "General Ledger Setup";
//     begin
//         GLSetup.Get();
//         JObject.Add('kind', Kind);
//         JObject.Add('invoiceNo', DocumentNo);
//         JObject.Add('issueDate', FORMAT(CREATEDATETIME(postingDate, Time), 0, 9));
//         if currency <> '' then
//             JObject.Add('currency', currency)
//         else
//             JObject.Add('currency', GLSetup."LCY Code");
//         JObject.Add('clientData', clientData(clientNo, name, buildingNo, street, city, district, postalCode, countryCode));

//     end;

//     local procedure clientData(clientNo: code[20]; name: Text; buildingNo: Text; street: Text; city: Text; district: Text; postalCode: Text; countryCode: Text): JsonObject
//     var
//         JsonObject: JsonObject;
//         JsonArray: JsonArray;
//     begin
//         JsonObject.Add('clientNo', clientNo);
//         JsonObject.Add('name', name);
//         JsonObject.Add('buildingNo', buildingNo);
//         JsonObject.Add('street', street);
//         JsonObject.Add('city', city);
//         JsonObject.Add('district', district);
//         JsonObject.Add('postalCode', postalCode);
//         JsonObject.Add('countryCode', countryCode);
//         exit(JsonObject);
//     end;

//     local procedure ReadDocumentItemList()
//     var
//         SalesInvoiceLine: Record "Sales Invoice Line";
//         SalesCrMemoLine: Record "Sales Cr.Memo Line";
//         AssessableAmount: Decimal;
//     begin
//         Clear(JsonArrayData);
//         if IsInvoice then begin
//             SalesInvoiceLine.SetRange("Document No.", DocumentNo);
//             SalesInvoiceLine.SetFilter(Type, '<>%1', SalesInvoiceLine.Type::" ");
//             SalesInvoiceLine.SetFilter(Quantity, '<>0');
//             if SalesInvoiceLine.FindSet() then begin
//                 if SalesInvoiceLine.Count > 100 then
//                     Error(SalesLinesMaxCountLimitErr, SalesInvoiceLine.Count);
//                 repeat
//                     AssessableAmount := SalesInvoiceLine.Amount;
//                     WriteItem(
//                      SalesInvoiceLine."No.",
//                      SalesInvoiceLine.Quantity,
//                      SalesInvoiceLine."Unit of Measure Code",
//                      SalesInvoiceLine."Unit Price",
//                      SalesInvoiceLine."VAT %",
//                      SalesInvoiceLine."Line Discount %",
//                      SalesInvoiceLine."Line Discount Amount",
//                      SalesInvoiceLine.Quantity * SalesInvoiceLine."Unit Price",
//                      SalesInvoiceLine."Line Amount" + SalesInvoiceLine."Line Discount Amount",
//                      SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount,
//                      SalesInvoiceLine."Amount Including VAT");

//                     TotalAmount_g += SalesInvoiceLine.Quantity * SalesInvoiceLine."Unit Price";
//                     TotalDiscountAmount_g += SalesInvoiceLine."Line Discount Amount";
//                     TotalDocumentDiscount_g += SalesInvoiceLine."Inv. Discount Amount";
//                     TotalNetAmount_g += SalesInvoiceLine."Line Amount";
//                     TotalTaxAmount_g += SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
//                     TotalInvoiceAmount_g += SalesInvoiceLine."Amount Including VAT";

//                 until SalesInvoiceLine.Next() = 0;
//             end;
//             JObject.Add('items', JsonArrayData);
//         end else begin
//             SalesCrMemoLine.SetRange("Document No.", DocumentNo);
//             SalesCrMemoLine.SetFilter(Type, '<>%1', SalesCrMemoLine.Type::" ");
//             SalesCrMemoLine.SetFilter(Quantity, '<>0');
//             if SalesCrMemoLine.FindSet() then begin
//                 if SalesCrMemoLine.Count > 100 then
//                     Error(SalesLinesMaxCountLimitErr, SalesCrMemoLine.Count);
//                 repeat
//                     WriteItem(
//                      SalesCrMemoLine."No.",
//                      SalesCrMemoLine.Quantity,
//                      SalesCrMemoLine."Unit of Measure Code",
//                      SalesCrMemoLine."Unit Price",
//                      SalesCrMemoLine."VAT %",
//                      SalesCrMemoLine."Line Discount %",
//                      SalesCrMemoLine."Line Discount Amount",
//                       SalesCrMemoLine.Quantity * SalesCrMemoLine."Unit Price",
//                      SalesCrMemoLine."Line Amount" + SalesCrMemoLine."Line Discount Amount",
//                      SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount,
//                      SalesCrMemoLine."Amount Including VAT");

//                     TotalAmount_g += SalesCrMemoLine.Quantity * SalesCrMemoLine."Unit Price";
//                     TotalDiscountAmount_g += SalesCrMemoLine."Line Discount Amount";
//                     TotalDocumentDiscount_g += SalesCrMemoLine."Inv. Discount Amount";
//                     TotalNetAmount_g += SalesCrMemoLine."Line Amount";
//                     TotalTaxAmount_g += SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount;
//                     TotalInvoiceAmount_g += SalesCrMemoLine."Amount Including VAT";

//                 until SalesCrMemoLine.Next() = 0;
//             end;
//             JObject.Add('items', JsonArrayData);
//         end;
//     end;

//     local procedure WriteItem(
//         product: code[20];
//         Quantity: Decimal;
//         Unit: Text[10];
//         UnitPrice: Decimal;
//         tax: Decimal;
//         Discountper: Decimal;
//         DiscountAmount: Decimal;
//         Amount: Decimal;
//         NetAmount: Decimal;
//         TaxAmount: Decimal;
//         grossAmount: Decimal
//        )
//     var
//         JItem: JsonObject;
//     begin
//         JItem.Add('product', product);
//         JItem.Add('quantity', Quantity);
//         JItem.Add('unit', Unit);
//         JItem.Add('unitPrice', UnitPrice);
//         JItem.Add('tax', tax);
//         JItem.Add('taxFormat', '%');
//         JItem.Add('taxCategory', 'Standard');
//         JItem.Add('taxExemptionReasonCode', '');
//         JItem.Add('taxExemptionReason', '');
//         if Discountper <> 0 then begin
//             JItem.Add('discount', Discountper);
//             JItem.Add('discountFormat', '%');
//             JItem.Add('discountAmount', DiscountAmount);
//         end;
//         JItem.Add('amount', Amount);
//         JItem.Add('netAmount', NetAmount);
//         JItem.Add('taxAmount', TaxAmount);
//         JItem.Add('grossAmount', grossAmount);
//         JsonArrayData.Add(JItem);
//     end;

//     local procedure ReadDocumentDiscount()
//     begin
//         if TotalDocumentDiscount_g = 0 then
//             exit;
//         Clear(JsonArrayData);
//         WriteDocumentDiscount(0, 0, 0);
//         JObject.Add('documentDiscounts', JsonArrayData);
//     end;

//     local procedure WriteDocumentDiscount(netAmount: Decimal; taxAmount: Decimal; grossAmount: Decimal)
//     var
//         JDocumentDiscount: JsonObject;
//     begin
//         JDocumentDiscount.Add('taxCategory', 'Standard');
//         JDocumentDiscount.Add('taxExemptionReasonCode', '');
//         JDocumentDiscount.Add('taxExemptionReason', '');
//         JDocumentDiscount.Add('netAmount', TotalNetAmount_g);
//         JDocumentDiscount.Add('taxAmount', TotalTaxAmount_g);
//         JDocumentDiscount.Add('grossAmount', TotalInvoiceAmount_g);
//         JsonArrayData.Add(JDocumentDiscount);
//     end;


//     local procedure ReadDocumentTotalDetails()
//     var
//         AssessableAmount: Decimal;
//         CGSTAmount: Decimal;
//         SGSTAmount: Decimal;
//         IGSTAmount: Decimal;
//         CessAmount: Decimal;
//         StateCessAmount: Decimal;
//         CESSNonAvailmentAmount: Decimal;
//         DiscountAmount: Decimal;
//         OtherCharges: Decimal;
//         TotalInvoiceValue: Decimal;
//     begin
//         WriteDocumentTotalDetails(TotalAmount_g, TotalDiscountAmount_g, TotalDocumentDiscount_g, TotalNetAmount_g, TotalTaxAmount_g, TotalInvoiceAmount_g, CurrencyFactor_g);
//     end;

//     local procedure WriteDocumentTotalDetails(
//         TotalAmount: Decimal;
//         TotalDiscountAmount: Decimal;
//         TotalDocumentDiscount: Decimal;
//         TotalNetAmount: Decimal;
//         TotalTaxAmount: Decimal;
//         TotalInvoiceAmount: Decimal;
//         CurrencyFactor: Decimal)
//     var
//         JDocTotalDetails: JsonObject;
//         RoundOffAmt: Integer;
//     begin
//         JObject.Add('amount', TotalAmount);
//         if TotalDiscountAmount <> 0 then
//             JObject.Add('discountAmount', TotalDiscountAmount);
//         if TotalDocumentDiscount <> 0 then
//             JObject.Add('documentDiscountAmount', TotalDocumentDiscount);
//         JObject.Add('netAmount', TotalNetAmount);
//         JObject.Add('taxAmount', TotalTaxAmount);
//         JObject.Add('grossAmount', TotalInvoiceAmount);
//         if CurrencyFactor <> 0 then
//             JObject.Add('exchangeRate', CurrencyFactor);

//         if not IsInvoice then begin
//             JObject.Add('returnInvoiceNo', returnInvoiceNo);
//             JObject.Add('instructionNote', 'Cancellation');
//             JObject.Add('returnInvoiceDate', Format(CurrentDateTime, 0, 9));
//         end;
//     end;


//     local procedure SendToZatca(FileName: Text[20]; EINVGenerate: Boolean)
//     var
//         ResponseJson: Text;
//         URL: text;
//         HttpHeaders: HttpHeaders;
//         HttpClient: HttpClient;
//         Httpcontent: HttpContent;
//         HttpResponseMessage: HttpResponseMessage;
//         ResponseText: Text;
//         JSONManagement: Codeunit "JSON Management";
//         RequestMessage: Text;
//     begin
//         JObject.WriteTo(RequestMessage);
//         EInvoiceLog.SetRequest(RequestMessage);
//         EInvoiceLog."Request DateTime" := CurrentDateTime;
//         EInvoiceLog.Modify();
//         Commit();
//         HttpClient.SetBaseAddress(EInvoiceSetup.URL);
//         Httpcontent.WriteFrom(RequestMessage);
//         Httpcontent.GetHeaders(HttpHeaders);
//         HttpHeaders.Clear();
//         HttpHeaders.Remove('Content-Type');
//         HttpHeaders.Add('Content-Type', 'application/json');
//         HttpClient.DefaultRequestHeaders.TryAddWithoutValidation('Content-Type', 'application/json');
//         if HttpClient.Post(URL, Httpcontent, HttpResponseMessage) THEN begin
//             HttpResponseMessage.Content.ReadAs(ResponseText);
//             JSONManagement.InitializeFromString(ResponseText);
//             if HttpResponseMessage.IsSuccessStatusCode then begin
//                 EInvoiceLog.Status := EInvoiceLog.Status::Success;
//                 EInvoiceLog.SetResponse(ResponseText);
//                 EInvoiceLog."Response DateTime" := CurrentDateTime;
//                 EInvoiceLog."Request/Response Code" := JSONManagement.GetValue('status');
//                 EInvoiceLog.Modify();
//                 Commit();
//                 ReadResponse(ResponseText);
//             end else begin
//                 EInvoiceLog.Status := EInvoiceLog.Status::Failed;
//                 EInvoiceLog.SetResponse(ResponseText);
//                 EInvoiceLog."Response DateTime" := CurrentDateTime;
//                 EInvoiceLog."Request/Response Code" := JSONManagement.GetValue('status');
//                 EInvoiceLog."Error Details" := JSONManagement.GetValue('errors');
//                 EInvoiceLog.Modify();
//             end;
//         end else begin
//             EInvoiceLog.Status := EInvoiceLog.Status::Failed;
//             EInvoiceLog.SetResponse('No Communication with ZATCA Portal.');
//             EInvoiceLog."Request/Response Code" := 'Internal Server Error';
//             EInvoiceLog."Error Details" := 'No Communication with ZATCA Portal.';
//             EInvoiceLog."Response DateTime" := CurrentDateTime;
//             EInvoiceLog.Modify();
//         end;

//         IF EInvoiceLog.Status = EInvoiceLog.Status::Failed THEN
//             MESSAGE(EInvFailTxt, FORMAT(EInvoiceLog."Document Type"), EInvoiceLog."Request/Response Code")
//         ELSE
//             MESSAGE(EInvSuccessTxt, FORMAT(EInvoiceLog."Document Type"), EInvoiceLog."Request/Response Code");
//     end;

//     local procedure GetJsonToken(JsonObject: JsonObject; TokenKey: text) JsonToken: JsonToken;
//     begin
//         if not JsonObject.Get(TokenKey, JsonToken) then
//             Error('Could not find a token with key %1', TokenKey);
//     end;

//     procedure ReadResponse(ResponseText: text)
//     var
//         TempBlob: Codeunit "Temp Blob";
//         recRef: RecordRef;
//         InStream: InStream;
//         OutStream: OutStream;
//         JSONManagement: Codeunit "JSON Management";
//         QRGenerator: Codeunit "ZATCA QR Generator";
//         FieldRef: FieldRef;
//         JsonString: Text;
//         JsonToken: JsonToken;
//         JsonObject: JsonObject;
//     begin
//         //Standard Code Read Response ++
//         JsonToken.ReadFrom(ResponseText);
//         JsonObject := JsonToken.AsObject;
//         JsonToken := GetJsonToken(JsonObject, 'result');
//         JsonObject := JsonToken.AsObject;
//         JsonObject.WriteTo(ResponseText);
//         Clear(JSONManagement);
//         JSONManagement.InitializeFromString(ResponseText);
//         Clear(RecRef);
//         if IsInvoice then begin
//             RecRef.GetTable(SalesInvoiceHeader);
//             QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
//             //FieldRef := RecRef.Field(SalesInvoiceHeader.FieldNo("ZATCA E-Invoice QR Code"));
//             TempBlob.ToRecordRef(RecRef, SalesInvoiceHeader.FieldNo("ZATCA E-Invoice QR Code"));
//             FieldRef := RecRef.Field(SalesInvoiceHeader.FieldNo("ZATCA E-Invoice ID"));
//             if JSONManagement.GetValue('invoiceId') <> '' then
//                 FieldRef.Value := JSONManagement.GetValue('invoiceId');
//             RecRef.Modify();
//         end else begin
//             RecRef.GetTable(SalesCrMemoHeader);
//             QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
//             // FieldRef := RecRef.Field(SalesCrMemoHeader.FieldNo("ZATCA E-Invoice QR Code"));
//             TempBlob.ToRecordRef(RecRef, SalesCrMemoHeader.FieldNo("ZATCA E-Invoice QR Code"));
//             FieldRef := RecRef.Field(SalesCrMemoHeader.FieldNo("ZATCA E-Invoice ID"));
//             if JSONManagement.GetValue('invoiceId') <> '' then
//                 FieldRef.Value := JSONManagement.GetValue('invoiceId');
//             RecRef.Modify();
//         end;


//         Clear(recRef);
//         recRef.Get(EInvoiceLog.RecordId);
//         QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
//         TempBlob.ToRecordRef(recRef, eInvoiceLog.FieldNo("QR Picture"));
//         RecRef.Modify();
//     end;

//     var
//         CurrencyFactor_g: Decimal;
//         returnInvoiceNo: text;
//         TotalAmount_g: Decimal;
//         TotalDiscountAmount_g: Decimal;
//         TotalDocumentDiscount_g: Decimal;
//         TotalNetAmount_g: Decimal;
//         TotalTaxAmount_g: Decimal;
//         TotalInvoiceAmount_g: Decimal;
//         SalesInvoiceHeader: Record "Sales Invoice Header";
//         SalesCrMemoHeader: Record "Sales Cr.Memo Header";
//         EInvoiceLog: Record "Zatca E-Invoice Int. Logs";
//         EInvoiceSetup: Record "Zatca E-Invoice Int. Setup";
//         JObject: JsonObject;
//         JsonArrayData: JsonArray;
//         DocumentNo: Text[20];
//         IsInvoice: Boolean;
//         eInvoiceNotApplicableCustErr: Label 'ZATCA E-Invoicing is not applicable for Unregistered Customer.';
//         eInvoiceNonGSTTransactionErr: Label 'ZATCA E-Invoicing is not applicable for Non-GST Transactions.';
//         DocumentNoBlankErr: Label 'ZATCA E-Invoicing is not supported if document number is blank in the current document.';
//         SalesLinesMaxCountLimitErr: Label 'ZATCA E-Invoice allowes only 100 lines per Invoice. Current transaction is having %1 lines.', Comment = '%1 = Sales Lines count';
//         IRNTxt: Label 'Irn', Locked = true;
//         AcknowledgementNoTxt: Label 'AckNo', Locked = true;
//         AcknowledgementDateTxt: Label 'AckDt', Locked = true;
//         EwbNoTxt: Label 'EwbNo', Locked = true;
//         EwbDtTxt: Label 'EwbDt', Locked = true;
//         EwbValidTillTxt: Label 'EwbValidTill', Locked = true;
//         IRNHashErr: Label 'No matched IRN Hash %1 found to update.', Comment = '%1 = IRN Hash';
//         SignedQRCodeTxt: Label 'SignedQRCode', Locked = true;
//         GenerateQRCodeErr: Label 'Dynamic QR Code generation is allowed for Unregistered customers only.';
//         B2CUPIPaymentErr: Label 'UPI ID must have a value in bank account %1. It cannot be empty', comment = '%1 BankAccount';
//         EInvFailTxt: Label 'ZATCA E-%1 Upload failed With message : %2';
//         EInvSuccessTxt: Label 'ZATCA E-%1 Uploaded With message : %2';
//         SuccessTxt: Label 'ZATCA E-Invoice generated.';
//         GetEInvFailTxt: Label 'Get eInvoice by IRN failed With message : %1';


// }
