report 69002 "Arabia Invoice Report2"
{
    Caption = 'DAT Arabia Invoice Report - 2';
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Layouts/DAT Arabia Invoice Report - 2.rdl';
    // RDLCLayout = '.\src\Layouts\CustomerReportv2-2.rdl';

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";
            column(ReportCaption_ENG; ReportCaption_ENG) { }
            column(ReportCaption_Arabic; ReportCaption_Arabic) { }
            column(B2B; ZATCAEInvoiceIntLogs_B2B) { }
            column(ZATCA_E_Invoice_QR_Code; "ZATCA E-Invoice QR Code") { }
            column(Arabic_Name; Arabic_Name) { }
            column(Arabic_Address; Arabic_Address) { }
            column(Arabic_Address_2; Arabic_Address_2) { }
            column(Arabic_City; Arabic_City) { }
            column(Arabic_Country; Arabic_Country) { }
            column(GeneralLedgerSetup_LCY_Code; GeneralLedgerSetup_LCY_Code) { }
            column(Currency_Factor; CurrencyFactor) { }
            column(RecCompanyInformationPOBox; RecCompanyInformation."P.O. Box") { }
            column(Customer_PO_No_; "Customer PO No.") { }
            column(Booking_ID_Filter; "Booking ID Filter") { }
            column(Agent_Reference; "Agent Reference") { }
            column(User_Created_Name; "User Created Name") { }
            column(BankAccount_LCY_Acccont_Name; BankAccount_LCY."Bank Acccont Name") { }
            column(BankAccount_LCY_Account_No; BankAccount_LCY."Bank Account No.") { }
            column(BankAccount_LCY_IBAN; BankAccount_LCY.IBAN) { }
            column(BankAccount_LCY_Name; BankAccount_LCY.Name) { }
            column(BankAccount_LCY_SWIFT_Code; BankAccount_LCY."SWIFT Code") { }
            column(BankAccount_LCY_Address; BankAccount_LCY.Address + ',' + BankAccount_LCY."Address 2" + ',' + BankAccount_LCY.City + ',' + BankAccount_LCY."Country/Region Code") { }
            column(BankAccount_USD_Acccont_Name; BankAccount_USD."Bank Acccont Name") { }
            column(BankAccount_USD_Account_No; BankAccount_USD."Bank Account No.") { }
            column(BankAccount_USD_IBAN; BankAccount_USD.IBAN) { }
            column(BankAccount_USD_Name; BankAccount_USD.Name) { }
            column(BankAccount_USD_SWIFT_Code; BankAccount_USD."SWIFT Code") { }
            column(BankAccount_USD_Address; BankAccount_USD.Address + ',' + BankAccount_USD."Address 2" + ',' + BankAccount_USD.City + ',' + BankAccount_USD."Country/Region Code") { }
            column(Currency_Factor_SalesInvocieHeader; "Currency Factor") { }
            column(AmountInWordFinalCurr; AmountInWordFinal)
            {

            }
            column(No_; "No.")
            {
            }
            column(AmountInWordFinal; AmountInWordFinal2)
            {

            }
            column(CompanyAccName; RecCompanyInformation.Name)
            {

            }
            column(CompanyBank; RecCompanyInformation."Bank Name")
            {

            }
            column(CompanyAccNo; RecCompanyInformation."Bank Account No.")
            {

            }
            column(CompanyBankBranchNo; RecCompanyInformation."Bank Branch No.")
            {

            }
            column(CompanySwiftCode; RecCompanyInformation."SWIFT Code")
            {

            }
            column(CompanyIBANNo; RecCompanyInformation.IBAN)
            {

            }
            column(Your_Reference; "Customer PO No.")
            {

            }
            column(pobox; CustomerRec."PO Box")
            {
            }
            column(External_Document_No_; "External Document No.")
            {

            }


            column(Document_Date; "Document Date")
            {

            }
            column(CompanyName; RecCompanyInformation.Name)
            {

            }
            column(CompanyImage; RecCompanyInformation.Picture)
            {

            }
            column(CompanyAddress1; RecCompanyInformation.Address)
            {

            }

            column(RecCompanyAddress2; RecCompanyInformation."Address 2")
            {

            }

            column(CompanyCity; RecCompanyInformation.City)
            {

            }
            column(CompanyCountry; RecCompanyInformation.County)
            {

            }
            column(CompanyPO; RecCompanyInformation."Post Code")
            {

            }
            column(CompanyVAT; RecCompanyInformation."VAT Registration No.")
            {

            }

            // column(CompanyVATRegNO; CompanyVATRegNO)
            // {

            // }
            column(CompanyPhone; RecCompanyInformation."Phone No.")
            {

            }
            column(CompanyEmail; RecCompanyInformation."E-Mail")
            {

            }
            column(CompanyLogo; RecCompanyInformation.Picture)
            {

            }
            column(CompanyBankName; RecCompanyInformation."Bank Name")
            {


            }
            column(CompanyBankAddress; RecCompanyInformation.Address)
            {

            }
            column(CompanyBankIBAN; RecCompanyInformation.IBAN)
            {

            }
            column(CompanyBankAccountNo; RecCompanyInformation."Bank Account No.")
            {

            }
            column(CompanyArbName; '')
            {

            }
            column(CompanyArbAddress; '')
            {

            }
            column(CompanyArbAddress2; '')
            {

            }
            column(CompanyArbCity; '')
            {

            }
            column(CompanyArbCountry; '')
            {

            }
            column(CompanyArbCRID; '')
            {

            }


            column(Posting_Date; "Posting Date")
            {

            }

            column(InvoiceNo; "No.")
            {

            }
            column(CurrencyCode; CurrencyCode)
            {

            }

            column(Salesperson_Code; "Pax Name")
            {

            }
            column(CustomerName; Customer_Name)
            {

            }
            column(CustomerAddress; Address_1)
            {

            }
            column(CustomerAddress_2; Address_2)
            {

            }
            column(CustomerCity; Customer_City)
            {

            }
            column(CustomerCounty; CustomerCountry)
            {

            }
            column(CustomerEmail; E_Mail)
            {

            }
            column(CustomerPhone_No; Phone_No)
            {

            }
            column(CustomerPO; PO_Box)
            {

            }
            column(SalesOrderNo; "Order No.")
            {

            }
            column(Payment_Terms_Code; "Payment Terms Code")
            {

            }
            column(Sell_to_Phone_No_; "Sell-to Phone No.")
            {

            }


            column(Sell_to_Address_2; "Sell-to Address 2")
            {

            }
            column(CustomerVatNo; VAT_Registration_No)
            {

            }
            column(Bill_to_Customer_No_; "Bill-to Customer No.")
            {

            }
            column(Sell_to_E_Mail; "Sell-to E-Mail")
            {

            }

            column(Media_QR_Image; RecSalHeader."QR text")
            {

            }
            column(CustomerArbName; Arabic_Name)
            {

            }
            column(CustomerArbAddress; Arabic_Address)
            {

            }
            column(CustomerArbAddress2; Arabic_Address_2)
            {

            }
            column(CustomerArbCity; Arabic_City)
            {

            }
            column(CustomerArbCountry; Arabic_Country)
            {

            }

            column(CustomerCRID; CustomerCRID)
            {

            }
            column(AmountIncludingVAT; ConvertedAmountIncludingVAT)
            {

            }
            column(TotalAmount; ConvertedTotalAmount)
            {

            }
            column(DiscountAmount; ConvertedDiscountAmount)
            {

            }
            column(CurrencySymbol; CurrencySymbol_Code)
            {

            }
            column(QR_text; qrtext)
            {

            }

            dataitem("Sales Invoice Line"; "Sales Invoice Line")
            {

                DataItemLink = "Document No." = FIELD("No.");
                DataItemLinkReference = "Sales Invoice Header";
                column(Check_In_Date; "Check In Date") { }
                column(Check_Out_Date; "Check Out Date") { }
                column(Tax_Area_Code; Tax_Area_Code) { }
                column(VAT_Amount; Converted_VAT_Amount) { }
                column(Line_Amount; ConvertedLineAmount) { }

                column(Arabic_Description; ArabicDescription)
                {

                }
                column(Description; CheDescription)
                {

                }
                column(SNo; SNo)
                {

                }
                // column(Media_QR_Image; "Sales Invoice Header"."Media QR Image")
                // {

                // }
                column(ItemDetails; ItemDetails)
                {

                }
                column(ItemNo; "No.")
                {

                }
                column(ItemDescription; Description)
                {


                }
                column(ItmUOM; "Unit of Measure")
                {

                }
                column(Quantity; Quantity)
                {

                }
                column(Unit_Price; ConvertedUnitPrice)
                {

                }
                column(Line_Discount_Amount; ConvertedLineDiscountAmount)
                {

                }

                column(VAT__; "VAT %")
                {

                }
                column(AmountIncVATLine; AmountIncVATLine)
                {

                }
                column(TotalLineAmount; "Sales Invoice Line".Amount)
                {

                }




                trigger OnAfterGetRecord()
                begin
                    clear(ArabicDescription);
                    if Type = Type::Item then
                        if Item.Get("No.") then
                            ArabicDescription := Item."Arabic Description";
                    if Type = Type::"G/L Account" then
                        if GLAccount.Get("No.") then
                            ArabicDescription := GLAccount."Arabic Description";
                    if Type = Type::Resource then
                        if Resource.Get("No.") then
                            ArabicDescription := Resource."Arabic Description";
                    if Type = Type::"Fixed Asset" then
                        if FixedAsset.Get("No.") then
                            ArabicDescription := FixedAsset."Arabic Description";
                    Clear(CheDescription);
                    if "DAT Description" <> '' then
                        CheDescription := "DAT Description"
                    else
                        CheDescription := Description;
                    // SNo += 1;
                    // if "Sales Invoice Line"."No." <> '' then ItemDetails := "Sales Invoice Line"."No." + "Sales Invoice Line".Description;
                    if "Sales Invoice Line"."No." <> '' then ItemDetails := "Sales Invoice Line".Description;
                    if "Tax Group Code" = '' then
                        Tax_Area_Code := "Tax Area Code"
                    else
                        Tax_Area_Code := "Tax Area Code" + '_' + "Tax Group Code";

                    if DocumentCurrency then begin
                        ConvertedUnitPrice := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Unit Price", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedUnitPrice := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedUnitPrice, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                        ConvertedLineDiscountAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Line Discount Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedLineDiscountAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedLineDiscountAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                        AmountIncVATLine := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line".Amount_Including_VAT, CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        AmountIncVATLine := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', AmountIncVATLine, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                        ConvertedLineAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Line Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedLineAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedLineAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));


                        Converted_VAT_Amount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."VAT Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        Converted_VAT_Amount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', Converted_VAT_Amount, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                    end else begin
                        ConvertedUnitPrice := "Sales Invoice Line"."Unit Price";
                        ConvertedLineDiscountAmount := "Sales Invoice Line"."Line Discount Amount";
                        AmountIncVATLine := "Sales Invoice Line".Amount_Including_VAT;
                        ConvertedLineAmount := "Sales Invoice Line"."Line Amount";
                        Converted_VAT_Amount := "Sales Invoice Line"."VAT Amount";
                    end;

                    if Print_In_USD_Currency then begin
                        ConvertedUnitPrice := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Unit Price", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedUnitPrice := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedUnitPrice, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));

                        ConvertedLineDiscountAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Line Discount Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedLineDiscountAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedLineDiscountAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));

                        AmountIncVATLine := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line".Amount_Including_VAT, CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        AmountIncVATLine := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', AmountIncVATLine, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));

                        ConvertedLineAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."Line Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        ConvertedLineAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedLineAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));


                        Converted_VAT_Amount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Line"."VAT Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                        Converted_VAT_Amount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', Converted_VAT_Amount, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                CQRImage: Codeunit "QR Image";
            begin
                Clear(CurrencyFactor);
                GenLedgerSetup.Get();
                if "Sales Invoice Header"."Currency Code" <> '' then begin
                    CurrencyCode := "Sales Invoice Header"."Currency Code";
                end
                else begin
                    CurrencyCode := GenLedgerSetup."LCY Code";
                end;
                if not DocumentCurrency then begin
                    GeneralLedgerSetup_LCY_Code := "Sales Invoice Header"."Currency Code";
                    CurrencyCode := "Sales Invoice Header"."Currency Code";
                    CurrencySymbol_Code := "Sales Invoice Header"."Currency Code";
                end else begin
                    CurrencyCode := "Sales Invoice Header"."Currency Code";
                    GeneralLedgerSetup_LCY_Code := GenLedgerSetup."LCY Code";
                    CurrencySymbol_Code := 'SAR';
                end;

                if Print_In_USD_Currency then begin
                    CurrencyCode := "Sales Invoice Header"."Currency Code";
                    GeneralLedgerSetup_LCY_Code := 'USD';
                    CurrencySymbol_Code := 'USD';
                end;

                if CurrencySymbol.Get("Sales Invoice Header"."Currency Code") then
                    "Sales Invoice Header".CalcFields("Amount Including VAT");
                RepcheckReport.InitTextVariable();
                if DocumentCurrency then
                    RepcheckReport.FormatNoText(NoText, "Amount Including VAT", 'SAR')
                else
                    RepcheckReport.FormatNoText(NoText, "Amount Including VAT", "Sales Invoice Header"."Currency Code");

                if Print_In_USD_Currency then
                    RepcheckReport.FormatNoText(NoText, "Amount Including VAT", 'USD');

                AmountInWordFinal2 := NoText[1];
                Clear(CustomerRec);
                if CustomerRec.Get("Sales Invoice Header"."Sell-to Customer No.") then begin
                    Clear(RecCountryRegion);
                    if RecCountryRegion.Get(CustomerRec."Country/Region Code") then begin

                    end;
                end;

                CustomerRec.Get("Sales Invoice Header"."Sell-to Customer No.");
                CQRImage.GenQRCode("Sales Invoice Header"."No.");
                if RecSalHeader.Get("Sales Invoice Header"."No.") then begin

                end;
                repCheck.InitTextVariable();

                Clear(AmountInWord);

                "Sales Invoice Header".CalcFields("Amount Including VAT");
                "Sales Invoice Header".CalcFields(Amount);
                if not DocumentCurrency then begin
                    DocumentCurrencyCode := "Sales Invoice Header"."Currency Code";
                    ConvertedTotalAmount := "Sales Invoice Header".Amount;
                    ConvertedDiscountAmount := "Sales Invoice Header"."Invoice Discount Amount";
                    ConvertedAmountIncludingVAT := "Sales Invoice Header"."Amount Including VAT";
                end else begin
                    DocumentCurrencyCode := 'SAR';
                    ConvertedTotalAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header".Amount, CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedTotalAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedTotalAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                    ConvertedDiscountAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header"."Invoice Discount Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedDiscountAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedDiscountAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));

                    ConvertedAmountIncludingVAT := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header"."Amount Including VAT", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedAmountIncludingVAT := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'SAR', ConvertedAmountIncludingVAT, CurrencyExchangeRate.GetCurrentCurrencyFactor('SAR'));
                end;

                if Print_In_USD_Currency then begin
                    DocumentCurrencyCode := 'USD';
                    ConvertedTotalAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header".Amount, CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedTotalAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedTotalAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));

                    ConvertedDiscountAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header"."Invoice Discount Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedDiscountAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedDiscountAmount, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));

                    ConvertedAmountIncludingVAT := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Invoice Header"."Currency Code", "Sales Invoice Header"."Amount Including VAT", CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code"));
                    ConvertedAmountIncludingVAT := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', ConvertedAmountIncludingVAT, CurrencyExchangeRate.GetCurrentCurrencyFactor('USD'));
                end;

                if "Sales Invoice Header"."Currency Code" <> '' then
                    repCheck.FormatNoText(AmountInWord, ABS("Sales Invoice Header"."Amount Including VAT"), "Sales Invoice Header"."Currency Code")

                else
                    repCheck.FormatNoText(AmountInWord, ABS("Sales Invoice Header"."Amount Including VAT"), CurrencyCode);

                if DocumentCurrency then
                    repCheck.FormatNoText(AmountInWord, ABS(ConvertedAmountIncludingVAT), 'SAR');

                if Print_In_USD_Currency then
                    repCheck.FormatNoText(AmountInWord, ABS(ConvertedAmountIncludingVAT), 'USD');

                clear(AmountInWordFinal);

                if AmountInWord[2] = '' then
                    AmountInWordFinal := AmountInWord[1]

                else
                    AmountInWordFinal := AmountInWord[1] + ', ' + AmountInWord[2];

                AmountInWordFinal := DelChr(AmountInWordFinal, '=', '*');

                if "Sales Invoice Header"."QR text" = '' then
                    QRText := CQRImage.GenQRCode("Sales Invoice Header"."No.")
                else
                    QRText := "Sales Invoice Header"."QR text";
                RecSalesInvHeader.Get("Sales Invoice Header"."No.");

                Clear(BankAccount_LCY);
                Clear(BankAccount_USD);
                "Sales Invoice Header".SetLoadFields("Currency Factor");
                if BankAccount_LCY.Get(RecCompanyInformation."Bank No(LCY)") then;
                if BankAccount_USD.Get(RecCompanyInformation."Bank No.(USD)") then;
                if "Sales Invoice Header"."Currency Code" = '' then begin
                    Clear(CurrencySymbol);
                    if CurrencySymbol.Get(GenLedgerSetup."LCY Code") then begin
                        CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(CurrencySymbol.Code);
                        CurrencyFactor := 1 / CurrencyFactor;
                    end
                end else
                    CurrencyFactor := 1 / "Sales Invoice Header"."Currency Factor";

                if Print_In_USD_Currency then begin
                    if "Sales Invoice Header"."Currency Code" <> '' then begin
                        CurrencyFactor2 := CurrencyExchangeRate.GetCurrentCurrencyFactor("Sales Invoice Header"."Currency Code");
                        CurrencyFactor2 := 1 / CurrencyFactor2;
                    end else begin
                        CurrencyFactor2 := CurrencyExchangeRate.GetCurrentCurrencyFactor(GenLedgerSetup."LCY Code");
                        CurrencyFactor2 := 1 / CurrencyFactor2;
                    end;

                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor('USD');
                    CurrencyFactor := 1 / CurrencyFactor;
                    CurrencyFactor := CurrencyFactor2 / CurrencyFactor;
                end;

                // if DocumentCurrency then begin
                //     CurrencyFactor := 1 / "Sales Invoice Header"."Currency Factor";

                //     // Clear(CurrencySymbol);
                //     // if CurrencySymbol.Get('SAR') then begin
                //     //     CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(CurrencySymbol.Code);
                //     //     CurrencyFactor := 1 / CurrencyFactor;
                //     // end;
                // end;

                if GeneralLedgerSetup_LCY_Code = CurrencyCode then
                    CurrencyFactor := 1;

                ZATCAEInvoiceIntLogs.Reset();
                ZATCAEInvoiceIntLogs.SetRange(Type, ZATCAEInvoiceIntLogs.Type::Sales);
                ZATCAEInvoiceIntLogs.SetRange("Document Type", ZATCAEInvoiceIntLogs."Document Type"::Invoice);
                ZATCAEInvoiceIntLogs.SetRange("Document No.", "Sales Invoice Header"."No.");
                ZATCAEInvoiceIntLogs.SetRange(Status, ZATCAEInvoiceIntLogs.Status::Success);
                if ZATCAEInvoiceIntLogs.FindFirst() then
                    ZATCAEInvoiceIntLogs_B2B := ZATCAEInvoiceIntLogs.B2B
                else
                    ZATCAEInvoiceIntLogs_B2B := true;

                Clear(CountryRegion);
                if CountryRegion.Get(CustomerRec."Country/Region Code") then;

                if ZATCAEInvoiceIntLogs_B2B then begin
                    ReportCaption_ENG := 'TAX INVOICE';
                    ReportCaption_Arabic := 'فاتورة ضريبية';
                    Customer_Name := CustomerRec.Name;
                    Address_1 := CustomerRec.Address;
                    Address_2 := CustomerRec."Address 2";
                    Customer_City := CustomerRec.City;
                    CustomerCountry := CountryRegion.Name;
                    Arabic_Name := CustomerRec."Arabic Name";
                    Arabic_Address := CustomerRec."Arabic Address";
                    Arabic_Address_2 := CustomerRec."Arabic Address 2";
                    Arabic_City := CustomerRec."Arabic City";
                    Arabic_Country := CustomerRec."Arabic Country";
                    Phone_No := CustomerRec."Phone No.";
                    E_Mail := CustomerRec."E-Mail";
                    PO_Box := CustomerRec."PO Box";
                    VAT_Registration_No := CustomerRec."VAT Registration No.";
                    CustomerCRID := '';
                end else begin
                    ReportCaption_ENG := 'SIMPLIFIED TAX INVOICE';
                    ReportCaption_Arabic := 'فاتورة ضريبية مبسطة';
                    Customer_Name := CustomerRec.Name;
                    Address_1 := '';
                    Address_2 := '';
                    Customer_City := '';
                    CustomerCountry := CountryRegion.Name;
                    Arabic_Name := CustomerRec."Arabic Name";
                    Arabic_Address := '';
                    Arabic_Address_2 := '';
                    Arabic_City := '';
                    Arabic_Country := CustomerRec."Arabic Country";
                    Phone_No := '';
                    E_Mail := '';
                    PO_Box := '';
                    VAT_Registration_No := '';
                    CustomerCRID := '';
                end;



            end;

            trigger OnPreDataItem()
            var
            begin
                SNo := 0;
                Clear(CurrencyCode);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(DocumentCurrency; DocumentCurrency)
                {
                    Caption = 'Print In SAR Currency';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Print In SAR Currency field.';
                }
                field(Print_In_USD_Currency; Print_In_USD_Currency)
                {
                    Caption = 'Print In USD Currency';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Print In USD Currency field.';
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        RecCompanyInformation.Get();
        RecCompanyInformation.CalcFields(Picture);

    end;

    trigger OnInitReport()
    var
        lrec: Record "Sales Invoice Header";
    begin
        lrec.Reset();
        lrec.SetRange("No.", "Sales Invoice Header"."No.");
    end;

    var
        GenLedgerSetup: Record "General Ledger Setup";
        RecSalesInvHeader: Record "Sales Invoice Header";
        CompanyInfo: Record "Company Information";
        BankAccount_LCY: Record "Bank Account";
        BankAccount_USD: Record "Bank Account";
        Customer: Record Customer;
        Item: Record Item;
        CurrencyFactor: Decimal;
        CurrencyFactor2: Decimal;
        QRText: Text;
        Resource: Record Resource;
        FixedAsset: Record "Fixed Asset";
        GLAccount: Record "G/L Account";
        CurrencyCode: Code[10];
        ZATCAEInvoiceIntLogs: Record "ZATCA E-Invoice Int. Logs";
        CurrencySymbol: Record Currency;
        AmountInWord: array[2] of Text[100];
        AmountInWordFinal: Text[200];
        repCheck: Report Check;
        RepcheckReport: Report Check;
        NoText: array[2] of Text[80];
        AmountInWordFinal2: Text[200];
        BankAccount: Record "Bank Account";
        RecCountryRegion: Record "Country/Region";
        CountryRegion: Record "Country/Region";
        RecSalHeader: Record "Sales Invoice Header";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        CustomerRec: Record Customer;
        RecCompanyInformation: Record "Company Information";
        ItemDetails: Text;
        DocumentCurrency: Boolean;
        SNo: Integer;
        ArabicDescription: Text;
        CheDescription: Text;
        Tax_Area_Code: Text[100];
        ConvertedUnitPrice: Decimal;
        ConvertedLineDiscountAmount: Decimal;
        ConvertedTotalAmount: Decimal;
        ConvertedDiscountAmount: Decimal;
        DocumentCurrencyCode: Code[20];
        ConvertedAmountIncludingVAT: Decimal;
        GeneralLedgerSetup_LCY_Code: Code[20];
        AmountIncVATLine: Decimal;
        ConvertedLineAmount: Decimal;
        CurrencySymbol_Code: Code[20];
        Converted_VAT_Amount: Decimal;
        ZATCAEInvoiceIntLogs_B2B: Boolean;
        Print_In_USD_Currency: Boolean;
        Customer_Name: Text[100];
        Address_1: Text[100];
        Address_2: Text[100];
        Customer_City: Text[30];
        CustomerCountry: Text[50];
        Arabic_Name: Text[100];
        Arabic_Address: Text[100];
        Arabic_Address_2: Text[50];
        Arabic_City: Text[30];
        Arabic_Country: Text[50];
        Phone_No: Text[30];
        E_Mail: Text[80];
        PO_Box: Code[2020];
        VAT_Registration_No: Text[20];
        CustomerCRID: Text[100];
        ReportCaption_ENG: Text[100];
        ReportCaption_Arabic: Text[100];
}