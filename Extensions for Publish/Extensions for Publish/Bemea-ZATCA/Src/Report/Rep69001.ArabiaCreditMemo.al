report 69001 "Arabia Credit Memo"
{
    Caption = 'DAT Arabia Credit Note';
    UsageCategory = Administration;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = '.\src\Layouts\SalesCreditNote2.rdl';
    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            RequestFilterFields = "No.";
            column(AmountInWordFinalCurr; AmountInWordFinal)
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
            column(Your_Reference; "Your Reference")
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
            column(CurrencyCode; "Currency Code")
            {

            }

            column(Salesperson_Code; "Salesperson Code")
            {

            }
            column(CustomerName; "Sell-to Customer Name")
            {

            }
            column(CustomerAddress; CustomerRec.Address)
            {

            }
            column(CustomerAddress_2; CustomerRec."Address 2")
            {

            }
            column(CustomerCity; CustomerRec.City)
            {

            }
            column(CustomerCounty; RecCountryRegion.Name)
            {

            }
            column(CustomerEmail; CustomerRec."E-Mail")
            {

            }
            column(CustomerPhone_No; CustomerRec."Phone No.")
            {

            }
            column(CustomerPO; CustomerRec."Post Code")
            {

            }
            // column(SalesOrderNo; "Order No.")
            // {

            // }
            column(Payment_Terms_Code; "Payment Terms Code")
            {

            }
            column(Sell_to_Phone_No_; "Sell-to Phone No.")
            {

            }


            column(Sell_to_Address_2; "Sell-to Address 2")
            {

            }
            column(CustomerVatNo; CustomerRec."VAT Registration No.")
            {

            }
            column(Bill_to_Customer_No_; "Bill-to Customer No.")
            {

            }
            column(Sell_to_E_Mail; "Sell-to E-Mail")
            {

            }

            column(Media_QR_Image; RecSalCrHeader."QR Image")
            {

            }
            column(CustomerArbName; '')
            {

            }
            column(CustomerArbAddress; '')
            {

            }
            column(CustomerArbAddress2; '')
            {

            }
            column(CustomerArbCity; '')
            {

            }
            column(CustomerArbCountry; '')
            {

            }

            column(CustomerCRID; '')
            {

            }
            column(AmountIncludingVAT; "Sales Cr.Memo Header"."Amount Including VAT")
            {

            }
            column(TotalAmount; "Sales Cr.Memo Header".Amount)
            {

            }
            column(DiscountAmount; "Sales Cr.Memo Header"."Invoice Discount Amount")
            {

            }
            column(CurrencySymbol; CurrencyCode)
            {

            }
            column(QRText; QRText)
            {
            }

            dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
            {

                DataItemLink = "Document No." = FIELD("No.");
                DataItemLinkReference = "Sales Cr.Memo Header";

                column(Arabic_Description; item."Arabic Description")
                {

                }
                column(Description; CheDescription)
                {

                }
                column(SNo; SNo)
                {

                }
                // column(Media_QR_Image; "Sales Invoice Header"."Media QR Image")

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
                column(Unit_Price; "Unit Price")
                {

                }
                column(Line_Discount_Amount; "Line Discount Amount")
                {

                }

                column(VAT__; "VAT %")
                {

                }
                column(AmountIncVATLine; "Sales Cr.Memo Line"."Amount Including VAT")
                {

                }
                column(TotalLineAmount; "Sales Cr.Memo Line".Amount)
                {

                }




                trigger OnAfterGetRecord()
                var

                begin
                    // If Item.Get("No.") then;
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
                    // if "Sales Invoice Line"."No." <> '' then ItemDetails := "Sales Invoice Line".Description + "Sales Invoice Line"."Arabic Description";
                    if "Sales Cr.Memo Line"."No." <> '' then ItemDetails := "Sales Cr.Memo Line".Description;
                end;

            }

            trigger OnAfterGetRecord()
            var
                CQRImage: Codeunit "SalCreditNote QR Image";

            begin
                if "Sales Cr.Memo Header"."Currency Code" <> '' then begin
                    CurrencyCode := "Sales Cr.Memo Header"."Currency Code";
                end
                else begin
                    GenLedgerSetup.Get();
                    CurrencyCode := GenLedgerSetup."LCY Code";
                end;

                if CurrencySymbol.Get("Sales Cr.Memo Header"."Currency Code") then
                    "Sales Cr.Memo Header".CalcFields("Amount Including VAT");
                RepcheckReport.InitTextVariable();
                RepcheckReport.FormatNoText(NoText, "Amount Including VAT", "Sales Cr.Memo Header"."Currency Code");
                AmountInWordFinal2 := NoText[1];

                Clear(CustomerRec);
                if CustomerRec.Get("Sales Cr.Memo Header"."Sell-to Customer No.") then begin
                    Clear(RecCountryRegion);
                    if RecCountryRegion.Get(CustomerRec."Country/Region Code") then begin

                    end;
                end;

                CQRImage.GenQRCode("Sales Cr.Memo Header"."No.");
                if RecSalCrHeader.Get("Sales Cr.Memo Header"."No.") then begin

                end;
                repCheck.InitTextVariable();

                Clear(AmountInWord);

                "Sales Cr.Memo Header".CalcFields("Amount Including VAT");

                if "Sales Cr.Memo Header"."Currency Code" <> '' then
                    repCheck.FormatNoText(AmountInWord, ABS("Sales Cr.Memo Header"."Amount Including VAT"), "Sales Cr.Memo Header"."Currency Code")

                else
                    repCheck.FormatNoText(AmountInWord, ABS("Sales Cr.Memo Header"."Amount Including VAT"), CurrencyCode);

                clear(AmountInWordFinal);

                if AmountInWord[2] = '' then
                    AmountInWordFinal := AmountInWord[1]

                else
                    AmountInWordFinal := AmountInWord[1] + ', ' + AmountInWord[2];

                AmountInWordFinal := DelChr(AmountInWordFinal, '=', '*');
                if "Sales Cr.Memo Header"."QR text" = '' then
                    QRText := creditnoteQr.GenQRCode("Sales Cr.Memo Header"."No.")
                else
                    QRText := "Sales Cr.Memo Header"."QR text";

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

            }
        }
    }
    trigger OnPreReport()
    var


    begin

        RecCompanyInformation.Get();
        RecCompanyInformation.CalcFields(Picture);
    end;

    trigger OnInitReport()
    var
        lrec: Record "Sales Cr.Memo Header";


    begin

        lrec.Reset();
        lrec.SetRange("No.", "Sales Cr.Memo Header"."No.");

    end;

    trigger OnPostReport()
    var

    begin

    end;

    var
        GenLedgerSetup: Record "General Ledger Setup";
        creditnoteQr: Codeunit "SalCreditNote QR Image";
        Resource: Record Resource;
        FixedAsset: Record "Fixed Asset";
        GLAccount: Record "G/L Account";
        CurrencyCode: Code[10];
        Item: Record Item;
        Currency: Record Currency;
        CurrencySymbol: Record Currency;
        QRText: Text;
        AmountInWord: array[2] of Text[100];
        AmountInWordFinal: Text[200];
        repCheck: Report Check;
        RepcheckReport: Report Check;
        CheDescription: Text;
        NoText: array[2] of Text[80];
        AmountInWordFinal2: Text[200];
        RecCountryRegion: Record "Country/Region";
        RecSalCrHeader: Record "Sales Cr.Memo Header";
        CustomerRec: Record Customer;
        RecCompanyInformation: Record "Company Information";
        ItemDetails: Text;
        SNo: Integer;
        ArabicDescription: Text;
}