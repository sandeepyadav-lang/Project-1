report 50127 "Posted Sales Credit Memo - DAT"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Caption = 'Posted Sales Credit Memo - DAT';
    DefaultRenderingLayout = "Posted Sales Credit Memo - DAT.rdl";

    dataset
    {
        dataitem("Sales Cr.Memo Header"; "Sales Cr.Memo Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.", "Sell-to Customer No.";
            RequestFilterHeading = 'Posted Sales Credit Memo';
            column(ShowExchangeRate; ShowExchangeRate) { }
            column(CompanyPicture; CompanyInfo.Picture) { }
            column(CompanyInfo_Name; CompanyInfo.Name) { }
            column(CompanyInfo_Address; CompanyInfo.Address) { }
            Column(CompanyInfo_Address2; CompanyInfo."Address 2") { }
            column(CompanyPhoneNo; CompanyInfo."Phone No.") { }
            column(CompanyHomePage; CompanyInfo."Home Page") { }
            column(CompanyEMail; CompanyInfo."E-Mail") { }
            column(CompanyInfo_VAT_Reg_No; 'TRN:' + CompanyInfo."VAT Registration No.") { }
            column(Sell_to_Customer_Name; "Sell-to Customer Name") { }
            column(Sell_to_Address; "Sell-to Address") { }
            column(Sell_to_Address_2; "Sell-to Address 2") { }
            column(Sell_to_City; "Sell-to City") { }
            column(Sell_to_Post_Code; "Sell-to Post Code") { }
            column(Sell_to_County; "Sell-to County") { }
            column(Sell_to_Phone_No_; "Sell-to Phone No.") { }
            column(Sell_to_Contact; "Sell-to Contact") { }
            column(Sell_to_Country_Region_Code; "Sell-to Country/Region Code") { }
            column(Customer_VAT_Reg_No; 'TRN:' + Customer."VAT Registration No.") { }
            column(Header_No_; "No.") { }
            column(Document_Date; "Document Date") { }
            column(Booking_ID_Filter; "Booking ID Filter") { }
            column(Pax_Name; Pax_Name) { }
            column(Currency_Code; invoicecurrency) { }
            column(Salesperson_Code; "Salesperson Code") { }
            column(Agent_Reference; "Agent Reference") { }
            column(User_Created_Name; "User Created Name") { }
            column(BankAccount_LCY_Acccont_Name; BankAcccontName1) { }
            column(BankAccount_LCY_Account_No; BankAccountNo1) { }
            column(BankAccount_LCY_IBAN; IBAN1) { }
            column(BankAccount_LCY_Name; Name1) { }
            column(BankAccount_LCY_SWIFT_Code; SWIFTCode1) { }
            column(BankAccount_LCY_Address; Address1) { }
            column(BankAccount_USD_Acccont_Name; BankAcccontName2) { }
            column(BankAccount_USD_Account_No; BankAccountNo2) { }
            column(BankAccount_USD_IBAN; IBAN2) { }
            column(BankAccount_USD_Name; Name2) { }
            column(BankAccount_USD_SWIFT_Code; SWIFTCode2) { }
            column(BankAccount_USD_Address; Address2) { }
            column(GeneralLedgerSetup_LCY_Code; GeneralLedgerSetup."LCY Code") { }
            column(Currency_Factor; CurrencyFactor) { }

            dataitem("Sales Cr.Memo Line"; "Sales Cr.Memo Line")
            {
                DataItemLinkReference = "Sales Cr.Memo Header";
                DataItemLink = "Document No." = field("No.");
                DataItemTableView = sorting("Document No.", "Line No.");

                column(Document_No_; "Document No.") { }
                column(Description; Description) { }
                column(Check_In_Date; "Check In Date") { }
                column(Check_Out_Date; "Check Out Date") { }
                column(Tax_Area_Code; "Tax Area Code" + '_' + "Tax Group Code") { }
                column(VAT__; "VAT %") { }
                column(Quantity; Quantity) { }
                column(Unit_Price; UnitPrice) { }
                column(Line_Amount; LineAmount) { }
                column(VAT_Amount; VATAmount) { }
                column(Total_Amount; TotalAmount) { }
                column(AmountInWords; AmountInWords) { }
                column(GrandTotal; GrandTotal) { }
                trigger OnAfterGetRecord()
                begin
                    if ValueinUSD then begin
                        if "Sales Cr.Memo Header"."Currency Code" <> '' then begin
                            UnitPrice := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Cr.Memo Header"."Currency Code", "Sales Cr.Memo Line"."Unit Price", "Sales Cr.Memo Header"."Currency Factor");
                            UnitPrice := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', UnitPrice, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Line"."Posting Date", 'USD'));

                            LineAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Cr.Memo Header"."Currency Code", "Sales Cr.Memo Line"."Line Amount", "Sales Cr.Memo Header"."Currency Factor");
                            LineAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', LineAmount, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Header"."Posting Date", 'USD'));

                            if "Sales Cr.Memo Header"."Manual - Credit Memo" then
                                VATAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Cr.Memo Header"."Currency Code", (("Sales Cr.Memo Line"."Line Amount" * ("Sales Cr.Memo Line"."VAT %" / 100)) + GetVATDifference("Sales Cr.Memo Line")), "Sales Cr.Memo Header"."Currency Factor")
                            else
                                VATAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, "Sales Cr.Memo Header"."Currency Code", "Sales Cr.Memo Line"."VAT Amount", "Sales Cr.Memo Header"."Currency Factor");
                            VATAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', VATAmount, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Header"."Posting Date", 'USD'));
                            // VATAmount := ((VATAmount * "VAT %") / 100) + "VAT Difference";

                            TotalAmount := LineAmount + VATAmount;
                        end else begin
                            UnitPrice := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, GeneralLedgerSetup."LCY Code", "Sales Cr.Memo Line"."Unit Price", CurrencyExchangeRate.GetCurrentCurrencyFactor(GeneralLedgerSetup."LCY Code"));
                            UnitPrice := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', UnitPrice, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Header"."Posting Date", 'USD'));

                            LineAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, GeneralLedgerSetup."LCY Code", "Sales Cr.Memo Line"."Line Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor(GeneralLedgerSetup."LCY Code"));
                            LineAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', LineAmount, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Header"."Posting Date", 'USD'));

                            if "Sales Cr.Memo Header"."Manual - Credit Memo" then
                                VATAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, GeneralLedgerSetup."LCY Code", ("Sales Cr.Memo Line"."Line Amount" * (("Sales Cr.Memo Line"."VAT %" / 100)) + GetVATDifference("Sales Cr.Memo Line")), CurrencyExchangeRate.GetCurrentCurrencyFactor(GeneralLedgerSetup."LCY Code"))
                            else
                                VATAmount := CurrencyExchangeRate.ExchangeAmtFCYToLCY(Today, GeneralLedgerSetup."LCY Code", "Sales Cr.Memo Line"."VAT Amount", CurrencyExchangeRate.GetCurrentCurrencyFactor(GeneralLedgerSetup."LCY Code"));
                            VATAmount := CurrencyExchangeRate.ExchangeAmtLCYToFCY(Today, 'USD', VATAmount, CurrencyExchangeRate.exchangerate("Sales Cr.Memo Header"."Posting Date", 'USD'));
                            // VATAmount := ((VATAmount * "VAT %") / 100) + "VAT Difference";

                            TotalAmount := LineAmount + VATAmount;//((LineAmount * "VAT %") / 100);
                        end;
                    end else begin
                        UnitPrice := "Sales Cr.Memo Line"."Unit Price";
                        LineAmount := "Sales Cr.Memo Line"."Line Amount";

                        if "Sales Cr.Memo Header"."Manual - Credit Memo" then
                            VATAmount := (("Sales Cr.Memo Line"."Line Amount" * ("Sales Cr.Memo Line"."VAT %" / 100)) + GetVATDifference("Sales Cr.Memo Line"))
                        // VATAmount := ("Sales Cr.Memo Line"."Line Amount" * ("Sales Cr.Memo Line"."VAT %" / 100))
                        else
                            VATAmount := "Sales Cr.Memo Line"."VAT Amount";//((LineAmount * "VAT %") / 100) + "VAT Difference";

                        if "Sales Cr.Memo Header"."Manual - Credit Memo" then
                            TotalAmount := LineAmount + ((("Sales Cr.Memo Line"."Line Amount" * "Sales Cr.Memo Line"."VAT %") / 100) + GetVATDifference("Sales Cr.Memo Line"))
                        else
                            TotalAmount := LineAmount + "VAT Amount";//((LineAmount * "VAT %") / 100);
                    end;


                    GrandTotal += TotalAmount;
                    if ValueinUSD then begin
                        CheckReport.InitTextVariable();
                        CheckReport.FormatNoText(NoText, Round(GrandTotal, 0.01), 'USD');
                        AmountInWords := NoText[1] + NoText[2];
                    end else begin
                        if "Sales Cr.Memo Header"."Currency Code" <> '' then begin
                            CheckReport.InitTextVariable();
                            CheckReport.FormatNoText(NoText, Round(GrandTotal, 0.01), "Sales Cr.Memo Header"."Currency Code");
                            AmountInWords := NoText[1] + NoText[2];
                        end else begin
                            CheckReport.InitTextVariable();
                            CheckReport.FormatNoText(NoText, Round(GrandTotal, 0.01), GeneralLedgerSetup."LCY Code");
                            AmountInWords := NoText[1] + NoText[2];
                        end;
                    end;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                Clear(ExchangeRate);
                Clear(CompanyInfo);
                Clear(Customer);
                Clear(GeneralLedgerSetup);
                Clear(BankAccount_LCY);
                Clear(BankAccount_USD);
                Clear(TotalAmount);
                Clear(invoicecurrency);
                Clear(CurrencyFactor);
                Clear(UnitPrice);
                Clear(LineAmount);
                Clear(VATAmount);
                Clear(GrandTotal);

                CompanyInfo.SetAutoCalcFields(Picture);
                CompanyInfo.Get();
                GeneralLedgerSetup.Get();
                Customer.Get("Sell-to Customer No.");

                if ValueinUSD then begin
                    BankAccount_LCY.Get(CompanyInfo."Bank No.(USD)");
                    BankAccount_USD.Get(CompanyInfo."Bank No2(USD)");
                end else begin
                    BankAccount_LCY.Get(CompanyInfo."Bank No(LCY)");
                    BankAccount_USD.Get(CompanyInfo."Bank No2(LCY)");
                end;

                BankAcccontName1 := BankAccount_LCY."Bank Acccont Name";
                BankAcccontName2 := BankAccount_USD."Bank Acccont Name";
                BankAccountNo1 := BankAccount_LCY."Bank Account No.";
                BankAccountNo2 := BankAccount_USD."Bank Account No.";
                IBAN1 := BankAccount_LCY.IBAN;
                IBAN2 := BankAccount_USD.IBAN;
                Name1 := BankAccount_LCY.Name;
                Name2 := BankAccount_USD.Name;
                SWIFTCode1 := BankAccount_LCY."SWIFT Code";
                SWIFTCode2 := BankAccount_USD."SWIFT Code";

                if BankAccount_LCY.Address <> '' then
                    Address1 := BankAccount_LCY.Address;
                if BankAccount_LCY."Address 2" <> '' then
                    if Address1 <> '' then
                        Address1 := Address1 + ',' + BankAccount_LCY."Address 2"
                    else
                        Address1 := BankAccount_LCY."Address 2";
                if BankAccount_LCY.City <> '' then
                    if Address1 <> '' then
                        Address1 := Address1 + ',' + BankAccount_LCY.City
                    else
                        Address1 := BankAccount_LCY.City;
                if BankAccount_LCY."Country/Region Code" <> '' then
                    if Address1 <> '' then
                        Address1 := Address1 + ',' + BankAccount_LCY."Country/Region Code"
                    else
                        Address1 := BankAccount_LCY."Country/Region Code";

                if BankAccount_USD.Address <> '' then
                    Address2 := BankAccount_USD.Address;
                if BankAccount_USD."Address 2" <> '' then
                    if Address2 <> '' then
                        Address2 := Address2 + ',' + BankAccount_USD."Address 2"
                    else
                        Address2 := BankAccount_USD."Address 2";
                if BankAccount_USD.City <> '' then
                    if Address2 <> '' then
                        Address2 := Address2 + ',' + BankAccount_USD.City
                    else
                        Address2 := BankAccount_USD.City;
                if BankAccount_USD."Country/Region Code" <> '' then
                    if Address2 <> '' then
                        Address2 := Address2 + ',' + BankAccount_USD."Country/Region Code"
                    else
                        Address2 := BankAccount_USD."Country/Region Code";



                if "Sales Cr.Memo Header"."Currency Code" = '' then
                    invoicecurrency := GeneralLedgerSetup."LCY Code"
                else
                    invoicecurrency := "Sales Cr.Memo Header"."Currency Code";

                if "Sales Cr.Memo Header"."Currency Code" = '' then begin
                    Clear(Currency);
                    if Currency.Get(GeneralLedgerSetup."LCY Code") then begin
                        CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(Currency.Code);
                        CurrencyFactor := 1 / CurrencyFactor;
                    end
                end else
                    CurrencyFactor := 1 / "Sales Cr.Memo Header"."Currency Factor";

                if ValueinUSD then begin
                    invoicecurrency := 'USD';
                    Clear(Currency);
                    if Currency.Get('USD') then begin
                        CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(Currency.Code);
                        CurrencyFactor := 1 / CurrencyFactor;
                    end;
                end;
                Pax_Name := '';
                if "Sales Cr.Memo Header"."Pax Name" <> '' then
                    Pax_Name := "Sales Cr.Memo Header"."Pax Name"
                else begin
                    if ("Sales Cr.Memo Header"."Travel Box") Then begin
                        if "Sales Cr.Memo Header"."Booking ID Filter" <> '' then begin
                            StagingTable.Reset();
                            StagingTable.SetRange(BOOKING_ID, "Sales Cr.Memo Header"."Booking ID Filter");
                            if StagingTable.FindSet() then
                                repeat
                                    GPostCode.Reset();
                                    GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
                                    IF GPostCode.FindFirst() then
                                        IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then
                                            Pax_Name := StagingTable.PAXNAM;
                                until StagingTable.Next() = 0;
                        end;
                    end;
                    if ("Sales Cr.Memo Header"."Techno Heaven") Then begin
                        if "Sales Cr.Memo Header"."Booking ID Filter" <> '' then begin
                            StagingTechnoHeaven.Reset();
                            StagingTechnoHeaven.SetRange(BOOKING_ID, "Sales Cr.Memo Header"."Booking ID Filter");
                            if StagingTechnoHeaven.FindSet() then
                                repeat
                                    GPostCode.Reset();
                                    GPostCode.SetRange("Branch Code", StagingTechnoHeaven."Branch Code");
                                    IF GPostCode.FindFirst() then
                                        IF StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then
                                            Pax_Name := StagingTechnoHeaven.PAXNAM;
                                until StagingTechnoHeaven.Next() = 0;
                        end;
                    end;
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(ValueinUSD; ValueinUSD)
                    {
                        Caption = 'Value in USD';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the Value in USD field.';
                    }
                    field(ShowExchangeRate; ShowExchangeRate)
                    {
                        Caption = 'Show Exchange Rate';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the Show Exchange Rate field.';
                    }
                }
            }
        }
    }

    rendering
    {
        layout("Posted Sales Credit Memo - DAT.rdl")
        {
            Type = RDLC;
            LayoutFile = './Src/Report/Custom Reports/Layouts/Posted Sales Credit Memo - DAT.rdl';
        }
    }
    var
        CompanyInfo: Record "Company Information";
        RespCenter: Record "Responsibility Center";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Customer: Record Customer;
        BankAccount_LCY: Record "Bank Account";
        BankAccount_USD: Record "Bank Account";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        Currency: Record Currency;
        FormatAddr: Codeunit "Format Address";
        ValueinUSD: Boolean;
        ExchangeRate: Decimal;
        TotalAmount: Decimal;
        AmountInWords: Text;
        invoicecurrency: Code[20];
        CurrencyFactor: Decimal;
        CheckReport: Report Check;
        NoText: array[2] of Text[80];
        UnitPrice: Decimal;
        LineAmount: Decimal;
        VATAmount: Decimal;
        GrandTotal: Decimal;
        Pax_Name: Text[50];
        ShowExchangeRate: Boolean;
        GPostCode: Record "Post Code";
        StagingTable: Record "Staging Table";
        StagingTechnoHeaven: Record "Staging Techno Heaven";

        BankAcccontName1: Text[100];
        BankAcccontName2: Text[100];
        BankAccountNo1: Text[30];
        BankAccountNo2: Text[30];
        IBAN1: Code[50];
        IBAN2: Code[50];
        Name1: Text[100];
        Name2: Text[100];
        SWIFTCode1: Code[20];
        SWIFTCode2: Code[20];
        Address1: Text[1000];
        Address2: Text[1000];

    local procedure GetVATDifference(Rec_SalesCrMemoLine: Record "Sales Cr.Memo Line"): Decimal
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        TotalLineAmount: Decimal;
        TotalVATDifference: Decimal;
    begin
        TotalLineAmount := 0;
        TotalVATDifference := 0;

        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", Rec_SalesCrMemoLine."Document No.");
        SalesCrMemoLine.SetRange("VAT Prod. Posting Group", Rec_SalesCrMemoLine."VAT Prod. Posting Group");
        if SalesCrMemoLine.FindSet() then
            repeat
                TotalLineAmount += SalesCrMemoLine."Line Amount";
                TotalVATDifference += SalesCrMemoLine."VAT Difference";
            until SalesCrMemoLine.Next() = 0;

        if Rec_SalesCrMemoLine."Line Amount" <> 0 then
            exit(((Rec_SalesCrMemoLine."Line Amount" / TotalLineAmount) * TotalVATDifference))
        else
            exit(0);
    end;
}