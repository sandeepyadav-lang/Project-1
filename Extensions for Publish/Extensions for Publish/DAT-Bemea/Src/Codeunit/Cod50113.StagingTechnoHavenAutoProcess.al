codeunit 50113 "StagingTechnoHaven-AutoProcess"
{
    TableNo = "Staging Techno Heaven";

    trigger OnRun()
    var
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        JobQueueAutoProcess: Codeunit "Job Queue - Auto Process";
        PurchOrdNo: Code[50];
    begin
        ClearLastError();

        if Rec.Sucess then
            exit;

        StagingTechnoHeaven := Rec;

        if IsGblManual then
            CheckCorrectCompany(Rec);

        Rec.Reset();
        if Rec.Get(StagingTechnoHeaven.ENTRY_ID, StagingTechnoHeaven."Business Entity", StagingTechnoHeaven."LINE_NO.") then;
        GPostCode.Reset();
        GPostCode.SetRange("Branch Code", Rec."Branch Code");
        if GPostCode.FindFirst() then
            GPostCode.TestField("Data Source(Techno Haven)");

        CompanyInformation.Get();
        if Rec."Booked Under Company" <> CompanyName then
            Error('This records should be process from company : %1', Rec."Booked Under Company");

        if Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV' then
            if CreateAndPostSalesOrder(Rec) then
            ;


        if Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV' then begin
            if Rec."Purchase Cost incl all Taxes" < 0 then
                Error('The Purchase Cost Incl all taxes Value must be positive');
            PurchOrdNo := CreatePurchaseOrder(Rec);
            if PurchOrdNo <> '' then
            ;
        end;

        if Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR' then
            if CreateAndPostSalesCrdMemo(Rec) then
            ;

        if Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR' then begin
            if Rec."Purchase Cost incl all Taxes" > 0 then
                Error('The Purchase Cost Incl all taxes Value must be negative');
            PurchOrdNo := CreatePurchaseCrdMemo(Rec);
            if PurchOrdNo <> '' then;
        end;

        if not ((Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV') or
          (Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') or
          (Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR') or
          (Rec.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR')) then
            Error('Invalid DATA_SOURCE');
    end;

    var
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        SalesHdr: Record "Sales Header";
        SalesLine: Record "Sales Line";
        SalesRecSetup: Record "Sales & Receivables Setup";
        DefTemp: Record "Deferral Template";
        CompanyInformation: Record "Company Information";
        GPostCode: Record "Post Code";
        LblBoo: Boolean;
        boolflag: Boolean;
        IsGblManual: Boolean;
        IntLineNo: Integer;
        intcount: Integer;
        cntLen: Integer;
        Position: Integer;
        Str: Text[150];
        txtdesc: Text[150];
        TestString: Code[150];
        SubString: Code[10];
        SubString1: Code[10];

    local procedure CreateAndPostSalesOrder(StagingTechnoHeaven: Record "Staging Techno Heaven"): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        Customer: Record Customer;
        Currency_Lrec: Record Currency;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        Item: Record Item;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        NoSeriesManagement: Codeunit "No. Series";
        CurrencyFactor: Decimal;
        OriginalSalesPrice: Decimal;
        CalculatedAmt: Decimal;
        TaxAmt: Decimal;
        VatDiff: Decimal;
        UpdatedSalesPrice: Decimal;
    begin
        ClearLastError();

        SalesReceivablesSetup.Get();
        StagingTechnoHeaven.TestField(SRVTYPCOD);
        StagingTechnoHeaven.TestField(SRVDSTCIT);
        StagingTechnoHeaven.TestField(SRVDTFRM);
        StagingTechnoHeaven.TestField(TRX_DATE);

        boolflag := false;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_INV');
        if StagingTechnoHeaven2.FindSet() then
            repeat
                txtdesc := StagingTechnoHeaven2.SRVTYPCODDSC;
                cntLen := StrLen(txtdesc);
                Position := (cntLen - 55);
                if Position > 0 then begin
                    Str := CopyStr(txtdesc, (Position + 1), 55);
                    if (StagingTechnoHeaven2.SRVTYPCOD = 'GEN') and (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := true;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            until StagingTechnoHeaven2.Next() = 0;

        SalesHdr.Init();
        SalesHdr.Validate("Document Type", SalesHdr."Document Type"::Invoice);
        SalesHdr.Validate("No.", NoSeriesManagement.GetNextNo(SalesReceivablesSetup."Invoice Nos.", Today, true));
        SalesHdr.Validate("Sell-to Customer No.", StagingTechnoHeaven.CUSTOMER_NO);
        SalesHdr.Validate("Order Date", StagingTechnoHeaven.TRX_DATE);

        // DD_24_07_2025 
        SalesHdr.Validate("Techno Heaven", true);
        SalesHdr.Validate("Travel Box", false);
        // DD_24_07_2025

        GeneralLedgerSetup.Get();
        if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 2) < Date2DMY(StagingTechnoHeaven.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
            if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                    if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                    else
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                end else
                    SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
            end else
                SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
        end else
            if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) < Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
                if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                    if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                        if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                        ELSE
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                    end else
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                end else
                    SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
            end else
                if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 2) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
                    if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                        if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                            if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                                SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                            else
                                SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                        end else
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                    end else
                        SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
                end else
                    SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);

        SalesHdr.Validate("Currency Code", GeneralLedgerSetup."LCY Code");
        // DD - Commented - START
        // SalesHdr.Validate("Salesperson Code", StagingTechnoHeaven.SALESPERSON_CODE);
        SalesHdr."Salesperson Code" := StagingTechnoHeaven.SALESPERSON_CODE;
        // DD - Commented - END
        SalesHdr.Validate("External Document No.", StagingTechnoHeaven.TRANSACTION_ID);
        SalesHdr.Validate("Your Reference", StagingTechnoHeaven.DATA_SOURCE);
        SalesHdr.Validate("Requested Delivery Date", StagingTechnoHeaven.SRVDTFRM);
        SalesHdr.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven, SalesHdr."Dimension Set ID"));
        SalesHdr.Validate("Pax Name", CopyStr(StagingTechnoHeaven.PAXNAM, 1, 50));

        Clear(Customer);
        Customer.Get(SalesHdr."Sell-to Customer No.");
        SalesHdr.Validate("Tax Area Code", StagingTechnoHeaven.SRVDSTCIT);
        SalesHdr.Validate(TRX_Date, StagingTechnoHeaven.TRX_DATE);
        SalesHdr.Validate(SRVDTFRM, StagingTechnoHeaven.SRVDTFRM);
        SalesHdr.Validate("Agent Reference", StagingTechnoHeaven."User Defined 2_SL");
        SalesHdr.Validate("Booking ID Filter", StagingTechnoHeaven.BOOKING_ID);
        SalesHdr."Voucher No Filter" := StagingTechnoHeaven."Voucher Number";
        SalesHdr.Validate("Posting Description", CopyStr(('Inv-' + StagingTechnoHeaven.BOOKING_ID + '-' + StagingTechnoHeaven.PAXNAM), 1, 50));
        SalesHdr.Insert(true);
        LblBoo := true;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '=%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_INV');
        if StagingTechnoHeaven2.FindSet() then
            repeat
                StagingTechnoHeaven2.Validate("Sales Price incl all Taxes", 0.01);
                StagingTechnoHeaven2.Modify();
            until StagingTechnoHeaven2.Next() = 0;


        GeneralLedgerSetup.Get();

        OriginalSalesPrice := 0;
        UpdatedSalesPrice := 0;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_INV');
        if StagingTechnoHeaven2.FindFirst() then
            repeat

                //DAT002 >>
                OriginalSalesPrice := StagingTechnoHeaven2."Sales Price incl all Taxes";
                if GeneralLedgerSetup."LCY Code" <> StagingTechnoHeaven2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StagingTechnoHeaven2.CURRENCY_CODE_SH);
                    UpdatedSalesPrice := StagingTechnoHeaven2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                if UpdatedSalesPrice <> 0 then
                    StagingTechnoHeaven2."Sales Price incl all Taxes" := UpdatedSalesPrice;
                StagingTechnoHeaven2.TestField(SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDSTCIT);
                Clear(Item);
                Clear(txtdesc);
                Clear(cntLen);
                Clear(Position);
                Clear(Str);
                Item.Get(StagingTechnoHeaven2.SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDTFRM);
                StagingTechnoHeaven2.TestField(TRX_DATE);

                SalesLine.Init();
                SalesLine.SetHideValidationDialog(true);
                SalesLine.Validate("Document Type", SalesLine."Document Type"::Invoice);
                SalesLine.Validate("Document No.", SalesHdr."No.");
                SalesLine.Validate("Line No.", StagingTechnoHeaven2.ORIG_SYSTEM_REF_LINE_ID);
                SalesLine.Validate(Type, SalesLine.Type::Item);
                SalesLine.Validate("No.", StagingTechnoHeaven2.SRVTYPCOD);
                SalesLine.Validate(Description, CopyStr(StagingTechnoHeaven2.SRVTYPCODDSC, 1, 50));

                // DD_24_07_2025 
                SalesLine.Validate("Techno Heaven", true);
                SalesLine.Validate("Travel Box", false);
                // DD_24_07_2025

                SalesLine.Validate(Quantity, StagingTechnoHeaven2.Quantity);
                SalesLine.TestField(Quantity);


                SalesLine.PAXCNT := StagingTechnoHeaven2.PAXCNT;
                SalesLine.NO_OF_ADULT := StagingTechnoHeaven2.NO_OF_ADULT;
                SalesLine.NO_OF_CHILD := StagingTechnoHeaven2.NO_OF_CHILD;
                SalesLine.NO_OF_INFANT := StagingTechnoHeaven2.NO_OF_INFANT;
                SalesLine.NO_OF_NIGHTS := StagingTechnoHeaven2.NO_OF_NIGHTS;
                SalesLine.NO_OF_ROOMS := StagingTechnoHeaven2.NO_OF_ROOMS;
                SalesLine."Stag Entry_ID" := StagingTechnoHeaven2.ENTRY_ID;
                SalesLine.BookingRef_ID := StagingTechnoHeaven2.BOOKING_ID;
                //BEGNIYAZ
                SalesLine.TRX_Date := StagingTechnoHeaven2.TRX_DATE;
                SalesLine.SRVDTFRM := StagingTechnoHeaven2.SRVDTFRM;
                SalesLine."Agent Reference" := StagingTechnoHeaven2."User Defined 2_SL";
                SalesLine."Voucher No Filter" := StagingTechnoHeaven2."Voucher Number";
                SalesLine."Check In Date" := StagingTechnoHeaven2.UPDDT;
                SalesLine."Check Out Date" := StagingTechnoHeaven2.PSTDT;
                SalesLine.Validate("Tax Area Code", StagingTechnoHeaven2.SRVDSTCIT);
                //BEGNIYAZ
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StagingTechnoHeaven2.CURRENCY_CODE_SH);
                if CurrencyExchangeRate.FindLast() then;
                CalculatedAmt := 0;
                case SalesLine."VAT Calculation Based" of
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StagingTechnoHeaven2."Sales Price incl all Taxes" / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine.Validate("Unit Price", ((SalesLine."Fixed Amount VAT" + CalculatedAmt)));
                            SalesLine.Validate("VAT Difference", -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        if (SalesLine."Base Percentage" = 0) and (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine.VALIDATE("Unit Price", ((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity));
                            // SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)- SalesLine."Amount Including VAT"));//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));
                            // SalesLine.VALIDATE(VAT_Difference, (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));

                            SalesLine.VALIDATE("VAT Difference", ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            SalesLine.VALIDATE(VAT_Difference, ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021

                        end else
                            if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                SalesLine.Validate("Unit Price",
                                (StagingTechnoHeaven2."Sales Price incl all Taxes" - ((StagingTechnoHeaven2."Sales Price incl all Taxes" / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                                (((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") - ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" *
                                CurrencyExchangeRate."Relational Exch. Rate Amount") /
                                (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity);
                                // SalesLine.Validate("VAT Difference", (StagingTechnoHeaven2."Sales Price incl all Taxes" - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)));
                                SalesLine.VALIDATE("VAT Difference", ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                                SalesLine.VALIDATE(VAT_Difference, ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            end else
                                if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                else
                                    if (SalesLine."Base Percentage" = 0) and (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine.Validate("Unit Price", (StagingTechnoHeaven2."Sales Price incl all Taxes" / SalesLine.Quantity));

                    SalesLine."VAT Calculation Based"::Straight:
                        if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine.Validate("Unit Price", (StagingTechnoHeaven2."Sales Price incl all Taxes" / SalesLine.Quantity) - ((StagingTechnoHeaven2."Sales Price incl all Taxes" / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage"));
                end;
                SalesLine.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven2, SalesLine."Dimension Set ID"));

                if (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 2) > Date2DMY(StagingTechnoHeaven2.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven2.TRX_DATE, 3)) then begin
                    GeneralLedgerSetup.Get();
                    GeneralLedgerSetup.TestField("Default Deferral Code");
                    SalesLine.Validate("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                end else
                    if (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 3) > Date2DMY(StagingTechnoHeaven2.TRX_DATE, 3)) then begin
                        GeneralLedgerSetup.Get();
                        GeneralLedgerSetup.TestField("Default Deferral Code");
                        SalesLine.Validate("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                    end;
                SalesLine."User Defined 1" := StagingTechnoHeaven2."User Defined 1_SL";
                SalesLine."User Defined 2" := StagingTechnoHeaven2."User Defined 2_SL";
                SalesLine."User Defined 3" := StagingTechnoHeaven2."User Defined 3_SL";
                SalesLine."User Defined 4" := StagingTechnoHeaven2."User Defined 4_SL";

                SalesLine."Amount Including VAT" := SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100) + SalesLine."VAT Difference");
                SalesLine.Insert(true);
            until StagingTechnoHeaven2.Next() = 0;
        Codeunit.Run(Codeunit::"Sales-Post", SalesHdr);
        if (GetLastErrorText = '') and (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTechnoHeaven);

        if GetLastErrorText <> '' then
            exit(false);

        exit(true);

    end;

    procedure CreatePurchaseOrder(StagingTechnoHeaven: Record "Staging Techno Heaven"): Code[50]
    var
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        DimensionValue: Record "Dimension Value";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        VATPostingSetup: Record "VAT Posting Setup";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        NoSeriesManagement: Codeunit "No. Series";
        CustomisedPurchPost: Codeunit "Customised Purch. - Post";
        CurrencyFactor: Decimal;
        CalculatedAmt: Decimal;
        OriginalSalesPrice: Decimal;
        UpdatedSalesPrice: Decimal;
    begin


        StagingTechnoHeaven.TestField(SRVTYPCOD);
        StagingTechnoHeaven.TestField(SRVDSTCIT);
        StagingTechnoHeaven.TestField(SRVDTFRM);
        StagingTechnoHeaven.TestField(TRX_DATE);

        boolflag := FALSE;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");//DAT002
        StagingTechnoHeaven2.SetRange(Sucess, FALSE);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AP_INV');
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                txtdesc := StagingTechnoHeaven2.SRVTYPCODDSC;
                cntLen := StrLen(txtdesc);
                Position := (cntLen - 55);
                if Position > 0 then begin
                    Str := CopyStr(txtdesc, (Position + 1), 55);
                    if (StagingTechnoHeaven2.SRVTYPCOD = 'GEN') and (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := true;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            until StagingTechnoHeaven2.Next() = 0;

        PurchasesPayablesSetup.Get();
        PurchaseHeaderStaging.Init();
        PurchaseHeaderStaging."Document Type" := PurchaseHeaderStaging."Document Type"::Order;
        PurchaseHeaderStaging."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Staging Purchase Order No.", Today, true);
        PurchaseHeaderStaging.Validate("Buy-from Vendor No.", StagingTechnoHeaven.SUPCOD);

        // DD_24_07_2025 
        PurchaseHeaderStaging.Validate("Techno Heaven", true);
        PurchaseHeaderStaging.Validate("Travel Box", false);
        // DD_24_07_2025

        GeneralLedgerSetup.Get();
        if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
            if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                    PurchaseHeaderStaging.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                else
                    PurchaseHeaderStaging.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
            end else
                PurchaseHeaderStaging.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
        end else
            PurchaseHeaderStaging.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");

        PurchaseHeaderStaging.Validate("Order Date", PurchaseHeaderStaging."Posting Date");
        PurchaseHeaderStaging.Validate("Due Date", StagingTechnoHeaven.DUE_DATE);
        PurchaseHeaderStaging.Validate("Currency Code", GeneralLedgerSetup."LCY Code");
        PurchaseHeaderStaging.Validate("Vendor Invoice No.", StagingTechnoHeaven.TRANSACTION_ID);
        PurchaseHeaderStaging.Validate("Your Reference", StagingTechnoHeaven.DATA_SOURCE);
        PurchaseHeaderStaging.Validate("Requested Receipt Date", StagingTechnoHeaven.SRVDTFRM);
        PurchaseHeaderStaging.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven, PurchaseHeaderStaging."Dimension Set ID"));
        PurchaseHeaderStaging.Validate("Pax Name", CopyStr(StagingTechnoHeaven.PAXNAM, 1, 50));
        //BEGNIYAZ
        PurchaseHeaderStaging.Validate("Tax Area Code", StagingTechnoHeaven.SRVDSTCIT);
        PurchaseHeaderStaging.Validate(TRX_Date, StagingTechnoHeaven.TRX_DATE);
        PurchaseHeaderStaging.Validate(SRVDTFRM, StagingTechnoHeaven.SRVDTFRM);
        PurchaseHeaderStaging.Validate("Agent Reference", StagingTechnoHeaven."User Defined 2_SL");
        PurchaseHeaderStaging.Validate("Booking ID Filter", StagingTechnoHeaven.BOOKING_ID);
        PurchaseHeaderStaging.Validate("Voucher No Filter", StagingTechnoHeaven."Voucher Number");

        PurchaseHeaderStaging.Insert(true);

        OriginalSalesPrice := 0;
        UpdatedSalesPrice := 0;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AP_INV');
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                OriginalSalesPrice := StagingTechnoHeaven2."Purchase Cost incl all Taxes";
                if GeneralLedgerSetup."LCY Code" <> StagingTechnoHeaven2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StagingTechnoHeaven2.CURRENCY_CODE_SH);
                    UpdatedSalesPrice := StagingTechnoHeaven2."Purchase Cost incl all Taxes" / CurrencyFactor;
                end;
                if UpdatedSalesPrice <> 0 then
                    StagingTechnoHeaven2."Purchase Cost incl all Taxes" := UpdatedSalesPrice;
                StagingTechnoHeaven2.TestField(SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDSTCIT);
                Clear(Item);
                Item.Get(StagingTechnoHeaven2.SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDTFRM);
                StagingTechnoHeaven2.TestField(TRX_DATE);

                PurchaseLineStaging.Init();
                PurchaseLineStaging."Document No." := PurchaseHeaderStaging."No.";
                PurchaseLineStaging."Document Type" := PurchaseHeaderStaging."Document Type";
                PurchaseLineStaging."Line No." := StagingTechnoHeaven2.ORIG_SYSTEM_REF_LINE_ID;
                PurchaseLineStaging.Validate(Type, PurchaseLineStaging.Type::Item);
                PurchaseLineStaging.Validate("No.", StagingTechnoHeaven2.SRVTYPCOD);
                PurchaseLineStaging.Validate(Description, COPYSTR(StagingTechnoHeaven2.SRVTYPCODDSC, 1, 50));
                PurchaseLineStaging.Validate(Quantity, StagingTechnoHeaven2.Quantity);
                PurchaseLineStaging.Validate("Staging Amount", StagingTechnoHeaven2."Purchase Cost incl all Taxes");
                PurchaseLineStaging.TestField(Quantity);

                // DD_24_07_2025 
                PurchaseLineStaging.Validate("Techno Heaven", true);
                PurchaseLineStaging.Validate("Travel Box", false);
                // DD_24_07_2025

                PurchaseLineStaging."Stag Entry_ID" := StagingTechnoHeaven2.ENTRY_ID;
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StagingTechnoHeaven2.CURRENCY_CODE_SH);
                if CurrencyExchangeRate.FindLast() then;
                VATPostingSetup.Reset();
                VATPostingSetup.SetRange("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
                VATPostingSetup.SetRange("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
                if VATPostingSetup.FindFirst() then
                    PurchaseLineStaging."Customised VAT %" := VATPostingSetup."VAT %";
                PurchaseLineStaging.Validate("VAT Bus. Posting Group", '');
                PurchaseLineStaging.Validate("VAT Prod. Posting Group", '');
                CalculatedAmt := 0;
                case PurchaseLineStaging."VAT Calculation Based" of
                    PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity) - PurchaseLineStaging."Fixed Amount VAT") / ((100 + PurchaseLineStaging."Customised VAT %") / 100);
                            PurchaseLineStaging.Validate("Direct Unit Cost", ((PurchaseLineStaging."Fixed Amount VAT" + CalculatedAmt)));
                            PurchaseLineStaging.Validate("Customised Tax Amount", ((CalculatedAmt * PurchaseLineStaging."Customised VAT %") / 100) * PurchaseLineStaging.Quantity);
                        end;
                    PurchaseLineStaging."VAT Calculation Based"::Percentage:
                        if (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.Validate("Direct Unit Cost", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        end else
                            if (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.Validate("Direct Unit Cost", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" - (StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            end else
                                if (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                else
                                    if (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");

                    PurchaseLineStaging."VAT Calculation Based"::" ":
                        PurchaseLineStaging.Validate("Direct Unit Cost", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));


                    PurchaseLineStaging."VAT Calculation Based"::Straight:
                        if (PurchaseLineStaging."Base Percentage" = 0) and (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.Validate("Direct Unit Cost", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        end else
                            if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.Validate("Direct Unit Cost", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" - (StagingTechnoHeaven2."Purchase Cost incl all Taxes" / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            end else
                                if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                else
                                    if (PurchaseLineStaging."Base Percentage" = 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");

                //BEGNIYAZ 23March2019
                end;
                PurchaseLineStaging.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven2, PurchaseLineStaging."Dimension Set ID"));
                PurchaseLineStaging.BookingRef_ID := StagingTechnoHeaven2.BOOKING_ID;
                //BEGNIYAZ
                PurchaseLineStaging.Validate(TRX_Date, StagingTechnoHeaven2.TRX_DATE);
                PurchaseLineStaging.Validate(SRVDTFRM, StagingTechnoHeaven2.SRVDTFRM);
                PurchaseLineStaging.Validate("Agent Reference", StagingTechnoHeaven2."User Defined 2_SL");
                PurchaseLineStaging.Validate("Voucher No Filter", StagingTechnoHeaven2."Voucher Number");
                PurchaseLineStaging.Validate("Check In Date", StagingTechnoHeaven2.UPDDT);
                PurchaseLineStaging.Validate("Check Out Date", StagingTechnoHeaven2.PSTDT);
                PurchaseLineStaging.Validate("Amt. Deferred Not Invoiced", PurchaseLineStaging."Line Amount");
                PurchaseLineStaging.Validate(PurchaseLineStaging."Total Tax Deferred", PurchaseLineStaging."Customised Tax Amount");
                PurchaseLineStaging.Insert(true);
            until StagingTechnoHeaven2.Next() = 0;
        CustomisedPurchPost.Run(PurchaseHeaderStaging);
        if (GetLastErrorText = '') and (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTechnoHeaven);
        exit(PurchaseHeaderStaging."No.");

    end;

    local procedure GetNewDimensionID(var StagingTechnoHeaven: Record "Staging Techno Heaven"; OldDimID: Integer): Integer
    var
        DimensionValue: Record "Dimension Value";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        DimensionSetEntry: Record "Dimension Set Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        DimensionManagement: Codeunit DimensionManagement;
        Int: Integer;
        TempDimensionCode: Code[20];
    begin
        GeneralLedgerSetup.Get();

        TempDimensionSetEntry.Reset();
        TempDimensionSetEntry.DeleteAll();
        DimensionSetEntry.Reset();
        DimensionSetEntry.SetRange("Dimension Set ID", OldDimID);
        if DimensionSetEntry.FindFirst() then
            repeat
                TempDimensionSetEntry.Init();
                TempDimensionSetEntry.TransferFields(DimensionSetEntry);
                TempDimensionSetEntry.Insert();
            until DimensionSetEntry.Next() = 0;

        Clear(Int);
        Clear(TempDimensionCode);
        REPEAT

            case Int of
                0:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Salesperson Code";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven.SALESPERSON_CODE) then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven.SALESPERSON_CODE);
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven.SALESPERSON_CODE);
                        end;
                    end;
                1:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Branch Code";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Branch Code") then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven."Branch Code");
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Branch Code");
                        end;
                    end;
                2:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Department Code";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Department Code") then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven."Department Code");
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Department Code");
                        end;
                    end;
                3:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Booking ID";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven.BOOKING_ID) then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven.BOOKING_ID);
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven.BOOKING_ID);
                        end;
                    end;
                4:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Media Code";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Media Code") then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven."Media Code");
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Media Code");
                        end;
                    end;
                5:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Voucher No";
                        if not DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Voucher Number") then begin
                            DimensionValue.Init();
                            DimensionValue.Validate("Dimension Code", TempDimensionCode);
                            DimensionValue.Validate(Code, StagingTechnoHeaven."Voucher Number");
                            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            Clear(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagingTechnoHeaven."Voucher Number");
                        end;
                    end;
            end;

            TempDimensionSetEntry.Reset();
            TempDimensionSetEntry.SetRange("Dimension Code", DimensionValue."Dimension Code");
            if TempDimensionSetEntry.FindFirst() then begin
                TempDimensionSetEntry.Validate("Dimension Value Code", DimensionValue.Code);
                TempDimensionSetEntry.Modify();
            end else begin
                TempDimensionSetEntry.Init();
                TempDimensionSetEntry.Validate("Dimension Code", DimensionValue."Dimension Code");
                TempDimensionSetEntry.Validate("Dimension Value Code", DimensionValue.Code);
                TempDimensionSetEntry."Dimension Value ID" := DimensionValue."Dimension Value ID";
                TempDimensionSetEntry.Insert();
            end;

            Int += 1;
        until Int = 6;

        TempDimensionSetEntry.Reset();

        exit(DimensionManagement.GetDimensionSetID(TempDimensionSetEntry));
    end;

    local procedure CreateAndPostSalesCrdMemo(StagingTechnoHeaven: Record "Staging Techno Heaven"): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        Item: Record Item;
        NoSeriesManagement: Codeunit "No. Series";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        CalculatedAmt: Decimal;
        UpdatedSalesPrice: Decimal;
    begin
        ClearLastError();
        SalesReceivablesSetup.Get();
        StagingTechnoHeaven.TestField(SRVTYPCOD);
        StagingTechnoHeaven.TestField(SRVDSTCIT);
        StagingTechnoHeaven.TestField(SRVDTFRM);
        StagingTechnoHeaven.TestField(TRX_DATE);

        boolflag := FALSE;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_CR');
        if StagingTechnoHeaven2.FindSet() then
            repeat
                txtdesc := StagingTechnoHeaven2.SRVTYPCODDSC;
                cntLen := StrLen(txtdesc);
                Position := (cntLen - 55);
                if Position > 0 then begin
                    Str := CopyStr(txtdesc, (Position + 1), 55);
                    if (StagingTechnoHeaven2.SRVTYPCOD = 'GEN') and (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := true;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            until StagingTechnoHeaven2.Next() = 0;

        SalesHdr.Init();
        SalesHdr.Validate("Document Type", SalesHdr."Document Type"::"Credit Memo");
        SalesHdr.Validate("No.", NoSeriesManagement.GetNextNo(SalesReceivablesSetup."Credit Memo Nos.", Today, true));
        SalesHdr.Validate("Sell-to Customer No.", StagingTechnoHeaven.CUSTOMER_NO);
        SalesHdr.Validate("Order Date", StagingTechnoHeaven.TRX_DATE);

        // DD_24_07_2025 
        SalesHdr.Validate("Techno Heaven", true);
        SalesHdr.Validate("Travel Box", false);
        // DD_24_07_2025

        GeneralLedgerSetup.Get();
        if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 2) < Date2DMY(StagingTechnoHeaven.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
            if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                    if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                    else
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                end else
                    SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
            end else
                SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
        end else
            if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) < Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
                if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                    if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                        if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                        else
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                    end else
                        SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                end else
                    SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
            end else
                if (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 2) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven.TRX_DATE, 3)) then begin
                    if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                        if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                            if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                                SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                            else
                                SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);
                        end else
                            SalesHdr.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                    end else
                        SalesHdr.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
                end else
                    SalesHdr.Validate("Posting Date", StagingTechnoHeaven.TRX_DATE);

        SalesHdr.Validate("Currency Code", GeneralLedgerSetup."LCY Code");
        SalesHdr."Salesperson Code" := StagingTechnoHeaven.SALESPERSON_CODE;
        SalesHdr.Validate("External Document No.", StagingTechnoHeaven.TRANSACTION_ID);
        SalesHdr.Validate("Your Reference", StagingTechnoHeaven.DATA_SOURCE);
        SalesHdr.Validate("Requested Delivery Date", StagingTechnoHeaven.SRVDTFRM);
        SalesHdr.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven, SalesHdr."Dimension Set ID"));
        SalesHdr.Validate("Pax Name", CopyStr(StagingTechnoHeaven.PAXNAM, 1, 50));
        //BEGNIYAZ
        SalesHdr.Validate("Tax Area Code", StagingTechnoHeaven.SRVDSTCIT);
        SalesHdr.Validate(TRX_Date, StagingTechnoHeaven.TRX_DATE);
        SalesHdr.Validate(SRVDTFRM, StagingTechnoHeaven.SRVDTFRM);
        SalesHdr.Validate("Agent Reference", StagingTechnoHeaven."User Defined 2_SL");
        SalesHdr.Validate("Booking ID Filter", StagingTechnoHeaven.BOOKING_ID);
        SalesHdr.Validate("Voucher No Filter", StagingTechnoHeaven."Voucher Number");
        SalesHdr.Validate("Posting Description", CopyStr(('CN-' + StagingTechnoHeaven.BOOKING_ID + '-' + StagingTechnoHeaven.PAXNAM), 1, 50));
        SalesHdr.Insert(true);
        LblBoo := true;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '=%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_CR');
        if StagingTechnoHeaven2.FindSet() then
            repeat
                StagingTechnoHeaven2.Validate("Sales Price incl all Taxes", 0.01);
                StagingTechnoHeaven2.Modify();
            until StagingTechnoHeaven2.Next() = 0;


        UpdatedSalesPrice := 0;
        OriginalSalesPrice := 0;

        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_CR');
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                OriginalSalesPrice := StagingTechnoHeaven2."Sales Price incl all Taxes";
                if GeneralLedgerSetup."LCY Code" <> StagingTechnoHeaven2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StagingTechnoHeaven2.CURRENCY_CODE_SH);
                    UpdatedSalesPrice := StagingTechnoHeaven2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                if UpdatedSalesPrice <> 0 then
                    StagingTechnoHeaven2."Sales Price incl all Taxes" := UpdatedSalesPrice;
                StagingTechnoHeaven2.TestField(SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDSTCIT);
                Clear(Item);
                Item.Get(StagingTechnoHeaven2.SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDTFRM);
                StagingTechnoHeaven2.TestField(TRX_DATE);
                SalesLine.Init();
                SalesLine.SetHideValidationDialog(true);
                SalesLine.Validate("Document Type", SalesLine."Document Type"::"Credit Memo");
                SalesLine.Validate("Document No.", SalesHdr."No.");
                SalesLine.Validate("Line No.", StagingTechnoHeaven2.ORIG_SYSTEM_REF_LINE_ID);
                SalesLine.Validate(Type, SalesLine.Type::Item);
                SalesLine.Validate("No.", StagingTechnoHeaven2.SRVTYPCOD);
                SalesLine.Validate(Description, COPYSTR(StagingTechnoHeaven2.SRVTYPCODDSC, 1, 50));
                SalesLine.Validate(Quantity, StagingTechnoHeaven2.Quantity);
                SalesLine.Validate("Tax Area Code", StagingTechnoHeaven2.SRVDSTCIT);

                // DD_24_07_2025 
                SalesLine.Validate("Techno Heaven", true);
                SalesLine.Validate("Travel Box", false);
                // DD_24_07_2025

                SalesLine."Stag Entry_ID" := StagingTechnoHeaven2.ENTRY_ID;
                CalculatedAmt := 0;
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StagingTechnoHeaven2.CURRENCY_CODE_SH);
                if CurrencyExchangeRate.FindLast() then;
                case SalesLine."VAT Calculation Based" of
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine.Validate("Unit Price", ((SalesLine."Fixed Amount VAT" + CalculatedAmt)));
                            SalesLine.Validate("VAT Difference", -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);
                            SalesLine.Validate(VAT_Difference, -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        if (SalesLine."Base Percentage" = 0) and (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine.Validate("Unit Price", ((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity));
                            // SalesLine.Validate("VAT Difference", ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");
                            // SalesLine.Validate(VAT_Difference, ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");

                            SalesLine.Validate("VAT Difference", ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount");
                            SalesLine.Validate(VAT_Difference, ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount");
                        end else
                            if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                SalesLine.Validate("Unit Price",
                              ((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) - (((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                              ((((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") -
                              (((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) /
                              (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity);
                                SalesLine.Validate("VAT Difference", ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");
                                SalesLine.Validate(VAT_Difference, ((Round(StagingTechnoHeaven2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");
                            end else
                                if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                else
                                    if (SalesLine."Base Percentage" = 0) and (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine.Validate("Unit Price", ((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity));
                    SalesLine."VAT Calculation Based"::Straight:
                        if (SalesLine."Base Percentage" <> 0) and (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine.Validate("Unit Price", (StagingTechnoHeaven2."Sales Price incl all Taxes" * -1 / SalesLine.Quantity) - ((StagingTechnoHeaven2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage");
                //BEGNIYAZ
                end;
                SalesLine.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven2, SalesLine."Dimension Set ID"));

                if (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 2) > Date2DMY(StagingTechnoHeaven2.TRX_DATE, 2)) and (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 3) = Date2DMY(StagingTechnoHeaven2.TRX_DATE, 3)) then begin
                    GeneralLedgerSetup.Get();
                    GeneralLedgerSetup.TestField("Default Deferral Code");
                    SalesLine.Validate("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                end else
                    if (Date2DMY(StagingTechnoHeaven2.SRVDTFRM, 3) > Date2DMY(StagingTechnoHeaven2.TRX_DATE, 3)) then begin
                        GeneralLedgerSetup.Get();
                        GeneralLedgerSetup.TestField("Default Deferral Code");
                        SalesLine.Validate("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                    end;
                SalesLine."User Defined 1" := StagingTechnoHeaven2."User Defined 1_SL";
                SalesLine."User Defined 2" := StagingTechnoHeaven2."User Defined 2_SL";
                SalesLine."User Defined 3" := StagingTechnoHeaven2."User Defined 3_SL";
                SalesLine."User Defined 4" := StagingTechnoHeaven2."User Defined 4_SL";
                SalesLine.BookingRef_ID := StagingTechnoHeaven2.BOOKING_ID;
                //BEGNIYAZ
                SalesLine.TRX_Date := StagingTechnoHeaven2.TRX_DATE;
                SalesLine.SRVDTFRM := StagingTechnoHeaven2.SRVDTFRM;
                SalesLine."Agent Reference" := StagingTechnoHeaven2."User Defined 2_SL";
                SalesLine."Voucher No Filter" := StagingTechnoHeaven2."Voucher Number";
                SalesLine."Check In Date" := StagingTechnoHeaven2.UPDDT;
                SalesLine."Check Out Date" := StagingTechnoHeaven2.PSTDT;
                SalesLine."VAT Amount" := Round((Salesline."Line Amount" * (SalesLine."VAT %" / 100)) + SalesLine.VAT_Difference, 0.0001);
                SalesLine.Amount_Including_VAT := SalesLine."Line Amount" + SalesLine."VAT Amount";
                if SalesLine.Insert() then
                    LblBoo := true
                else
                    LblBoo := false;
            until StagingTechnoHeaven2.Next() = 0;
        Codeunit.Run(Codeunit::"Sales-Post", SalesHdr);
        if (GetLastErrorText = '') and (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTechnoHeaven);
        if GetLastErrorText <> '' then
            exit(false);
        exit(true);
    end;

    procedure CreatePurchaseCrdMemo(StagingTechnoHeaven: Record "Staging Techno Heaven"): Code[50]
    var
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        DimensionValue: Record "Dimension Value";
        VATPostingSetup: Record "VAT Posting Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        CustomisedPurchPost: Codeunit "Customised Purch. - Post";
        NoSeriesManagement: Codeunit "No. Series";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        UpdatedSalesPrice: Decimal;
        CalculatedAmt: Decimal;
    begin

        StagingTechnoHeaven.TestField(SRVTYPCOD);
        StagingTechnoHeaven.TestField(SRVDSTCIT);
        StagingTechnoHeaven.TestField(SRVDTFRM);
        StagingTechnoHeaven.TestField(TRX_DATE);
        boolflag := FALSE;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AP_CR');
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                txtdesc := StagingTechnoHeaven2.SRVTYPCODDSC;
                cntLen := StrLen(txtdesc);
                Position := (cntLen - 55);
                if Position > 0 then begin
                    Str := CopyStr(txtdesc, (Position + 1), 55);
                    if (StagingTechnoHeaven2.SRVTYPCOD = 'GEN') and (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := true;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            until StagingTechnoHeaven2.Next() = 0;


        PurchasesPayablesSetup.Get();
        PurchaseHeaderStaging.Init();
        PurchaseHeaderStaging."Document Type" := PurchaseHeaderStaging."Document Type"::"Credit Memo";
        PurchaseHeaderStaging."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Staging Purchase Order No.", Today, true);
        PurchaseHeaderStaging.Validate("Buy-from Vendor No.", StagingTechnoHeaven.SUPCOD);

        // DD_24_07_2025 
        PurchaseHeaderStaging.Validate("Techno Heaven", true);
        PurchaseHeaderStaging.Validate("Travel Box", false);
        // DD_24_07_2025

        GeneralLedgerSetup.Get();
        if (StagingTechnoHeaven.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
            if GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                if StagingTechnoHeaven.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                    PurchaseHeaderStaging.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
                else
                    PurchaseHeaderStaging.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
            end else
                PurchaseHeaderStaging.Validate("Posting Date", StagingTechnoHeaven.SRVDTFRM)
        end else
            PurchaseHeaderStaging.Validate("Posting Date", GeneralLedgerSetup."Allow Posting From");
        PurchaseHeaderStaging.Validate("Order Date", PurchaseHeaderStaging."Posting Date");
        PurchaseHeaderStaging.Validate("Due Date", StagingTechnoHeaven.DUE_DATE);
        PurchaseHeaderStaging.Validate("Currency Code", GeneralLedgerSetup."LCY Code");
        PurchaseHeaderStaging.Validate("Vendor Invoice No.", StagingTechnoHeaven.TRANSACTION_ID);
        PurchaseHeaderStaging.Validate("Your Reference", StagingTechnoHeaven.DATA_SOURCE);
        PurchaseHeaderStaging.Validate("Requested Receipt Date", StagingTechnoHeaven.SRVDTFRM);
        PurchaseHeaderStaging.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven, PurchaseHeaderStaging."Dimension Set ID"));
        PurchaseHeaderStaging.Validate("Pax Name", CopyStr(StagingTechnoHeaven.PAXNAM, 1, 50));
        //BEGNIYAZ
        PurchaseHeaderStaging.Validate("Tax Area Code", StagingTechnoHeaven.SRVDSTCIT);
        PurchaseHeaderStaging.Validate(TRX_Date, StagingTechnoHeaven.TRX_DATE);
        PurchaseHeaderStaging.Validate(SRVDTFRM, StagingTechnoHeaven.SRVDTFRM);
        PurchaseHeaderStaging.Validate("Agent Reference", StagingTechnoHeaven."User Defined 2_SL");
        PurchaseHeaderStaging.Validate("Booking ID Filter", StagingTechnoHeaven.BOOKING_ID);
        PurchaseHeaderStaging.Validate("Voucher No Filter", StagingTechnoHeaven."Voucher Number");
        PurchaseHeaderStaging.Insert(true);
        OriginalSalesPrice := 0;
        UpdatedSalesPrice := 0;
        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AP_CR');
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                OriginalSalesPrice := StagingTechnoHeaven2."Purchase Cost incl all Taxes";
                if GeneralLedgerSetup."LCY Code" <> StagingTechnoHeaven2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StagingTechnoHeaven2.CURRENCY_CODE_SH);
                    UpdatedSalesPrice := StagingTechnoHeaven2."Purchase Cost incl all Taxes" / CurrencyFactor;
                end;
                if UpdatedSalesPrice <> 0 then
                    StagingTechnoHeaven2."Purchase Cost incl all Taxes" := UpdatedSalesPrice;
                StagingTechnoHeaven2.TestField(SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDSTCIT);
                Clear(Item);
                Item.Get(StagingTechnoHeaven2.SRVTYPCOD);
                StagingTechnoHeaven2.TestField(SRVDTFRM);
                StagingTechnoHeaven2.TestField(TRX_DATE);
                PurchaseLineStaging.Init();
                PurchaseLineStaging."Document No." := PurchaseHeaderStaging."No.";
                PurchaseLineStaging."Document Type" := PurchaseHeaderStaging."Document Type";
                PurchaseLineStaging."Line No." := StagingTechnoHeaven2.ORIG_SYSTEM_REF_LINE_ID;
                PurchaseLineStaging.Validate(Type, PurchaseLineStaging.Type::Item);
                PurchaseLineStaging.Validate("No.", StagingTechnoHeaven2.SRVTYPCOD);
                PurchaseLineStaging.Validate(Description, CopyStr(StagingTechnoHeaven2.SRVTYPCODDSC, 1, 50));

                // DD_24_07_2025 
                PurchaseLineStaging.Validate("Techno Heaven", true);
                PurchaseLineStaging.Validate("Travel Box", false);
                // DD_24_07_2025

                VATPostingSetup.Reset();
                VATPostingSetup.SetRange("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
                VATPostingSetup.SetRange("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
                if VATPostingSetup.FindFirst() then
                    PurchaseLineStaging."Customised VAT %" := VATPostingSetup."VAT %";
                PurchaseLineStaging.Validate("VAT Bus. Posting Group", '');
                PurchaseLineStaging.Validate("VAT Prod. Posting Group", '');
                PurchaseLineStaging.Validate(Quantity, StagingTechnoHeaven2.Quantity);
                PurchaseLineStaging."Stag Entry_ID" := StagingTechnoHeaven2.ENTRY_ID;
                PurchaseLineStaging.Validate("Staging Amount", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1));
                CalculatedAmt := 0;
                PurchaseLineStaging.TestField(Quantity);
                case PurchaseLineStaging."VAT Calculation Based" of
                    PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity) - PurchaseLineStaging."Fixed Amount VAT") / ((100 + PurchaseLineStaging."Customised VAT %") / 100);
                            PurchaseLineStaging.Validate("Direct Unit Cost", ((PurchaseLineStaging."Fixed Amount VAT" + CalculatedAmt)));
                            PurchaseLineStaging.Validate("Customised Tax Amount", ((CalculatedAmt * PurchaseLineStaging."Customised VAT %") / 100) * PurchaseLineStaging.Quantity);
                        end;
                    PurchaseLineStaging."VAT Calculation Based"::Percentage:
                        if (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.Validate("Direct Unit Cost", ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        end else
                            if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.Validate("Direct Unit Cost", ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) - ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            end else
                                if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                else
                                    if (PurchaseLineStaging."Base Percentage" = 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");
                    PurchaseLineStaging."VAT Calculation Based"::" ":
                        PurchaseLineStaging.Validate("Direct Unit Cost", ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));

                    PurchaseLineStaging."VAT Calculation Based"::Straight:
                        if (PurchaseLineStaging."Base Percentage" = 0) and (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.Validate("Direct Unit Cost", ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        end else
                            if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.Validate("Direct Unit Cost", ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) - ((StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.Validate("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            end else
                                if (PurchaseLineStaging."Base Percentage" <> 0) and (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                else
                                    if (PurchaseLineStaging."Base Percentage" = 0) and (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");
                end;

                PurchaseLineStaging.Validate("Staging Amount", (StagingTechnoHeaven2."Purchase Cost incl all Taxes" * -1));
                PurchaseLineStaging.Validate("Dimension Set ID", GetNewDimensionID(StagingTechnoHeaven2, PurchaseLineStaging."Dimension Set ID"));
                PurchaseLineStaging.BookingRef_ID := StagingTechnoHeaven2.BOOKING_ID;
                PurchaseLineStaging.Validate(TRX_Date, StagingTechnoHeaven2.TRX_DATE);
                PurchaseLineStaging.Validate(SRVDTFRM, StagingTechnoHeaven2.SRVDTFRM);
                PurchaseLineStaging.Validate("Agent Reference", StagingTechnoHeaven2."User Defined 2_SL");
                PurchaseLineStaging.Validate("Voucher No Filter", StagingTechnoHeaven2."Voucher Number");
                PurchaseLineStaging.Validate("Check In Date", StagingTechnoHeaven2.UPDDT);
                PurchaseLineStaging.Validate("Check Out Date", StagingTechnoHeaven2.PSTDT);
                PurchaseLineStaging.Validate("Amt. Deferred Not Invoiced", PurchaseLineStaging."Line Amount");
                PurchaseLineStaging.Validate(PurchaseLineStaging."Total Tax Deferred", PurchaseLineStaging."Customised Tax Amount");
                PurchaseLineStaging.Insert(true);
            until StagingTechnoHeaven2.Next() = 0;
        CustomisedPurchPost.Run(PurchaseHeaderStaging);
        if (GetLastErrorText = '') and (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTechnoHeaven);
        exit(PurchaseHeaderStaging."No.");
    end;

    procedure SetManual(IsManual: Boolean)
    begin
        IsGblManual := IsManual;
    end;

    local procedure UpdatePostedDocumentNoManual(StagingTechnoHeaven: Record "Staging Techno Heaven")
    var
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
    begin
        StagingTechnoHeaven2.Reset();
        if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV') OR (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR') then begin
            StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
            StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
        end else
            if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') or (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then begin
                StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
                StagingTechnoHeaven2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
            end else
                exit;
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        //DAT002 >>
        if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') or (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then
            StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number")
        else
            //DAT002 <<
            StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        //StageRec2.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetRange(DATA_SOURCE, StagingTechnoHeaven.DATA_SOURCE);
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                if StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV' then begin
                    SalesInvoiceLine.Reset();
                    SalesInvoiceLine.SetCurrentKey("Document No.");
                    SalesInvoiceLine.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                    if SalesInvoiceLine.FindLast() then
                        StagingTechnoHeaven2."Posted Document No." := SalesInvoiceLine."Document No.";
                    StagingTechnoHeaven2.ErrorDesc := '';
                    StagingTechnoHeaven2.Sucess := true;
                end;
                if StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR' then begin
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SetCurrentKey("Document No.");
                    SalesCrMemoLine.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                    if SalesCrMemoLine.FindLast() then
                        StagingTechnoHeaven2."Posted Document No." := SalesCrMemoLine."Document No.";
                    StagingTechnoHeaven2.ErrorDesc := '';
                    StagingTechnoHeaven2.Sucess := true;
                end;
                if (StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') or (StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then begin
                    PurchaseLineStaging.Reset();
                    PurchaseLineStaging.SetCurrentKey("Document No.");
                    PurchaseLineStaging.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                    if PurchaseLineStaging.FindLast() then
                        StagingTechnoHeaven2."Posted Document No." := PurchaseLineStaging."Document No.";
                    StagingTechnoHeaven2.ErrorDesc := '';
                    StagingTechnoHeaven2.Sucess := true;
                end;
                StagingTechnoHeaven2.Modify();
            until StagingTechnoHeaven2.Next() = 0;
        Message('Posted');
    end;

    procedure CheckCorrectCompany(StagingTechnoHeaven: Record "Staging Techno Heaven")
    var
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        Company: Record Company;
        PostCode: Record "Post Code";
        StagingTechnoHeaven3: Record "Staging Techno Heaven";
        BranchCode: Code[30];
        CityCode: Code[30];
        MismatchBranch: Boolean;
        MisMatchCity: Boolean;
        MatchedAllCompany: Boolean;
        IsFirstRecord: Boolean;
        FoundBookedBooingID: Boolean;
        BranchCompanyName: Text;
        CityCompanyName: Text;
        PrevCityCOmpanyName: Text;
    begin
        Clear(BranchCode);
        Clear(CityCode);
        Clear(MismatchBranch);
        Clear(MisMatchCity);
        Clear(BranchCompanyName);
        Clear(CityCompanyName);

        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        StagingTechnoHeaven2.SetFilter("Booked Under Company", '%1', '');
        if StagingTechnoHeaven2.FindFirst() then begin
            BranchCode := StagingTechnoHeaven2."Branch Code";
            CityCode := StagingTechnoHeaven2.SRVDSTCIT;
            repeat
                if BranchCode <> StagingTechnoHeaven2."Branch Code" then
                    MismatchBranch := true;
                if CityCode <> StagingTechnoHeaven2.SRVDSTCIT then
                    MisMatchCity := true;

                BranchCode := StagingTechnoHeaven2."Branch Code";
                CityCode := StagingTechnoHeaven2.SRVDSTCIT;
            until StagingTechnoHeaven2.Next() = 0;
        end;
        if (MismatchBranch = false) and (MisMatchCity = true) then begin
            PostCode.Reset();
            PostCode.SetRange("Branch Code", BranchCode);
            if PostCode.FindFirst() then begin
                StagingTechnoHeaven2.Reset();
                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                StagingTechnoHeaven2.SetRange(Sucess, false);
                StagingTechnoHeaven2.SETFILTER("Booked Under Company", '%1', '');
                StagingTechnoHeaven2.MODIFYALL("Booked Under Company", PostCode."Company Name");
            end;
        end;
        if (MismatchBranch = false) and (MisMatchCity = false) then begin
            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            if PostCode.FindFirst() then begin
                StagingTechnoHeaven2.Reset();
                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                StagingTechnoHeaven2.SetRange(Sucess, false);
                StagingTechnoHeaven2.SetFilter("Booked Under Company", '%1', '');
                StagingTechnoHeaven2.ModifyAll("Booked Under Company", PostCode."Company Name");
            end;
        end;
        if (MismatchBranch = false) and (MisMatchCity = false) then begin
            PostCode.Reset();
            PostCode.SetRange("Branch Code", BranchCode);
            if PostCode.FindFirst() then
                BranchCompanyName := PostCode."Company Name";

            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            if PostCode.FindFirst() then
                CityCompanyName := PostCode."Company Name";

            if BranchCompanyName <> CityCompanyName then begin
                StagingTechnoHeaven2.Reset();
                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                StagingTechnoHeaven2.SetRange(Sucess, false);
                StagingTechnoHeaven2.SetFilter("Booked Under Company", '%1', '');
                StagingTechnoHeaven2.ModifyAll("Booked Under Company", CityCompanyName);
            end else begin
                StagingTechnoHeaven2.Reset();
                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                StagingTechnoHeaven2.SetRange(Sucess, false);
                StagingTechnoHeaven2.SetFilter("Booked Under Company", '%1', '');
                StagingTechnoHeaven2.ModifyAll("Booked Under Company", BranchCompanyName);
            end;
        end;

        StagingTechnoHeaven2.Reset();
        StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
        StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
        StagingTechnoHeaven2.SetRange(Sucess, false);
        if StagingTechnoHeaven2.FindFirst() then
            repeat
                FoundBookedBooingID := false;
                StagingTechnoHeaven3.Reset();
                StagingTechnoHeaven3.SetFilter(BOOKING_ID, StagingTechnoHeaven2.BOOKING_ID);
                StagingTechnoHeaven2.SetFilter("Booked Under Company", '<>%1', '');
                if StagingTechnoHeaven3.FindFirst() then
                    if (StagingTechnoHeaven3.ENTRY_ID <> StagingTechnoHeaven2.ENTRY_ID) then begin
                        if StagingTechnoHeaven2."Booked Under Company" <> StagingTechnoHeaven3."Booked Under Company" then
                            FoundBookedBooingID := true;
                        StagingTechnoHeaven2."Booked Under Company" := StagingTechnoHeaven3."Booked Under Company";
                        StagingTechnoHeaven2.Modify();
                    end;
            until StagingTechnoHeaven2.Next() = 0;

        if MismatchBranch = false and MisMatchCity = true then begin
            StagingTechnoHeaven2.Reset();
            StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
            StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
            StagingTechnoHeaven2.SetRange(Sucess, false);
            if StagingTechnoHeaven2.FindFirst() then begin
                IsFirstRecord := true;
                MatchedAllCompany := true;
                repeat
                    PostCode.Reset();
                    PostCode.SetRange(Code, StagingTechnoHeaven2.SRVDSTCIT);
                    if PostCode.FindFirst() then
                        CityCompanyName := PostCode."Company Name";
                    if not IsFirstRecord then begin
                        if CityCompanyName <> PrevCityCOmpanyName then
                            MatchedAllCompany := false;
                    end;

                    PostCode.Reset();
                    PostCode.SetRange(Code, StagingTechnoHeaven2.SRVDSTCIT);
                    if PostCode.FindFirst() then
                        PrevCityCOmpanyName := PostCode."Company Name";
                    IsFirstRecord := false;
                until StagingTechnoHeaven2.Next() = 0;
            end;
        end;
        if MatchedAllCompany and (not FoundBookedBooingID) then begin
            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            if PostCode.FindFirst() then begin
                StagingTechnoHeaven2.Reset();
                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                StagingTechnoHeaven2.SetRange(Sucess, false);
                StagingTechnoHeaven2.ModifyAll("Booked Under Company", PostCode."Company Name");
            end;
        end;
        Commit();
    end;
}