codeunit 69000 "Zatca Sales E-Invoice Mgt."
{
    Permissions = tabledata "Sales Invoice Header" = rm,
                  tabledata "Sales Cr.Memo Header" = rm;

    trigger OnRun()
    begin
        ProcessZatcaSalesEInvoiceMgt();
    end;

    [TryFunction]
    procedure ProcessZatcaSalesEInvoiceMgt()
    begin
        Initialize();

        if IsInvoice then
            RunSalesInvoice()
        else
            RunSalesCrMemo();

        if DocumentNo <> '' then
            SendToZatca(DocumentNo, true)
        else
            Error(DocumentNoBlankErr);
    end;

    local procedure Initialize()
    begin
        Clear(JObject);
        Clear(JsonArrayData);
        //Added By Vg 19/01/2026
        Clear(taxCategory);
        Clear(taxExemptionReason);
        Clear(taxExemptionReasonCode);
        //Added By Vg 19/01/2026
        EInvoiceSetup.Get();
        TotalAmount_g := 0;
        TotalDiscountAmount_g := 0;
        TotalNetAmount_g := 0;
        TotalTaxAmount_g := 0;
        TotalInvoiceAmount_g := 0;
    end;

    procedure SetSalesInvHeader(SalesInvoiceHeaderBuff: Record "Sales Invoice Header")
    begin
        SalesInvoiceHeader := SalesInvoiceHeaderBuff;
        IsInvoice := true;
        Customer.get(SalesInvoiceHeader."Bill-to Customer No.");
    end;

    procedure SetCrMemoHeader(SalesCrMemoHeaderBuff: Record "Sales Cr.Memo Header")
    begin
        SalesCrMemoHeader := SalesCrMemoHeaderBuff;
        IsInvoice := false;
        Customer.get(SalesCrMemoHeader."Bill-to Customer No.");
    end;

    procedure SetCustomerType(B_2B: Boolean)
    begin
        B2B := B_2B;

    end;

    local procedure RunSalesInvoice()
    begin
        if not IsInvoice then
            exit;
        if SalesInvoiceHeader."ZATCA E-Invoice ID" <> '' then
            Error('ZATCA E-Invoice QR Code already generated');
        EInvoiceLog.Init();
        EInvoiceLog.Type := EInvoiceLog.Type::Sales;
        EInvoiceLog."Document Type" := EInvoiceLog."Document Type"::Invoice;
        EInvoiceLog."Document No." := SalesInvoiceHeader."No.";
        EInvoiceLog."Posting Date" := SalesInvoiceHeader."Posting Date";
        EInvoiceLog.B2B := B2B;
        if IsJobQueue then
            EInvoiceLog."Entry No." := GetLastEntryNo();
        EInvoiceLog.Insert();

        DocumentNo := SalesInvoiceHeader."No.";
        CurrencyFactor_g := SalesInvoiceHeader."Currency Factor";
        ReadTransactionDetails();
        ReadDocumentItemList();
        ReadDocumentDiscount();
        ReadDocumentTotalDetails();
    end;

    local procedure RunSalesCrMemo()
    begin
        if IsInvoice then
            exit;

        if SalesCrMemoHeader."ZATCA E-Invoice QR Code".HasValue then
            Error('ZATCA E-Invoice QR Code already generated');

        EInvoiceLog.Init();
        EInvoiceLog.Type := EInvoiceLog.Type::Sales;
        EInvoiceLog."Document Type" := EInvoiceLog."Document Type"::"Credit Memo";
        EInvoiceLog."Document No." := SalesCrMemoHeader."No.";
        EInvoiceLog."Posting Date" := SalesCrMemoHeader."Posting Date";
        EInvoiceLog.B2B := B2B;

        if IsJobQueue then
            EInvoiceLog."Entry No." := GetLastEntryNo();

        EInvoiceLog.Insert();
        returnInvoiceNo := SalesCrMemoHeader."Applies-to Doc. No.";
        DocumentNo := SalesCrMemoHeader."No.";
        CurrencyFactor_g := SalesCrMemoHeader."Currency Factor";
        ReadTransactionDetails();
        ReadDocumentItemList();
        ReadDocumentDiscount();
        ReadDocumentTotalDetails();
    end;


    local procedure ReadTransactionDetails()
    var
        InvDocType: Text;
        kind: Text;
        Blank_Values: Code[20];
        Blank_Values2: Text;
    begin
        Blank_Values := '';
        Blank_Values2 := '';
        if IsInvoice then begin
            if B2B then
                kind := 'Invoice'
            else
                kind := 'Simplified-Invoice';

            if B2B then
                // WriteTransactionDetails(kind, SalesInvoiceHeader."No.", SalesInvoiceHeader."Posting Date", SalesInvoiceHeader."Currency Code", Customer."Client No", SalesInvoiceHeader."Bill-to Name", SalesInvoiceHeader."Bill-to Address", SalesInvoiceHeader."Bill-to Address 2", SalesInvoiceHeader."Bill-to City",
                //  SalesInvoiceHeader."Bill-to County", SalesInvoiceHeader."Bill-to Post Code", SalesInvoiceHeader."Bill-to Country/Region Code", Customer."VAT Registration No.", Customer."Client ID", Customer."Client ID Type")

             WriteTransactionDetails(kind, SalesInvoiceHeader."No.", DT2Date(SalesInvoiceHeader.SystemCreatedAt), SalesInvoiceHeader."Currency Code", Customer."Client No", SalesInvoiceHeader."Bill-to Name", SalesInvoiceHeader."Bill-to Address", SalesInvoiceHeader."Bill-to Address 2", SalesInvoiceHeader."Bill-to City",
                 SalesInvoiceHeader."Bill-to County", SalesInvoiceHeader."Bill-to Post Code", SalesInvoiceHeader."Bill-to Country/Region Code", Customer."VAT Registration No.", Customer."Client ID", Customer."Client ID Type")

            else
                //     WriteTransactionDetails(kind, SalesInvoiceHeader."No.", SalesInvoiceHeader."Posting Date", SalesInvoiceHeader."Currency Code", Blank_Values, SalesInvoiceHeader."Bill-to Name", Blank_Values2, Blank_Values2, Blank_Values2,
                //    Blank_Values2, Blank_Values, SalesInvoiceHeader."Bill-to Country/Region Code", Blank_Values, Blank_Values, Blank_Values)

                WriteTransactionDetails(kind, SalesInvoiceHeader."No.", DT2Date(SalesInvoiceHeader.SystemCreatedAt), SalesInvoiceHeader."Currency Code", Blank_Values, SalesInvoiceHeader."Bill-to Name", Blank_Values2, Blank_Values2, Blank_Values2,
               Blank_Values2, Blank_Values, SalesInvoiceHeader."Bill-to Country/Region Code", Blank_Values, Blank_Values, Blank_Values)

        end else begin
            if B2B then
                kind := 'Credit-Note'
            else
                kind := 'Simplified-Credit-Note';

            if B2B then
                // WriteTransactionDetails(kind, SalesCrMemoHeader."No.", SalesCrMemoHeader."Posting Date", SalesCrMemoHeader."Currency Code", Customer."Client No", SalesCrMemoHeader."Bill-to Name", SalesCrMemoHeader."Bill-to Address", SalesCrMemoHeader."Bill-to Address 2", SalesCrMemoHeader."Bill-to City",
                //  SalesCrMemoHeader."Bill-to County", SalesCrMemoHeader."Bill-to Post Code", SalesCrMemoHeader."Bill-to Country/Region Code", Customer."VAT Registration No.", Customer."Client ID", Customer."Client ID Type")

                WriteTransactionDetails(kind, SalesCrMemoHeader."No.", DT2Date(SalesCrMemoHeader.SystemCreatedAt), SalesCrMemoHeader."Currency Code", Customer."Client No", SalesCrMemoHeader."Bill-to Name", SalesCrMemoHeader."Bill-to Address", SalesCrMemoHeader."Bill-to Address 2", SalesCrMemoHeader."Bill-to City",
                 SalesCrMemoHeader."Bill-to County", SalesCrMemoHeader."Bill-to Post Code", SalesCrMemoHeader."Bill-to Country/Region Code", Customer."VAT Registration No.", Customer."Client ID", Customer."Client ID Type")
            else
                //         WriteTransactionDetails(kind, SalesCrMemoHeader."No.", SalesCrMemoHeader."Posting Date", SalesCrMemoHeader."Currency Code", Blank_Values, SalesCrMemoHeader."Bill-to Name", Blank_Values2, Blank_Values2, Blank_Values2,
                //   Blank_Values2, Blank_Values, SalesCrMemoHeader."Bill-to Country/Region Code", Blank_Values, Blank_Values, Blank_Values);

                WriteTransactionDetails(kind, SalesCrMemoHeader."No.", DT2Date(SalesCrMemoHeader.SystemCreatedAt), SalesCrMemoHeader."Currency Code", Blank_Values, SalesCrMemoHeader."Bill-to Name", Blank_Values2, Blank_Values2, Blank_Values2,
          Blank_Values2, Blank_Values, SalesCrMemoHeader."Bill-to Country/Region Code", Blank_Values, Blank_Values, Blank_Values);
        end;
    end;


    // local procedure WriteTransactionDetails(Kind: Text; var DocumentNo: code[20]; var postingDate: Date; var currency: Code[10]; var clientNo: code[20]; var name: Text; var buildingNo: Text; var street: Text; var city: Text; var district: Text; var postalCode: code[20]; var countryCode: code[20]; taxNo: text; clientId: text; clientIdType: text)
    local procedure WriteTransactionDetails(Kind: Text; var DocumentNo: code[20]; postingDate: Date; var currency: Code[10]; var clientNo: code[20]; var name: Text; var buildingNo: Text; var street: Text; var city: Text; var district: Text; var postalCode: code[20]; var countryCode: code[20]; taxNo: text; clientId: text; clientIdType: text)
    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.Get();
        JObject.Add('kind', Kind);
        JObject.Add('invoiceNo', DocumentNo);
        JObject.Add('issueDate', FORMAT(CREATEDATETIME(postingDate, Time), 0, 9));
        if currency <> '' then
            JObject.Add('currency', currency)
        else
            JObject.Add('currency', GLSetup."LCY Code");
        if B2B then
            JObject.Add('clientData', clientData(clientNo, name, buildingNo, street, city, district, postalCode, countryCode, taxNo, clientId, clientIdType));

    end;

    local procedure clientData(clientNo: code[20]; name: Text; buildingNo: Text; street: Text; city: Text; district: Text; postalCode: Text; countryCode: Text; taxNo: text; clientId: text; clientIdType: text): JsonObject
    var
        JsonObject: JsonObject;
        JsonArray: JsonArray;
    begin
        JsonObject.Add('clientNo', clientNo);
        JsonObject.Add('name', name);
        JsonObject.Add('taxNo', taxNo);
        JsonObject.Add('clientId', clientId);
        JsonObject.Add('clientIdType', clientIdType);
        JsonObject.Add('buildingNo', buildingNo);
        JsonObject.Add('street', street);
        JsonObject.Add('city', city);
        JsonObject.Add('district', district);
        JsonObject.Add('postalCode', postalCode);
        JsonObject.Add('countryCode', countryCode);
        exit(JsonObject);
    end;

    local procedure ReadDocumentItemList()
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        ZatcaIntSetup: Record "ZATCA E-Invoice Int. Setup";
        AssessableAmount: Decimal;
    begin
        ZatcaIntSetup.Get();
        ZatcaIntSetup.TestField("Default Tax Category");
        Clear(JsonArrayData);
        if IsInvoice then begin
            SalesInvoiceLine.SetRange("Document No.", DocumentNo);
            SalesInvoiceLine.SetFilter(Type, '<>%1', SalesInvoiceLine.Type::" ");
            SalesInvoiceLine.SetFilter(Quantity, '<>0');
            if SalesInvoiceLine.FindSet() then begin
                if SalesInvoiceLine.Count > 100 then
                    Error(SalesLinesMaxCountLimitErr, SalesInvoiceLine.Count);
                repeat
                    AssessableAmount := SalesInvoiceLine.Amount;
                    //Added By VG 19/01/2026
                    if SalesInvoiceLine."VAT Prod. Posting Group" = ZatcaIntSetup."Default Tax Category" then begin
                        taxCategory := 'Standard';
                        taxExemptionReason := SalesInvoiceLine."ZATCA Tax Exemption Reason";
                        taxExemptionReasonCode := SalesInvoiceLine."ZATCA Tax Exempt. Reason Code";
                    end else begin
                        SalesInvoiceLine.TestField("ZATCA Tax Category");
                        SalesInvoiceLine.TestField("ZATCA Tax Exemption Reason");
                        SalesInvoiceLine.TestField("ZATCA Tax Exempt. Reason Code");
                        taxCategory := SalesInvoiceLine."ZATCA Tax Category";
                        taxExemptionReason := SalesInvoiceLine."ZATCA Tax Exemption Reason";
                        taxExemptionReasonCode := SalesInvoiceLine."ZATCA Tax Exempt. Reason Code";
                    end;
                    //Added By VG 19/01/2026
                    WriteItem(
                     SalesInvoiceLine."No.",
                     SalesInvoiceLine.Quantity,
                     SalesInvoiceLine."Unit of Measure Code",
                     SalesInvoiceLine."Unit Price",
                     SalesInvoiceLine."VAT %",
                     SalesInvoiceLine."Line Discount %",
                     SalesInvoiceLine."Line Discount Amount",
                     SalesInvoiceLine.Quantity * SalesInvoiceLine."Unit Price",
                     SalesInvoiceLine."Line Amount" + SalesInvoiceLine."Line Discount Amount",
                     SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount,
                     SalesInvoiceLine."Amount Including VAT",
                    //Added By VG 19/01/2026
                    taxCategory,
                    taxExemptionReasonCode,
                    taxExemptionReason
                    //Added By VG 19/01/2026
                     );


                    TotalAmount_g += Abs(SalesInvoiceLine.Quantity) * Abs(SalesInvoiceLine."Unit Price");
                    TotalDiscountAmount_g += SalesInvoiceLine."Line Discount Amount";
                    TotalDocumentDiscount_g += SalesInvoiceLine."Inv. Discount Amount";
                    TotalNetAmount_g += Abs(SalesInvoiceLine."Line Amount");
                    TotalTaxAmount_g += Abs(SalesInvoiceLine."Amount Including VAT") - Abs(SalesInvoiceLine.Amount);
                    TotalInvoiceAmount_g += Abs(SalesInvoiceLine."Amount Including VAT");


                until SalesInvoiceLine.Next() = 0;
            end;
            JObject.Add('items', JsonArrayData);
        end else begin
            SalesCrMemoLine.SetRange("Document No.", DocumentNo);
            SalesCrMemoLine.SetFilter(Type, '<>%1', SalesCrMemoLine.Type::" ");
            SalesCrMemoLine.SetFilter(Quantity, '<>0');
            if SalesCrMemoLine.FindSet() then begin
                if SalesCrMemoLine.Count > 100 then
                    Error(SalesLinesMaxCountLimitErr, SalesCrMemoLine.Count);
                repeat
                    //Added By VG 19/01/2026
                    if SalesCrMemoLine."VAT Prod. Posting Group" = ZatcaIntSetup."Default Tax Category" then begin
                        taxCategory := 'Standard';
                        taxExemptionReason := SalesCrMemoLine."ZATCA Tax Exemption Reason";
                        taxExemptionReasonCode := SalesCrMemoLine."ZATCA Tax Exempt. Reason Code";
                    end else begin
                        SalesCrMemoLine.TestField("ZATCA Tax Category");
                        SalesCrMemoLine.TestField("ZATCA Tax Exemption Reason");
                        SalesCrMemoLine.TestField("ZATCA Tax Exempt. Reason Code");
                        taxCategory := SalesCrMemoLine."ZATCA Tax Category";
                        taxExemptionReason := SalesCrMemoLine."ZATCA Tax Exemption Reason";
                        taxExemptionReasonCode := SalesCrMemoLine."ZATCA Tax Exempt. Reason Code";
                    end;
                    WriteItem(
                     SalesCrMemoLine."No.",
                     SalesCrMemoLine.Quantity,
                     SalesCrMemoLine."Unit of Measure Code",
                     SalesCrMemoLine."Unit Price",
                     SalesCrMemoLine."VAT %",
                     SalesCrMemoLine."Line Discount %",
                     SalesCrMemoLine."Line Discount Amount",
                      SalesCrMemoLine.Quantity * SalesCrMemoLine."Unit Price",
                     SalesCrMemoLine."Line Amount" + SalesCrMemoLine."Line Discount Amount",
                     SalesCrMemoLine."Amount Including VAT" - SalesCrMemoLine.Amount,
                     SalesCrMemoLine."Amount Including VAT",
                    //Added By VG 19/01/2026
                     taxCategory,
                    taxExemptionReasonCode,
                    taxExemptionReason
                     //Added By VG 19/01/2026
                     );

                    TotalAmount_g += Abs(SalesCrMemoLine.Quantity) * Abs(SalesCrMemoLine."Unit Price");
                    TotalDiscountAmount_g += SalesCrMemoLine."Line Discount Amount";
                    TotalDocumentDiscount_g += SalesCrMemoLine."Inv. Discount Amount";
                    TotalNetAmount_g += Abs(SalesCrMemoLine."Line Amount");
                    TotalTaxAmount_g += Abs(SalesCrMemoLine."Amount Including VAT") - Abs(SalesCrMemoLine.Amount);
                    TotalInvoiceAmount_g += Abs(SalesCrMemoLine."Amount Including VAT");
                //     //Added By VG 19/01/2026
                //     taxCategory := SalesCrMemoLine."ZATCA Tax Category";
                //     taxExemptionReason := SalesCrMemoLine."ZATCA Tax Exemption Reason";
                //     taxExemptionReasonCode := SalesCrMemoLine."ZATCA Tax Exempt. Reason Code";
                // //Added By VG 19/01/2026

                until SalesCrMemoLine.Next() = 0;
            end;
            JObject.Add('items', JsonArrayData);
        end;
    end;

    local procedure WriteItem(
        product: code[20];
        Quantity: Decimal;
        Unit: Text[10];
        UnitPrice: Decimal;
        tax: Decimal;
        Discountper: Decimal;
        DiscountAmount: Decimal;
        Amount: Decimal;
        NetAmount: Decimal;
        TaxAmount: Decimal;
        grossAmount: Decimal;
        //Added By VG 19/01/2026
        ZATCATaxCategory: Text[50];
        ZATCATaxExemptReasonCode: Text[50];
        ZATCATaxExemptionReason: Text[200]
        //Added By VG 19/01/2026
        )
    var
        JItem: JsonObject;
    begin
        JItem.Add('product', product);
        JItem.Add('quantity', Abs(Quantity));
        JItem.Add('unit', Unit);
        JItem.Add('unitPrice', UnitPrice);
        JItem.Add('tax', tax);
        JItem.Add('taxFormat', '%');
        //Commented BY Vg 19/01/2026
        // JItem.Add('taxCategory', 'Standard');
        // JItem.Add('taxExemptionReasonCode', '');
        // JItem.Add('taxExemptionReason', '');
        //Commented BY Vg 19/01/2026
        if Discountper <> 0 then begin
            JItem.Add('discount', Discountper);
            JItem.Add('discountFormat', '%');
            JItem.Add('discountAmount', DiscountAmount);
        end;
        JItem.Add('amount', Abs(Amount));
        JItem.Add('netAmount', Abs(NetAmount));
        JItem.Add('taxAmount', Abs(TaxAmount));
        JItem.Add('grossAmount', Abs(grossAmount));
        //Added By VG 19/01/2026
        JItem.Add('taxCategory', ZATCATaxCategory);
        JItem.Add('taxExemptionReasonCode', ZATCATaxExemptReasonCode);
        JItem.Add('taxExemptionReason', ZATCATaxExemptionReason);
        //Added By VG 19/01/2026
        JsonArrayData.Add(JItem);
    end;

    local procedure ReadDocumentDiscount()
    begin
        if TotalDocumentDiscount_g = 0 then
            exit;
        Clear(JsonArrayData);
        //First 3 paramtere added By Vg 19/01/2026
        WriteDocumentDiscount(taxCategory, taxExemptionReason, taxExemptionReasonCode, 0, 0, 0);
        JObject.Add('documentDiscounts', JsonArrayData);
    end;
    //First 3 paramtere added By Vg 19/01/2026
    local procedure WriteDocumentDiscount(taxCategory: Text; taxExemptionReason: Text; taxExemptionReasonCode: Text; netAmount: Decimal; taxAmount: Decimal; grossAmount: Decimal)
    var
        JDocumentDiscount: JsonObject;
    begin
        //Added and commented By Vg 19/01/2026
        // JDocumentDiscount.Add('taxCategory', 'Standard');
        // JDocumentDiscount.Add('taxExemptionReasonCode', '');
        // JDocumentDiscount.Add('taxExemptionReason', '');
        JDocumentDiscount.Add('taxCategory', taxCategory);
        JDocumentDiscount.Add('taxExemptionReasonCode', taxExemptionReason);
        JDocumentDiscount.Add('taxExemptionReason', taxExemptionReasonCode);
        //Added and commented By Vg 19/01/2026
        JDocumentDiscount.Add('netAmount', TotalNetAmount_g);
        JDocumentDiscount.Add('taxAmount', TotalTaxAmount_g);
        JDocumentDiscount.Add('grossAmount', TotalInvoiceAmount_g);
        JsonArrayData.Add(JDocumentDiscount);
    end;


    local procedure ReadDocumentTotalDetails()
    var
        AssessableAmount: Decimal;
        CGSTAmount: Decimal;
        SGSTAmount: Decimal;
        IGSTAmount: Decimal;
        CessAmount: Decimal;
        StateCessAmount: Decimal;
        CESSNonAvailmentAmount: Decimal;
        DiscountAmount: Decimal;
        OtherCharges: Decimal;
        TotalInvoiceValue: Decimal;
    begin
        WriteDocumentTotalDetails(TotalAmount_g, TotalDiscountAmount_g, TotalDocumentDiscount_g, TotalNetAmount_g, TotalTaxAmount_g, TotalInvoiceAmount_g, CurrencyFactor_g);
    end;

    local procedure WriteDocumentTotalDetails(
        TotalAmount: Decimal;
        TotalDiscountAmount: Decimal;
        TotalDocumentDiscount: Decimal;
        TotalNetAmount: Decimal;
        TotalTaxAmount: Decimal;
        TotalInvoiceAmount: Decimal;
        CurrencyFactor: Decimal)
    var
        JDocTotalDetails: JsonObject;
        RoundOffAmt: Integer;
    begin
        JObject.Add('amount', TotalAmount);
        if TotalDiscountAmount <> 0 then
            JObject.Add('discountAmount', TotalDiscountAmount);
        if TotalDocumentDiscount <> 0 then
            JObject.Add('documentDiscountAmount', TotalDocumentDiscount);
        JObject.Add('netAmount', TotalNetAmount);
        JObject.Add('taxAmount', TotalTaxAmount);
        JObject.Add('grossAmount', TotalInvoiceAmount);
        if CurrencyFactor <> 0 then
            JObject.Add('exchangeRate', CurrencyFactor);

        if not IsInvoice then begin
            JObject.Add('returnInvoiceNo', returnInvoiceNo);
            JObject.Add('instructionNote', 'Cancellation');
            JObject.Add('returnInvoiceDate', Format(CurrentDateTime, 0, 9));
        end;
    end;


    local procedure SendToZatca(FileName: Text[20]; EINVGenerate: Boolean)
    var
        ResponseJson: Text;
        URL: text;
        HttpHeaders: HttpHeaders;
        HttpClient: HttpClient;
        Httpcontent: HttpContent;
        HttpResponseMessage: HttpResponseMessage;
        ResponseText: Text;
        JSONManagement: Codeunit "JSON Management";
        RequestMessage: Text;
    begin
        JObject.WriteTo(RequestMessage);
        //Message(RequestMessage);
        EInvoiceLog.SetRequest(RequestMessage);
        EInvoiceLog."Request DateTime" := CurrentDateTime;
        EInvoiceLog.Modify();
        Commit();
        HttpClient.SetBaseAddress(EInvoiceSetup.URL);
        Httpcontent.WriteFrom(RequestMessage);
        Httpcontent.GetHeaders(HttpHeaders);
        HttpHeaders.Clear();
        HttpHeaders.Remove('Content-Type');
        HttpHeaders.Add('Content-Type', 'application/json');
        HttpClient.DefaultRequestHeaders.TryAddWithoutValidation('Content-Type', 'application/json');
        if HttpClient.Post(URL, Httpcontent, HttpResponseMessage) THEN begin
            HttpResponseMessage.Content.ReadAs(ResponseText);
            JSONManagement.InitializeFromString(ResponseText);
            if HttpResponseMessage.IsSuccessStatusCode then begin
                EInvoiceLog.Status := EInvoiceLog.Status::Success;
                EInvoiceLog.SetResponse(ResponseText);
                EInvoiceLog."Response DateTime" := CurrentDateTime;
                EInvoiceLog."Request/Response Code" := JSONManagement.GetValue('status');
                EInvoiceLog.Modify();
                Commit();
                ReadResponse(ResponseText);
            end else begin
                EInvoiceLog.Status := EInvoiceLog.Status::Failed;
                EInvoiceLog.SetResponse(ResponseText);
                EInvoiceLog."Response DateTime" := CurrentDateTime;
                EInvoiceLog."Request/Response Code" := JSONManagement.GetValue('status');
                EInvoiceLog."Error Details" := JSONManagement.GetValue('errors');
                EInvoiceLog.Modify();
            end;
        end else begin
            EInvoiceLog.Status := EInvoiceLog.Status::Failed;
            EInvoiceLog.SetResponse('No Communication with ZATCA Portal.');
            EInvoiceLog."Request/Response Code" := 'Internal Server Error';
            EInvoiceLog."Error Details" := 'No Communication with ZATCA Portal.';
            EInvoiceLog."Response DateTime" := CurrentDateTime;
            EInvoiceLog.Modify();
        end;

        if not IsJobQueue then
            IF EInvoiceLog.Status = EInvoiceLog.Status::Failed THEN
                MESSAGE(EInvFailTxt, FORMAT(EInvoiceLog."Document Type"), EInvoiceLog."Request/Response Code")
            ELSE
                MESSAGE(EInvSuccessTxt, FORMAT(EInvoiceLog."Document Type"), EInvoiceLog."Request/Response Code");
    end;

    local procedure GetJsonToken(JsonObject: JsonObject; TokenKey: text) JsonToken: JsonToken;
    begin
        if not JsonObject.Get(TokenKey, JsonToken) then
            Error('Could not find a token with key %1', TokenKey);
    end;

    procedure ReadResponse(ResponseText: text)
    var
        TempBlob: Codeunit "Temp Blob";
        recRef: RecordRef;
        InStream: InStream;
        OutStream: OutStream;
        JSONManagement: Codeunit "JSON Management";
        QRGenerator: Codeunit "ZATCA QR Generator";
        FieldRef: FieldRef;
        JsonString: Text;
        JsonToken: JsonToken;
        JsonObject: JsonObject;
    begin
        //Standard Code Read Response ++
        JsonToken.ReadFrom(ResponseText);
        JsonObject := JsonToken.AsObject;
        JsonToken := GetJsonToken(JsonObject, 'result');
        JsonObject := JsonToken.AsObject;
        JsonObject.WriteTo(ResponseText);
        Clear(JSONManagement);
        JSONManagement.InitializeFromString(ResponseText);
        Clear(RecRef);
        if IsInvoice then begin
            RecRef.GetTable(SalesInvoiceHeader);
            QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
            //FieldRef := RecRef.Field(SalesInvoiceHeader.FieldNo("ZATCA E-Invoice QR Code"));
            TempBlob.ToRecordRef(RecRef, SalesInvoiceHeader.FieldNo("ZATCA E-Invoice QR Code"));
            FieldRef := RecRef.Field(SalesInvoiceHeader.FieldNo("ZATCA E-Invoice ID"));
            if JSONManagement.GetValue('invoiceId') <> '' then
                FieldRef.Value := JSONManagement.GetValue('invoiceId');
            RecRef.Modify();
        end else begin
            RecRef.GetTable(SalesCrMemoHeader);
            QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
            // FieldRef := RecRef.Field(SalesCrMemoHeader.FieldNo("ZATCA E-Invoice QR Code"));
            TempBlob.ToRecordRef(RecRef, SalesCrMemoHeader.FieldNo("ZATCA E-Invoice QR Code"));
            FieldRef := RecRef.Field(SalesCrMemoHeader.FieldNo("ZATCA E-Invoice ID"));
            if JSONManagement.GetValue('invoiceId') <> '' then
                FieldRef.Value := JSONManagement.GetValue('invoiceId');
            RecRef.Modify();
        end;


        Clear(recRef);
        recRef.Get(EInvoiceLog.RecordId);
        QRGenerator.GenerateQRCodeImage(JSONManagement.GetValue('qrImage'), TempBlob);
        TempBlob.ToRecordRef(recRef, eInvoiceLog.FieldNo("QR Picture"));
        RecRef.Modify();
    end;

    var
        CurrencyFactor_g: Decimal;
        B2B: Boolean;
        returnInvoiceNo: text;
        TotalAmount_g: Decimal;
        TotalDiscountAmount_g: Decimal;
        TotalDocumentDiscount_g: Decimal;
        TotalNetAmount_g: Decimal;
        TotalTaxAmount_g: Decimal;
        TotalInvoiceAmount_g: Decimal;
        //Added By Vg 19/01/2026
        taxCategory: Text;
        taxExemptionReasonCode: Text;
        taxExemptionReason: Text;
        //Added By Vg 19/01/2026
        SalesInvoiceHeader: Record "Sales Invoice Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        EInvoiceLog: Record "Zatca E-Invoice Int. Logs";
        EInvoiceSetup: Record "Zatca E-Invoice Int. Setup";
        JObject: JsonObject;
        JsonArrayData: JsonArray;
        DocumentNo: Text[20];
        IsInvoice: Boolean;
        eInvoiceNotApplicableCustErr: Label 'ZATCA E-Invoicing is not applicable for Unregistered Customer.';
        eInvoiceNonGSTTransactionErr: Label 'ZATCA E-Invoicing is not applicable for Non-GST Transactions.';
        DocumentNoBlankErr: Label 'ZATCA E-Invoicing is not supported if document number is blank in the current document.';
        SalesLinesMaxCountLimitErr: Label 'ZATCA E-Invoice allowes only 100 lines per Invoice. Current transaction is having %1 lines.', Comment = '%1 = Sales Lines count';
        IRNTxt: Label 'Irn', Locked = true;
        AcknowledgementNoTxt: Label 'AckNo', Locked = true;
        AcknowledgementDateTxt: Label 'AckDt', Locked = true;
        EwbNoTxt: Label 'EwbNo', Locked = true;
        EwbDtTxt: Label 'EwbDt', Locked = true;
        EwbValidTillTxt: Label 'EwbValidTill', Locked = true;
        IRNHashErr: Label 'No matched IRN Hash %1 found to update.', Comment = '%1 = IRN Hash';
        SignedQRCodeTxt: Label 'SignedQRCode', Locked = true;
        GenerateQRCodeErr: Label 'Dynamic QR Code generation is allowed for Unregistered customers only.';
        B2CUPIPaymentErr: Label 'UPI ID must have a value in bank account %1. It cannot be empty', comment = '%1 BankAccount';
        EInvFailTxt: Label 'ZATCA E-%1 Upload failed With message : %2';
        EInvSuccessTxt: Label 'ZATCA E-%1 Uploaded With message : %2';
        SuccessTxt: Label 'ZATCA E-Invoice generated.';
        GetEInvFailTxt: Label 'Get eInvoice by IRN failed With message : %1';
        Customer: Record Customer;
        IsJobQueue: Boolean;

    procedure SetIsJobQueue(FromJobqueue: Boolean)
    begin
        IsJobQueue := FromJobqueue;
    end;

    local procedure GetLastEntryNo(): Integer
    var
        ZATCAEInvoiceIntLogs: Record "ZATCA E-Invoice Int. Logs";
    begin
        ZATCAEInvoiceIntLogs.Reset();
        ZATCAEInvoiceIntLogs.SetAscending("Entry No.", true);
        if ZATCAEInvoiceIntLogs.FindLast() then
            exit(ZATCAEInvoiceIntLogs."Entry No." + 1)
        else
            exit(1);
    end;
}
