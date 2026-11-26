codeunit 69002 "QR Image"
{
    Permissions = tabledata "Sales Invoice Header" = rimd;
    trigger OnRun()
    begin

    end;

    var
        QRCode: Text;
        BarcodeURL: Text;






    procedure GenQRCode(recSIHeaderNo: code[20]): Text
    var
        recCust: Record Customer;
        sellerVAT: Code[50];
        buyerVAT: Code[50];
        buyerName: Text;
        sellerName: Text;
        reccompanyInfo: Record "Company Information";
        a: RecordRef;
        b: File;
        OutStream: OutStream;
        InStream: InStream;
        datetimecreated: DateTime;
        CompanyInfo: Record "Company Information";
        TempBlob: Codeunit "Temp Blob";
    begin
        Clear(CompanyInfo);

        if recSIHeader.Get(recSIHeaderNo) then begin

            CompanyInfo.Get();
            sellerName := CompanyInfo.Name;
            sellerVAT := CompanyInfo."VAT Registration No.";
            datetimecreated := recSIHeader.SystemCreatedAt;

            recSIHeader.CALCFIELDS(Amount, "Amount Including VAT");
            QRGenInput := CreateQRInput(sellerName, sellerVAT, datetimecreated, recSIHeader."Amount Including VAT"
                      , (recSIHeader."Amount Including VAT" - recSIHeader.Amount));
            QRGenInput := QRInput;
        end;


        lContent.Clear();
        lContent.GetHeaders(lcontentheader);
        lContent.WriteFrom(QRGenInput);
        lcontentheader.Remove('content-type');

        lhttpclient.Get('https://fatoora-api-v2.herokuapp.com/to_base64?' + QRGenInput, lResponseMessage);
        if lResponseMessage.IsSuccessStatusCode then begin
            lResponseMessage.Content.ReadAs(lResponseText);
            // lResponseText := CopyStr(lResponseText, 19, StrLen(lResponseText) - 20);
            lResponseText := CopyStr(lResponseText, 15, StrLen(lResponseText) - 16);//16

            // lURL := StrSubstNo('https://www.google.com/chart?cht=qr&chs=%1x%2&chl=%3', 150, 150, lResponseText);
            // if lHttpClient.Get(lURL, lResponseMessage) then begin
            //     if lResponseMessage.IsSuccessStatusCode then begin
            //         lResponseMessage.Content.ReadAs(lInstream);// COMMENTED KK

            if recSIHeader.Get(recSIHeaderNo) then begin
                recSIHeader."QR text" := QR2D(lresponsetext);//KK
                // recSIHeader."QR Image".ImportStream(QR2D(lresponsetext), 'QR-' + format(recSIHeader."No."), 'image/jpeg');//KK
                recSIHeader.modify();
                // Commit();
                // end;
                // exit(recSIHeader."QR text");

                // end;
                // Message(Format(lresponsetext));

            end;
            exit(recSIHeader."QR text");
        end;
    end;
    //KK>>
    local procedure QR2D(ConvertString: text): Text;
    var
        BarcodeSymbology2D: enum "Barcode Symbology 2D";
        cu: Codeunit "Swiss QR Code Helper";
        BarcodeFontProvider2D: interface "Barcode Font Provider 2D";
        BarcodeString: Text;
        QR: Text;
        TempBlob: Codeunit "Temp Blob";
        Ins: InStream;
    begin

        BarcodeFontProvider2D := Enum::"Barcode Font Provider 2D"::IDAutomation2D;
        BarcodeSymbology2D := Enum::"Barcode Symbology 2D"::"QR-Code";
        BarcodeString := ConvertString;
        QR := BarcodeFontProvider2D.EncodeFont(BarcodeString, BarcodeSymbology2D);
        exit(QR);
    end;
    //KK<<
    procedure CreateQRInput(sellerName: text; sellerVAT: Code[50]; PostingDate: DateTime; InvAmt: Decimal; VATAmt: Decimal): Text
    var

        typwCODE: Codeunit "Type Helper";
        Newvariable: Integer;
        Vartest: text;
        RoundInvAmt: Decimal;
        RoundVATAmt: Decimal;

    begin


        RoundInvAmt := Round(InvAmt, 0.001, '>');
        RoundVATAmt := Round(VATAmt, 0.001, '>');
        //     QRInput := 'seller_name :' + sellerName + ',' + 'tax_number :' + sellerVAT + ',' +
        //                 'invoice_date :' + FORMAT(PostingDate) + ',' + 'total_amount :' + FORMAT(InvAmt) + ',' + 'tax_amount :' + FORMAT(VATAmt);
        // QRInput := 'seller_name=' + sellerName + '&tax_number=' + sellerVAT + '&total=' + FORMAT(RoundInvAmt) + '&tax_amount=' + FORMAT(VATAmt) + '&date=' + FORMAT(PostingDate);
        QRInput := StrSubstNo('seller_name=%1' + '&tax_number=%2' + '&total=%3' + '&tax_amount=%4' + '&date=%5', sellerName, sellerVAT, format(RoundInvAmt, 10, '<Sign><Integer><Decimals>'), format(RoundVATAmt, 10, '<Sign><Integer><Decimals>'), Format(PostingDate, 0, '<Year4>-<Month,2>-<Day,2>T<Hours24,2>:<Minutes,2>:<Seconds,2>Z'));
        // Message(Format(QRInput));
        // Message(Format(PostingDate));
        //  QRInput := '{' + sellerName + '}' + ',' + '{' + sellerVAT + '}' + ',' + '{' + FORMAT(PostingDate) + '}' + ',' + '{' + FORMAT(InvAmt) + ',' + '}' + ',' + '{' + FORMAT(VATAmt) + '}';
        // QRInput := sellerName + sellerVAT + FORMAT(PostingDate) + FORMAT(InvAmt) + FORMAT(VATAmt);
        //EXIT(QRInput);
    end;

    var

    var
        recSIHeader: Record "Sales Invoice Header";
        ResponseText: text;
        BarCode: Text;
        QRGenInput: text;
        QRFileName: Text;

        lURL: Text;

        // tempBlob: Record TempBlob;
        threeTierMgmgt: Codeunit "File Management";
        Base64Convert: Codeunit "Base64 Convert";
        TempBlobt: Codeunit "Temp Blob";
        TypeHelper: Codeunit "Type Helper";
        client: HttpClient;

        lcontentheader: HttpHeaders;
        response: HttpResponseMessage;
        response64: HttpResponseMessage;

        lInstream: InStream;
        ResponseMssage: text;
        InStr: InStream;
        lContent: HttpContent;
        lresponsetext: text;
        lResponseMessage: HttpResponseMessage;
        lhttpclient: HttpClient;
        QRInput: Text;

}