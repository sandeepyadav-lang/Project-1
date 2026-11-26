codeunit 50102 "Run Auto Process"
{
    // //BEGSuba - 04.22.2019 - amount sign changed in CreateAndPostSalesCrdMemo and CreatePurchaseCrdMemo

    TableNo = "Staging Table";

    trigger OnRun()
    var
        LStagRec: Record "Staging Table";
        JobQueueAutoProcess: Codeunit "Job Queue - Auto Process";
        PurchOrdNo: Code[50];
    begin
        ClearLastError();

        //DAT002 >>
        if Rec.Sucess then
            exit;

        LStagRec := Rec;

        if IsGblManual then
            CheckCorrectCompany(Rec);

        Rec.Reset();
        IF Rec.Get(LStagRec.ENTRY_ID, LStagRec."Business Entity", LStagRec."LINE_NO.") then;
        GPostCode.Reset();
        GPostCode.SetRange("Branch Code", Rec."Branch Code");
        //GPostCode.SetRange(Code,Rec.SRVDSTCIT);
        IF GPostCode.FindFirst() then
            GPostCode.TestField("Data Source");

        CompanyInformation.Get();
        //CompanyInformation.TestField("Staging Data Source");
        IF Rec."Booked Under Company" <> CompanyName then
            Error('This records should be process from company : %1', Rec."Booked Under Company");
        //exit;//Remove after testing DAT002
        //DAT002 <<

        IF Rec.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then
            IF CreateAndPostSalesOrder(Rec) then //Old code moved to this function
            ;


        IF Rec.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV' then begin
            if Rec."Purchase Cost incl all Taxes" < 0 then
                Error('The Purchase Cost Incl all taxes Value must be positive');
            PurchOrdNo := CreatePurchaseOrder(Rec);//Created Fucntion for Create Customized Purch. Order
            IF PurchOrdNo <> '' then
            ;
        end;

        IF Rec.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then
            IF CreateAndPostSalesCrdMemo(Rec) then //Old code moved to this function
            ;

        IF Rec.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR' then begin
            if Rec."Purchase Cost incl all Taxes" > 0 then
                Error('The Purchase Cost Incl all taxes Value must be negative');
            PurchOrdNo := CreatePurchaseCrdMemo(Rec);//Created Fucntion for Create Customized Purch. Order
            IF PurchOrdNo <> '' then;
        end;

        IF NOT ((Rec.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV') OR
          (Rec.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR
          (Rec.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR') OR
          (Rec.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR')) then
            Error('Invalid DATA_SOURCE');
        /*
        Rec.SETFILTER(ENTRY_ID,'2954849');
        IF Rec.FindSet() then;
        CreateAndPostSalesOrder(Rec);
        */

    end;

    var
        StagRec: Record "Staging Table";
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

    local procedure CreateAndPostSalesOrder(StagingTable: Record "Staging Table"): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        StageRec2: Record "Staging Table";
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
        CLEARLASTERROR;

        SalesReceivablesSetup.Get();
        StagingTable.TestField(SRVTYPCOD);//DAT01_PD_04032019
        StagingTable.TestField(SRVDSTCIT);//DAT01_PD_04032019
        StagingTable.TestField(SRVDTFRM);//DAT01_PD_04032019
        StagingTable.TestField(TRX_DATE);//DAT01_PD_04032019

        //BEGSuba (-)
        boolflag := FALSE;
        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_INV');
        IF StageRec2.FindSet() then
            REPEAT
                txtdesc := StageRec2.SRVTYPCODDSC;
                cntLen := STRLEN(txtdesc);
                Position := (cntLen - 55);
                IF Position > 0 then begin
                    Str := COPYSTR(txtdesc, (Position + 1), 55);
                    IF (StageRec2.SRVTYPCOD = 'GEN') AND (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := TRUE;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            //Pradeep@BEG----28/12/2020-----Start
            /*CLEAR(TestString);
            CLEAR(SubString);
            TestString:=StageRec2.SRVTYPCODDSC;
            SubString:='COVID';
            SubString1:='COVID-19';
            IF (((STRPOS(TestString,SubString)>0) OR (STRPOS(TestString,SubString1)>0)) AND (StageRec2.SRVTYPCOD <> 'EXEMPT')) then begin
             boolflag := TRUE;
              Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
             end;*/
            //Pradeep@BEG----28/12/2020-----End
            UNTIL StageRec2.Next() = 0;


        //BEGSuba (+)



        SalesHdr.Init();
        SalesHdr.VALIDATE("Document Type", SalesHdr."Document Type"::Invoice);
        SalesHdr.VALIDATE("No.", NoSeriesManagement.GetNextNo(SalesReceivablesSetup."Invoice Nos.", TODAY, TRUE));
        SalesHdr.VALIDATE("Sell-to Customer No.", StagingTable.CUSTOMER_NO);
        SalesHdr.VALIDATE("Order Date", StagingTable.TRX_DATE);
        // DD_24_07_2025
        SalesHdr.Validate("Techno Heaven", false);
        SalesHdr.Validate("Travel Box", true);
        // DD_24_07_2025
        GeneralLedgerSetup.Get();
        IF (DATE2DMY(StagingTable.SRVDTFRM, 2) < DATE2DMY(StagingTable.TRX_DATE, 2)) AND (DATE2DMY(StagingTable.SRVDTFRM, 3) = DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
            IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                    IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                        SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                    ELSE
                        SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                END ELSE
                    SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
            END ELSE
                //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
        END ELSE
            IF (DATE2DMY(StagingTable.SRVDTFRM, 3) < DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
                IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                    IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                        IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                            SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                        ELSE
                            SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                    END ELSE
                        SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                END ELSE
                    //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                    SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
            END ELSE
                IF (DATE2DMY(StagingTable.SRVDTFRM, 2) = DATE2DMY(StagingTable.TRX_DATE, 2)) AND (DATE2DMY(StagingTable.SRVDTFRM, 3) = DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
                    IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                        IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                            IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                                SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                            ELSE
                                SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                        END ELSE
                            SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                    END ELSE
                        //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                        SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
                END ELSE
                    SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);//BEGNIYAZ
                                                                             //SalesHdr.VALIDATE("Posting Date",GeneralLedgerSetup."Allow Posting From");

        //SalesHdr.VALIDATE("Due Date",StagingTable.DUE_DATE);
        //SalesHdr.VALIDATE("Due Date",StagingTable.TRX_DATE);
        //SalesHdr.VALIDATE("Currency Code",StagingTable.CURRENCY_CODE_SH);//DAT002//PR2Dec2021
        SalesHdr.VALIDATE("Currency Code", GeneralLedgerSetup."LCY Code");//DAT002//PR2Dec2021
        //SalesHdr.VALIDATE("Currency Factor",StagingTable.CONVERSION_RATE_SH);
        SalesHdr."Salesperson Code" := StagingTable.SALESPERSON_CODE;
        SalesHdr.VALIDATE("External Document No.", StagingTable.TRANSACTION_ID);
        SalesHdr.VALIDATE("Your Reference", StagingTable.DATA_SOURCE);
        SalesHdr.VALIDATE("Requested Delivery Date", StagingTable.SRVDTFRM);
        SalesHdr.VALIDATE("Dimension Set ID", GetNewDimensionID(StagRec, SalesHdr."Dimension Set ID"));
        SalesHdr.VALIDATE("Pax Name", COPYSTR(StagingTable.PAXNAM, 1, 50));
        //BEGNIYAZ
        CLEAR(Customer);//DAT002
        Customer.Get(SalesHdr."Sell-to Customer No.");//DAT002
        SalesHdr.VALIDATE("Tax Area Code", StagingTable.SRVDSTCIT);//DAT002
                                                                   //SalesHdr.VALIDATE("Tax Area Code",Customer."Tax Area Code");//DAT002

        SalesHdr.VALIDATE(TRX_Date, StagingTable.TRX_DATE);
        SalesHdr.VALIDATE(SRVDTFRM, StagingTable.SRVDTFRM);
        SalesHdr.VALIDATE("Agent Reference", StagingTable."User Defined 2_SL");
        SalesHdr.VALIDATE("Booking ID Filter", StagingTable.BOOKING_ID);
        SalesHdr."Voucher No Filter" := StagingTable."Voucher Number";   //Pradeep07122020
        SalesHdr.VALIDATE("Posting Description", COPYSTR(('Inv-' + StagingTable.BOOKING_ID + '-' + StagingTable.PAXNAM), 1, 50));
        //BEGNIYAZ
        SalesHdr.INSERT(TRUE);
        LblBoo := TRUE;
        //BEGSuba - 04.22.2019 - begin
        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Sales Price incl all Taxes", '=%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_INV');
        IF StageRec2.FindSet() then
            REPEAT
                //IF StageRec2.COUNT > 0 then
                // StageRec2.TestField("Sales Price incl all Taxes");
                StageRec2.VALIDATE("Sales Price incl all Taxes", 0.01);
                StageRec2.Modify();
            UNTIL StageRec2.Next() = 0;

        //BEGSuba - 04.22.2019 - end;

        GeneralLedgerSetup.Get();

        OriginalSalesPrice := 0;//DAT002
        UpdatedSalesPrice := 0;//DAT002
        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Sales Price incl all Taxes", '<>%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_INV');
        IF StageRec2.FindFirst() then
            REPEAT

                //DAT002 >>
                OriginalSalesPrice := StageRec2."Sales Price incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    UpdatedSalesPrice := StageRec2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StageRec2."Sales Price incl all Taxes" := UpdatedSalesPrice;
                //DAT002 <<
                //DAT01_PD_04032019 >>
                StageRec2.TestField(SRVTYPCOD);
                StageRec2.TestField(SRVDSTCIT);
                CLEAR(Item);
                CLEAR(txtdesc);
                CLEAR(cntLen);
                CLEAR(Position);
                CLEAR(Str);
                Item.Get(StageRec2.SRVTYPCOD);
                StageRec2.TestField(SRVDTFRM);//DAT01_PD_04032019
                StageRec2.TestField(TRX_DATE);//DAT01_PD_04032019
                                              //DAT01_PD_04032019 <<
                SalesLine.Init();
                SalesLine.SetHideValidationDialog(TRUE);
                SalesLine.VALIDATE("Document Type", SalesLine."Document Type"::Invoice);
                SalesLine.VALIDATE("Document No.", SalesHdr."No.");
                SalesLine.VALIDATE("Line No.", StageRec2.ORIG_SYSTEM_REF_LINE_ID);

                SalesLine.VALIDATE(Type, SalesLine.Type::Item);
                SalesLine.VALIDATE("No.", StageRec2.SRVTYPCOD);
                SalesLine.VALIDATE(Description, COPYSTR(StageRec2.SRVTYPCODDSC, 1, 50));

                // DD_24_07_2025
                SalesLine.Validate("Techno Heaven", false);
                SalesLine.Validate("Travel Box", true);
                // DD_24_07_2025

                SalesLine.VALIDATE(Quantity, StageRec2.Quantity);
                SalesLine.TestField(Quantity);

                //SalesLine.VALIDATE("Currency Code",StagingTable.CURRENCY_CODE_SH);//PR2Dec2021

                SalesLine.PAXCNT := StageRec2.PAXCNT;
                SalesLine.NO_OF_ADULT := StageRec2.NO_OF_ADULT;
                SalesLine.NO_OF_CHILD := StageRec2.NO_OF_CHILD;
                SalesLine.NO_OF_INFANT := StageRec2.NO_OF_INFANT;
                SalesLine.NO_OF_NIGHTS := StageRec2.NO_OF_NIGHTS;
                SalesLine.NO_OF_ROOMS := StageRec2.NO_OF_ROOMS;
                SalesLine."Stag Entry_ID" := StageRec2.ENTRY_ID;
                SalesLine.BookingRef_ID := StageRec2.BOOKING_ID;
                //BEGNIYAZ
                SalesLine.TRX_Date := StageRec2.TRX_DATE;
                SalesLine.SRVDTFRM := StageRec2.SRVDTFRM;
                SalesLine."Agent Reference" := StageRec2."User Defined 2_SL";
                SalesLine."Voucher No Filter" := StageRec2."Voucher Number";
                SalesLine."Check In Date" := StageRec2.UPDDT;
                SalesLine."Check Out Date" := StageRec2.PSTDT;
                SalesLine.VALIDATE("Tax Area Code", StageRec2.SRVDSTCIT);
                //BEGNIYAZ
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StageRec2.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST() then;
                CalculatedAmt := 0;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine.VALIDATE("Unit Price", ((SalesLine."Fixed Amount VAT" + CalculatedAmt)));
                            //SalesLine.VALIDATE("VAT Difference",-((SalesLine."Fixed Amount VAT"*SalesLine."VAT %")/100) * SalesLine.Quantity);//BEGPRAVIN_07DEC21
                            //Currency_Lrec.Get


                            SalesLine.VALIDATE("VAT Difference", -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);//BEGPRAVIN_07DEC21
                            SalesLine.VALIDATE(VAT_Difference, -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);//BEGPRAVIN_07DEC21
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity));
                            //SalesLine.VALIDATE("VAT Difference", StageRec2."Sales Price incl all Taxes" - SalesLine."Amount Including VAT");//BEGPRAVIN_07DEC21
                            SalesLine.VALIDATE("VAT Difference", (Round(StageRec2."Sales Price incl all Taxes", 0.01) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC21
                            SalesLine.VALIDATE(VAT_Difference, (Round(StageRec2."Sales Price incl all Taxes", 0.01) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC21
                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                /*SalesLine.VALIDATE("Unit Price",
                                 (StageRec2."Sales Price incl all Taxes" - ((StageRec2."Sales Price incl all Taxes"/(100+SalesLine."VAT %")*SalesLine."VAT %")+
                                 ((StageRec2."Purchase Cost incl all Taxes"/SalesLine."Base Percentage"*SalesLine."Reverse VAT Percentage")-(StageRec2."Purchase Cost incl all Taxes"/
                                 (100+SalesLine."VAT %") * SalesLine."VAT %")))) /SalesLine.Quantity);*///PD_16DEC21

                                SalesLine.VALIDATE("Unit Price",
                                (StageRec2."Sales Price incl all Taxes" - ((StageRec2."Sales Price incl all Taxes" / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                                (((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") - ((StageRec2."Purchase Cost incl all Taxes" *
                                CurrencyExchangeRate."Relational Exch. Rate Amount") /
                                (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity);
                                //SalesLine.VALIDATE("VAT Difference",(StageRec2."Sales Price incl all Taxes"-(SalesLine.Amount*(100+SalesLine."VAT %")/100)));//BEGPRAVIN_07DEC21
                                SalesLine.VALIDATE("VAT Difference", (Round(StageRec2."Sales Price incl all Taxes", 0.01) - Round((SalesLine.Amount * (100 + SalesLine."VAT %") / 100), 0.01)));//BEGPRAVIN_07DEC21
                                SalesLine.VALIDATE(VAT_Difference, (Round(StageRec2."Sales Price incl all Taxes", 0.01) - Round((SalesLine.Amount * (100 + SalesLine."VAT %") / 100), 0.01)));//BEGPRAVIN_07DEC21

                                //Old........................
                                //(Sales Price incl Tax / (100+ Sales line VAT %) * Sales line VAT%)+((Purchase Cost incl Tax / Sales Line Base Percentage * Sales Reverse Tax Percentage)-Purchase Cost Incl Tax/(100+sales line VAT%)*sales line VAT%))
                                /*
                                =(1200-(1144.995*(100+5)/100))

                                =1200-((1200/((100+5)/100)*(5/100))-((1000*5.5/122.5)/((100+5)/100)*(5/100)))

                                =1200-((1200/((100+5)/100)*(5/100))-
                                ((1000*5.5/122.5)/((100+5)/100)*(5/100)))

                                //SalesLine.VALIDATE("Unit Price",(StageRec2."Sales Price incl all Taxes" - (StageRec2."Sales Price incl all Taxes"/ SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage")) / SalesLine.Quantity);
                                SalesLine.VALIDATE("Unit Price",ROUND((StageRec2."Sales Price incl all Taxes" / ((100 + SalesLine."VAT %") / 100)
                                 / SalesLine.Quantity),0.01,'='));
                                //SalesLine.VALIDATE("VAT Difference",StageRec2."Sales Price incl all Taxes"- SalesLine."Amount Including VAT");
                                //MESSAGE(FORMAT((SalesLine."Unit Price"* (SalesLine."VAT %"/100) * SalesLine.Quantity)));
                                MESSAGE(FORMAT(SalesLine."Unit Price"));
                                TaxAmt := ROUND(((SalesLine."Unit Price"* (SalesLine."VAT %"/100)) * SalesLine.Quantity),0.01,'=');
                                MESSAGE(FORMAT(TaxAmt));
                                SalesLine.VALIDATE("VAT Difference",-ROUND(((TaxAmt / ((100 + SalesLine."VAT %") / 100)) * (SalesLine."VAT %" / 100)),0.01,'='));
                                VatDiff := SalesLine."VAT Difference";
                                SalesLine.VALIDATE("Unit Price" , SalesLine."Unit Price" + (ABS(SalesLine."VAT Difference")/SalesLine.Quantity));
                                SalesLine.VALIDATE("VAT Difference",VatDiff);
                                */
                                //MESSAGE('Dif - %1',((TaxAmt / ((100 + SalesLine."VAT %") / 100)) * 0.05));
                                //Old..............
                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity));

                    //BEGNIYAZ
                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) - ((StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage"));

                //BEGNIYAZ

                end;
                SalesLine.VALIDATE("Dimension Set ID", GetNewDimensionID(StageRec2, SalesLine."Dimension Set ID"));

                IF (DATE2DMY(StageRec2.SRVDTFRM, 2) > DATE2DMY(StageRec2.TRX_DATE, 2)) AND (DATE2DMY(StageRec2.SRVDTFRM, 3) = DATE2DMY(StageRec2.TRX_DATE, 3)) then begin//DAT001.3//DAT001.2
                    GeneralLedgerSetup.Get();
                    GeneralLedgerSetup.TestField("Default Deferral Code");
                    SalesLine.VALIDATE("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                END ELSE
                    IF (DATE2DMY(StageRec2.SRVDTFRM, 3) > DATE2DMY(StageRec2.TRX_DATE, 3)) then begin
                        GeneralLedgerSetup.Get();
                        GeneralLedgerSetup.TestField("Default Deferral Code");
                        SalesLine.VALIDATE("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                    end;
                SalesLine."User Defined 1" := StageRec2."User Defined 1_SL";
                SalesLine."User Defined 2" := StageRec2."User Defined 2_SL";
                SalesLine."User Defined 3" := StageRec2."User Defined 3_SL";
                SalesLine."User Defined 4" := StageRec2."User Defined 4_SL";

                SalesLine."Amount Including VAT" := SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100) + SalesLine."VAT Difference");
                //SalesLine.VALIDATE("Qty. to Ship",0);
                SalesLine.INSERT(TRUE);
            //LblBoo:=TRUE
            //ELSE
            //LblBoo:=FALSE;
            UNTIL StageRec2.Next() = 0;

        // Commit();
        CODEUNIT.RUN(CODEUNIT::"Sales-Post", SalesHdr);
        //COMMIT;

        //MESSAGE(GETLASTERRORTEXT);
        IF (GetLastErrorText = '') AND (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTable);

        IF GetLastErrorText <> '' then
            exit(FALSE);

        exit(TRUE);

    end;

    // [Scope('Internal')]
    procedure CreatePurchaseOrder(StagingTable: Record "Staging Table"): Code[50]
    var
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        DimensionValue: Record "Dimension Value";
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        VATPostingSetup: Record "VAT Posting Setup";
        StageRec2: Record "Staging Table";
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
        StagingTable.TestField(SRVTYPCOD);//DAT01_PD_04032019
        StagingTable.TestField(SRVDSTCIT);//DAT01_PD_04032019
        StagingTable.TestField(SRVDTFRM);//DAT01_PD_04032019
        StagingTable.TestField(TRX_DATE);//DAT01_PD_04032019

        //BEGSuba (-)
        boolflag := FALSE;
        StageRec2.Reset();
        StageRec2.SetRange(SUPCOD, StagingTable.SUPCOD);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        //StageRec2.SetRange(BOOKING_ID,StagingTable.BOOKING_ID);//DAT002
        StageRec2.SetRange("Voucher Number", StagingTable."Voucher Number");//DAT002
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AP_INV');
        IF StageRec2.FindFirst() then
            REPEAT
                txtdesc := StageRec2.SRVTYPCODDSC;
                cntLen := STRLEN(txtdesc);
                Position := (cntLen - 55);
                IF Position > 0 then begin
                    Str := COPYSTR(txtdesc, (Position + 1), 55);
                    IF (StageRec2.SRVTYPCOD = 'GEN') AND (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := TRUE;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            //Pradeep@BEG----28/12/2020-----Start
            /*CLEAR(TestString);
            CLEAR(SubString);
            TestString:=StageRec2.SRVTYPCODDSC;
            SubString:='COVID';
            SubString1:='COVID-19';
            IF (((STRPOS(TestString,SubString)>0) OR (STRPOS(TestString,SubString1)>0)) AND (StageRec2.SRVTYPCOD <> 'EXEMPT')) then begin
             boolflag := TRUE;
             Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
             end;*/
            //Pradeep@BEG----28/12/2020-----End
            UNTIL StageRec2.Next() = 0;


        //BEGSuba - (+)



        PurchasesPayablesSetup.Get();
        PurchaseHeaderStaging.Init();
        PurchaseHeaderStaging."Document Type" := PurchaseHeaderStaging."Document Type"::Order;
        PurchaseHeaderStaging."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Staging Purchase Order No.", TODAY, TRUE);
        PurchaseHeaderStaging.VALIDATE("Buy-from Vendor No.", StagingTable.SUPCOD);
        // DD_24_07_2025
        PurchaseHeaderStaging.Validate("Techno Heaven", false);
        PurchaseHeaderStaging.Validate("Travel Box", true);
        // DD_24_07_2025
        GeneralLedgerSetup.Get();
        IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
            IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                    PurchaseHeaderStaging.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                ELSE
                    //PurchaseHeaderStaging.VALIDATE("Posting Date",StagingTable.TRX_DATE)//BEGNIYAZ
                    PurchaseHeaderStaging.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
            END ELSE
                PurchaseHeaderStaging.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
        END ELSE
            //PurchaseHeaderStaging.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
            PurchaseHeaderStaging.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");

        PurchaseHeaderStaging.VALIDATE("Order Date", PurchaseHeaderStaging."Posting Date");
        PurchaseHeaderStaging.VALIDATE("Due Date", StagingTable.DUE_DATE);

        //PurchaseHeaderStaging.VALIDATE("Currency Code",StagingTable.CURRENCY_CODE_SH);//DAT002
        PurchaseHeaderStaging.VALIDATE("Currency Code", GeneralLedgerSetup."LCY Code");//DAT002
                                                                                       //IF StagingTable.CONVERSION_RATE_SH <> 0 then
                                                                                       //PurchaseHeaderStaging.VALIDATE("Currency Factor",StagingTable.CONVERSION_RATE_SH);
        PurchaseHeaderStaging.VALIDATE("Vendor Invoice No.", StagingTable.TRANSACTION_ID);
        PurchaseHeaderStaging.VALIDATE("Your Reference", StagingTable.DATA_SOURCE);
        PurchaseHeaderStaging.VALIDATE("Requested Receipt Date", StagingTable.SRVDTFRM);
        PurchaseHeaderStaging.VALIDATE("Dimension Set ID", GetNewDimensionID(StagRec, PurchaseHeaderStaging."Dimension Set ID"));
        PurchaseHeaderStaging.VALIDATE("Pax Name", COPYSTR(StagingTable.PAXNAM, 1, 50));
        //BEGNIYAZ
        PurchaseHeaderStaging.VALIDATE("Tax Area Code", StagingTable.SRVDSTCIT);
        PurchaseHeaderStaging.VALIDATE(TRX_Date, StagingTable.TRX_DATE);
        PurchaseHeaderStaging.VALIDATE(SRVDTFRM, StagingTable.SRVDTFRM);
        PurchaseHeaderStaging.VALIDATE("Agent Reference", StagingTable."User Defined 2_SL");
        PurchaseHeaderStaging.VALIDATE("Booking ID Filter", StagingTable.BOOKING_ID);
        PurchaseHeaderStaging.VALIDATE("Voucher No Filter", StagingTable."Voucher Number");  //Pradeep07122020
                                                                                             //BEGNIYAZ
        PurchaseHeaderStaging.INSERT(TRUE);
        /*
        //BEGSuba - 04.22.2019 - Begin
        StageRec2.Reset();
        StageRec2.SetRange(SUPCOD,StagingTable.SUPCOD);
        StageRec2.SetRange(TRX_DATE,StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID,StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess,FALSE);
        StageRec2.SETFILTER("Purchase Cost incl all Taxes",'=%1',0);
        StageRec2.SetRange(DATA_SOURCE , CompanyInformation."Staging Data Source" + '_AP_INV');
        IF StageRec2.FindSet() then
          IF StageRec2.COUNT > 0 then
            StageRec2.TestField("Purchase Cost incl all Taxes");
        //BEGSuba - 04.22.2019 - End
        */
        OriginalSalesPrice := 0;//DAT002
        UpdatedSalesPrice := 0;//DAT002
        StageRec2.Reset();
        StageRec2.SetRange(SUPCOD, StagingTable.SUPCOD);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        //StageRec2.SetRange(BOOKING_ID,StagingTable.BOOKING_ID);//DAT002
        StageRec2.SetRange("Voucher Number", StagingTable."Voucher Number");//DAT002
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Purchase Cost incl all Taxes", '<>%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AP_INV');
        IF StageRec2.FindFirst() then
            REPEAT

                //DAT002 >>
                OriginalSalesPrice := StageRec2."Purchase Cost incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    UpdatedSalesPrice := StageRec2."Purchase Cost incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StageRec2."Purchase Cost incl all Taxes" := UpdatedSalesPrice;
                //DAT002 <<
                //DAT01_PD_04032019 >>
                StageRec2.TestField(SRVTYPCOD);
                StageRec2.TestField(SRVDSTCIT);
                CLEAR(Item);
                Item.Get(StageRec2.SRVTYPCOD);
                StageRec2.TestField(SRVDTFRM);
                StageRec2.TestField(TRX_DATE);

                //DAT01_PD_04032019 <<
                PurchaseLineStaging.Init();
                PurchaseLineStaging."Document No." := PurchaseHeaderStaging."No.";
                PurchaseLineStaging."Document Type" := PurchaseHeaderStaging."Document Type";
                PurchaseLineStaging."Line No." := StageRec2.ORIG_SYSTEM_REF_LINE_ID;
                PurchaseLineStaging.VALIDATE(Type, PurchaseLineStaging.Type::Item);
                PurchaseLineStaging.VALIDATE("No.", StageRec2.SRVTYPCOD);
                PurchaseLineStaging.VALIDATE(Description, COPYSTR(StageRec2.SRVCODDSC, 1, 50));
                PurchaseLineStaging.VALIDATE(Quantity, StageRec2.Quantity);

                // DD_24_07_2025
                PurchaseLineStaging.Validate("Techno Heaven", false);
                PurchaseLineStaging.Validate("Travel Box", true);
                // DD_24_07_2025

                //PurchaseLineStaging.VALIDATE("Direct Unit Cost",(StagingTable."Purchase Cost incl all Taxes" - (StagingTable."Purchase Cost incl all Taxes"/PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage")));
                PurchaseLineStaging.VALIDATE("Staging Amount", StageRec2."Purchase Cost incl all Taxes");
                PurchaseLineStaging.TestField(Quantity);
                PurchaseLineStaging."Stag Entry_ID" := StageRec2.ENTRY_ID;
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StageRec2.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FindLast() then;
                VATPostingSetup.Reset();
                VATPostingSetup.SetRange("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
                VATPostingSetup.SetRange("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
                IF VATPostingSetup.FindFirst() then
                    PurchaseLineStaging."Customised VAT %" := VATPostingSetup."VAT %";
                PurchaseLineStaging.VALIDATE("VAT Bus. Posting Group", '');
                PurchaseLineStaging.VALIDATE("VAT Prod. Posting Group", '');
                CalculatedAmt := 0;
                CASE PurchaseLineStaging."VAT Calculation Based" OF
                    PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity) - PurchaseLineStaging."Fixed Amount VAT") / ((100 + PurchaseLineStaging."Customised VAT %") / 100);
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((PurchaseLineStaging."Fixed Amount VAT" + CalculatedAmt)));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", ((CalculatedAmt * PurchaseLineStaging."Customised VAT %") / 100) * PurchaseLineStaging.Quantity);
                        end;
                    PurchaseLineStaging."VAT Calculation Based"::Percentage:
                        IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", (StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        END ELSE
                            IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.VALIDATE("Direct Unit Cost", (StageRec2."Purchase Cost incl all Taxes" - (StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            END ELSE
                                IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                ELSE
                                    IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");

                    PurchaseLineStaging."VAT Calculation Based"::" ":
                        PurchaseLineStaging.VALIDATE("Direct Unit Cost", (StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));

                    //BEGNIYAZ 23March2019

                    PurchaseLineStaging."VAT Calculation Based"::Straight:
                        IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", (StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        END ELSE
                            IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.VALIDATE("Direct Unit Cost", (StageRec2."Purchase Cost incl all Taxes" - (StageRec2."Purchase Cost incl all Taxes" / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            END ELSE
                                IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                ELSE
                                    IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");

                //BEGNIYAZ 23March2019
                end;
                PurchaseLineStaging.VALIDATE("Dimension Set ID", GetNewDimensionID(StageRec2, PurchaseLineStaging."Dimension Set ID"));
                PurchaseLineStaging.BookingRef_ID := StageRec2.BOOKING_ID;
                //BEGNIYAZ
                PurchaseLineStaging.VALIDATE(TRX_Date, StageRec2.TRX_DATE);
                PurchaseLineStaging.VALIDATE(SRVDTFRM, StageRec2.SRVDTFRM);
                PurchaseLineStaging.VALIDATE("Agent Reference", StageRec2."User Defined 2_SL");
                PurchaseLineStaging.VALIDATE("Voucher No Filter", StageRec2."Voucher Number");
                PurchaseLineStaging.VALIDATE("Check In Date", StageRec2.UPDDT);
                PurchaseLineStaging.VALIDATE("Check Out Date", StageRec2.PSTDT);
                PurchaseLineStaging.VALIDATE("Amt. Deferred Not Invoiced", PurchaseLineStaging."Line Amount");
                PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred", PurchaseLineStaging."Customised Tax Amount"); //BEGSuba 08292019
                                                                                                                                     //BEGNIYAZ
                PurchaseLineStaging.INSERT(TRUE);

            UNTIL StageRec2.Next() = 0;
        CustomisedPurchPost.RUN(PurchaseHeaderStaging);
        IF (GETLASTERRORTEXT = '') AND (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTable);
        exit(PurchaseHeaderStaging."No.");

    end;

    local procedure GetNewDimensionID(var StagTable: Record "Staging Table"; OldDimID: Integer): Integer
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
        IF DimensionSetEntry.FindFirst() then
            REPEAT
                TempDimensionSetEntry.Init();
                TempDimensionSetEntry.TRANSFERFIELDS(DimensionSetEntry);
                TempDimensionSetEntry.Insert();
            UNTIL DimensionSetEntry.Next() = 0;

        CLEAR(Int);
        CLEAR(TempDimensionCode);
        REPEAT

            CASE Int OF
                0:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Salesperson Code";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable.SALESPERSON_CODE) then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable.SALESPERSON_CODE);
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable.SALESPERSON_CODE);
                        end;
                    end;
                1:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Branch Code";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable."Branch Code") then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable."Branch Code");
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable."Branch Code");
                        end;
                    end;
                2:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Department Code";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable."Department Code") then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable."Department Code");
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable."Department Code");
                        end;
                    end;
                3:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Booking ID";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable.BOOKING_ID) then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable.BOOKING_ID);
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable.BOOKING_ID);
                        end;
                    end;
                4:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Media Code";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable."Media Code") then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable."Media Code");
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable."Media Code");
                        end;
                    end;
                5:
                    begin
                        TempDimensionCode := GeneralLedgerSetup."Voucher No";
                        IF NOT DimensionValue.Get(TempDimensionCode, StagTable."Voucher Number") then begin
                            DimensionValue.Init();
                            DimensionValue.VALIDATE("Dimension Code", TempDimensionCode);
                            DimensionValue.VALIDATE(Code, StagTable."Voucher Number");
                            DimensionValue.VALIDATE("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
                            DimensionValue.Insert();
                            CLEAR(DimensionValue);
                            DimensionValue.Get(TempDimensionCode, StagTable."Voucher Number");
                        end;
                    end;
            end;

            TempDimensionSetEntry.Reset();
            TempDimensionSetEntry.SetRange("Dimension Code", DimensionValue."Dimension Code");
            //TempDimensionSetEntry.SetRange("Dimension Value Code",DimensionValue.Code);
            //TempDimensionSetEntry.SetRange("Dimension Value ID",DimensionValue."Dimension Value ID");
            IF TempDimensionSetEntry.FindFirst() then begin
                TempDimensionSetEntry.VALIDATE("Dimension Value Code", DimensionValue.Code);
                TempDimensionSetEntry.Modify();
            END ELSE begin
                TempDimensionSetEntry.Init();
                TempDimensionSetEntry.VALIDATE("Dimension Code", DimensionValue."Dimension Code");
                TempDimensionSetEntry.VALIDATE("Dimension Value Code", DimensionValue.Code);
                TempDimensionSetEntry."Dimension Value ID" := DimensionValue."Dimension Value ID";
                TempDimensionSetEntry.Insert();
            end;

            Int += 1;
        UNTIL Int = 6;

        TempDimensionSetEntry.Reset();

        exit(DimensionManagement.GetDimensionSetID(TempDimensionSetEntry));
    end;

    local procedure CreateAndPostSalesCrdMemo(StagingTable: Record "Staging Table"): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        StageRec2: Record "Staging Table";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        Item: Record Item;
        NoSeriesManagement: Codeunit "No. Series";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        CalculatedAmt: Decimal;
        UpdatedSalesPrice: Decimal;
    begin
        CLEARLASTERROR;
        SalesReceivablesSetup.Get();
        StagingTable.TestField(SRVTYPCOD);//DAT01_PD_04032019
        StagingTable.TestField(SRVDSTCIT);//DAT01_PD_04032019
        StagingTable.TestField(SRVDTFRM);//DAT01_PD_04032019
        StagingTable.TestField(TRX_DATE);//DAT01_PD_04032019

        //BEGSuba (-)
        boolflag := FALSE;
        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_CR');
        IF StageRec2.FindSet() then
            REPEAT
                txtdesc := StageRec2.SRVTYPCODDSC;
                cntLen := STRLEN(txtdesc);
                Position := (cntLen - 55);
                IF Position > 0 then begin
                    Str := COPYSTR(txtdesc, (Position + 1), 55);
                    IF (StageRec2.SRVTYPCOD = 'GEN') AND (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := TRUE;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            //Pradeep@BEG----28/12/2020-----Start
            /*CLEAR(TestString);
            CLEAR(SubString);
            TestString:=StageRec2.SRVTYPCODDSC;
            SubString:='COVID';
            SubString1:='COVID-19';
            IF (((STRPOS(TestString,SubString)>0) OR (STRPOS(TestString,SubString1)>0)) AND (StageRec2.SRVTYPCOD <> 'EXEMPT')) then begin
             boolflag := TRUE;
             Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
             end;*/
            //Pradeep@BEG----28/12/2020-----End
            UNTIL StageRec2.Next() = 0;


        //BEGSuba (+)


        SalesHdr.Init();
        SalesHdr.VALIDATE("Document Type", SalesHdr."Document Type"::"Credit Memo");
        SalesHdr.VALIDATE("No.", NoSeriesManagement.GetNextNo(SalesReceivablesSetup."Credit Memo Nos.", TODAY, TRUE));
        SalesHdr.VALIDATE("Sell-to Customer No.", StagingTable.CUSTOMER_NO);

        // DD_24_07_2025
        SalesHdr.Validate("Techno Heaven", false);
        SalesHdr.Validate("Travel Box", true);
        // DD_24_07_2025

        SalesHdr.VALIDATE("Order Date", StagingTable.TRX_DATE);
        //SalesHdr.Get(SalesLine."Document Type",SalesLine."Document No.");
        GeneralLedgerSetup.Get();
        IF (DATE2DMY(StagingTable.SRVDTFRM, 2) < DATE2DMY(StagingTable.TRX_DATE, 2)) AND (DATE2DMY(StagingTable.SRVDTFRM, 3) = DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
            IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                    IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                        SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                    ELSE
                        SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                END ELSE
                    SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
            END ELSE
                //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
        END ELSE
            IF (DATE2DMY(StagingTable.SRVDTFRM, 3) < DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
                IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                    IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                        IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                            SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                        ELSE
                            SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                    END ELSE
                        SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                END ELSE
                    //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                    SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
            END ELSE
                IF (DATE2DMY(StagingTable.SRVDTFRM, 2) = DATE2DMY(StagingTable.TRX_DATE, 2)) AND (DATE2DMY(StagingTable.SRVDTFRM, 3) = DATE2DMY(StagingTable.TRX_DATE, 3)) then begin//DAT001.3
                    IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
                        IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                            IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                                SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                            ELSE
                                SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);
                        END ELSE
                            SalesHdr.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                    END ELSE
                        //SalesHdr.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                        SalesHdr.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");

                END ELSE
                    SalesHdr.VALIDATE("Posting Date", StagingTable.TRX_DATE);//BEGNIYAZ
                                                                             //SalesHdr.VALIDATE("Posting Date",GeneralLedgerSetup."Allow Posting From");

        //SalesHdr.VALIDATE("Due Date",StagingTable.DUE_DATE);
        //SalesHdr.VALIDATE("Due Date",StagingTable.TRX_DATE);
        //SalesHdr.VALIDATE("Currency Code",StagingTable.CURRENCY_CODE_SH);//DAT002
        SalesHdr.VALIDATE("Currency Code", GeneralLedgerSetup."LCY Code");//DAT002
        //SalesHdr.VALIDATE("Currency Factor",StagingTable.CONVERSION_RATE_SH);
        // DD - Commented - START
        // SalesHdr.VALIDATE("Salesperson Code", StagingTable.SALESPERSON_CODE);
        SalesHdr."Salesperson Code" := StagingTable.SALESPERSON_CODE;
        // DD - Commented - END
        SalesHdr.VALIDATE("External Document No.", StagingTable.TRANSACTION_ID);
        SalesHdr.VALIDATE("Your Reference", StagingTable.DATA_SOURCE);
        SalesHdr.VALIDATE("Requested Delivery Date", StagingTable.SRVDTFRM);
        SalesHdr.VALIDATE("Dimension Set ID", GetNewDimensionID(StagRec, SalesHdr."Dimension Set ID"));
        SalesHdr.VALIDATE("Pax Name", COPYSTR(StagingTable.PAXNAM, 1, 50));
        //BEGNIYAZ
        SalesHdr.VALIDATE("Tax Area Code", StagingTable.SRVDSTCIT);
        SalesHdr.VALIDATE(TRX_Date, StagingTable.TRX_DATE);
        SalesHdr.VALIDATE(SRVDTFRM, StagingTable.SRVDTFRM);
        SalesHdr.VALIDATE("Agent Reference", StagingTable."User Defined 2_SL");
        SalesHdr.VALIDATE("Booking ID Filter", StagingTable.BOOKING_ID);
        SalesHdr.VALIDATE("Voucher No Filter", StagingTable."Voucher Number");   //Pradeep@BEG07122020
        SalesHdr.VALIDATE("Posting Description", COPYSTR(('CN-' + StagingTable.BOOKING_ID + '-' + StagingTable.PAXNAM), 1, 50));
        //BEGNIYAZ
        SalesHdr.INSERT(TRUE);
        LblBoo := TRUE;
        //BEGSuba - 04.23.2019 - Begin
        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Sales Price incl all Taxes", '=%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_CR');
        IF StageRec2.FindSet() then
            REPEAT
                StageRec2.VALIDATE("Sales Price incl all Taxes", 0.01);
                StageRec2.MODIFY;
            UNTIL StageRec2.Next() = 0;

        //BEGsuba - 04.23.2019 - end

        UpdatedSalesPrice := 0;//DAT002
        OriginalSalesPrice := 0;//DAT002

        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Sales Price incl all Taxes", '<>%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_CR');
        IF StageRec2.FindFirst() then
            REPEAT
                //DAT002 >>
                OriginalSalesPrice := StageRec2."Sales Price incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    UpdatedSalesPrice := StageRec2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StageRec2."Sales Price incl all Taxes" := UpdatedSalesPrice;
                //DAT002 <<
                //DAT01_PD_04032019 >>
                StageRec2.TestField(SRVTYPCOD);
                StageRec2.TestField(SRVDSTCIT);
                CLEAR(Item);
                Item.Get(StageRec2.SRVTYPCOD);
                StageRec2.TestField(SRVDTFRM);
                StageRec2.TestField(TRX_DATE);
                //DAT01_PD_04032019 <<
                SalesLine.Init();
                SalesLine.SetHideValidationDialog(TRUE);
                SalesLine.VALIDATE("Document Type", SalesLine."Document Type"::"Credit Memo");
                SalesLine.VALIDATE("Document No.", SalesHdr."No.");
                SalesLine.VALIDATE("Line No.", StageRec2.ORIG_SYSTEM_REF_LINE_ID);
                SalesLine.VALIDATE(Type, SalesLine.Type::Item);
                SalesLine.VALIDATE("No.", StageRec2.SRVTYPCOD);
                SalesLine.VALIDATE(Description, COPYSTR(StageRec2.SRVTYPCODDSC, 1, 50));
                SalesLine.VALIDATE(Quantity, StageRec2.Quantity);
                // DD_24_07_2025
                SalesLine.Validate("Techno Heaven", false);
                SalesLine.Validate("Travel Box", true);
                // DD_24_07_2025
                //SalesLine.VALIDATE("Unit Price",(StagingTable."Sales Price incl all Taxes" - (StagingTable."Sales Price incl all Taxes"/ SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage")) / SalesLine.Quantity);
                SalesLine.VALIDATE("Tax Area Code", StageRec2.SRVDSTCIT);
                SalesLine."Stag Entry_ID" := StageRec2.ENTRY_ID;
                CalculatedAmt := 0;
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StageRec2.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST then;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine.VALIDATE("Unit Price", ((SalesLine."Fixed Amount VAT" + CalculatedAmt)));
                            //SalesLine.VALIDATE("VAT Difference",-((SalesLine."Fixed Amount VAT"*SalesLine."VAT %")/100) * SalesLine.Quantity);//BEGPRAVIN_07DEC2021
                            SalesLine.VALIDATE("VAT Difference", -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);//BEGPRAVIN_07DEC2021
                            SalesLine.VALIDATE(VAT_Difference, -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);//BEGPRAVIN_07DEC2021
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine.VALIDATE("Unit Price", ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity));
                            // SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)- SalesLine."Amount Including VAT"));//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));
                            // SalesLine.VALIDATE(VAT_Difference, (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));

                            // SalesLine.VALIDATE("VAT Difference", ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            // SalesLine.VALIDATE(VAT_Difference, ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021


                            SalesLine.VALIDATE("VAT Difference", ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            SalesLine.VALIDATE(VAT_Difference, ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            // SalesLine.VALIDATE(VAT_Difference, ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                //SalesLine.VALIDATE("Unit Price",(StageRec2."Sales Price incl all Taxes" - (StageRec2."Sales Price incl all Taxes"/ SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage")) / SalesLine.Quantity);
                                //SalesLine.VALIDATE("VAT Difference",StageRec2."Sales Price incl all Taxes"- SalesLine."Amount Including VAT");
                                SalesLine.VALIDATE("Unit Price",
                              ((StageRec2."Sales Price incl all Taxes" * -1) - (((StageRec2."Sales Price incl all Taxes" * -1) / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                              ((((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") -
                              (((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) /
                              (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity);
                                //SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)-(SalesLine.Amount*(100+SalesLine."VAT %")/100)));//BEGPRAVIN_07DEC2021
                                SalesLine.VALIDATE("VAT Difference", ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                                SalesLine.VALIDATE(VAT_Difference, ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021

                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine.VALIDATE("Unit Price", ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity));
                    //BEGNIYAZ
                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" * -1 / SalesLine.Quantity) - ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage");
                //BEGNIYAZ
                end;
                SalesLine.VALIDATE("Dimension Set ID", GetNewDimensionID(StageRec2, SalesLine."Dimension Set ID"));

                IF (DATE2DMY(StageRec2.SRVDTFRM, 2) > DATE2DMY(StageRec2.TRX_DATE, 2)) AND (DATE2DMY(StageRec2.SRVDTFRM, 3) = DATE2DMY(StageRec2.TRX_DATE, 3)) then begin//DAT001.3//DAT001.2
                    GeneralLedgerSetup.Get();
                    GeneralLedgerSetup.TestField("Default Deferral Code");
                    SalesLine.VALIDATE("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                END ELSE
                    IF (DATE2DMY(StageRec2.SRVDTFRM, 3) > DATE2DMY(StageRec2.TRX_DATE, 3)) then begin
                        GeneralLedgerSetup.Get();
                        GeneralLedgerSetup.TestField("Default Deferral Code");
                        SalesLine.VALIDATE("Deferral Code", GeneralLedgerSetup."Default Deferral Code");
                    end;
                SalesLine."User Defined 1" := StageRec2."User Defined 1_SL";
                SalesLine."User Defined 2" := StageRec2."User Defined 2_SL";
                SalesLine."User Defined 3" := StageRec2."User Defined 3_SL";
                SalesLine."User Defined 4" := StageRec2."User Defined 4_SL";
                SalesLine.BookingRef_ID := StageRec2.BOOKING_ID;
                //BEGNIYAZ
                SalesLine.TRX_Date := StageRec2.TRX_DATE;
                SalesLine.SRVDTFRM := StageRec2.SRVDTFRM;
                SalesLine."Agent Reference" := StageRec2."User Defined 2_SL";
                SalesLine."Voucher No Filter" := StageRec2."Voucher Number";
                SalesLine."Check In Date" := StageRec2.UPDDT;
                SalesLine."Check Out Date" := StageRec2.PSTDT;
                // DD - Start - VAT Custmization 
                SalesLine."VAT Amount" := Round((Salesline."Line Amount" * (SalesLine."VAT %" / 100)) + SalesLine.VAT_Difference, 0.0001);
                SalesLine.Amount_Including_VAT := SalesLine."Line Amount" + SalesLine."VAT Amount";
                // DD - Start - VAT Custmization 
                //BEGNIYAZ
                IF SalesLine.INSERT then
                    LblBoo := TRUE
                ELSE
                    LblBoo := FALSE;
            UNTIL StageRec2.Next() = 0;
        CODEUNIT.RUN(CODEUNIT::"Sales-Post", SalesHdr);
        IF (GETLASTERRORTEXT = '') AND (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTable);
        IF GETLASTERRORTEXT <> '' then
            exit(FALSE);
        exit(TRUE);
    end;

    // [Scope('Internal')]
    procedure CreatePurchaseCrdMemo(StagingTable: Record "Staging Table"): Code[50]
    var
        TempDimensionSetEntry: Record "Dimension Set Entry" temporary;
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        DimensionValue: Record "Dimension Value";
        VATPostingSetup: Record "VAT Posting Setup";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        StageRec2: Record "Staging Table";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        CustomisedPurchPost: Codeunit "Customised Purch. - Post";
        NoSeriesManagement: Codeunit "No. Series";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        UpdatedSalesPrice: Decimal;
        CalculatedAmt: Decimal;
    begin

        StagingTable.TestField(SRVTYPCOD);//DAT01_PD_04032019
        StagingTable.TestField(SRVDSTCIT);//DAT01_PD_04032019
        StagingTable.TestField(SRVDTFRM);//DAT01_PD_04032019
        StagingTable.TestField(TRX_DATE);//DAT01_PD_04032019
        //BEGSuba - (-)
        boolflag := FALSE;
        StageRec2.Reset();
        StageRec2.SetRange(SUPCOD, StagingTable.SUPCOD);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        //StageRec2.SetRange(BOOKING_ID,StagingTable.BOOKING_ID);//DAT002
        StageRec2.SetRange("Voucher Number", StagingTable."Voucher Number");//DAT002
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AP_CR');
        IF StageRec2.FindFirst() then
            REPEAT
                txtdesc := StageRec2.SRVTYPCODDSC;
                cntLen := STRLEN(txtdesc);
                Position := (cntLen - 55);
                IF Position > 0 then begin
                    Str := COPYSTR(txtdesc, (Position + 1), 55);
                    IF (StageRec2.SRVTYPCOD = 'GEN') AND (Str = 'General Directorate of Residency and Foreigners Affairs') then begin
                        boolflag := TRUE;
                        Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
                    end;
                end;
            //Pradeep@BEG----28/12/2020-----Start
            /*CLEAR(TestString);
            CLEAR(SubString);
            TestString:=StageRec2.SRVTYPCODDSC;
            SubString:='COVID';
            SubString1:='COVID-19';
            IF (((STRPOS(TestString,SubString)>0) OR (STRPOS(TestString,SubString1)>0)) AND (StageRec2.SRVTYPCOD <> 'EXEMPT')) then begin
             boolflag := TRUE;
             Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
             end;*/
            //Pradeep@BEG----28/12/2020-----End
            UNTIL StageRec2.Next() = 0;
        //BEGSuba - (+)


        PurchasesPayablesSetup.Get();
        PurchaseHeaderStaging.Init();
        PurchaseHeaderStaging."Document Type" := PurchaseHeaderStaging."Document Type"::"Credit Memo";
        PurchaseHeaderStaging."No." := NoSeriesManagement.GetNextNo(PurchasesPayablesSetup."Staging Purchase Order No.", TODAY, TRUE);
        PurchaseHeaderStaging.VALIDATE("Buy-from Vendor No.", StagingTable.SUPCOD);

        // DD_24_07_2025
        PurchaseHeaderStaging.Validate("Techno Heaven", false);
        PurchaseHeaderStaging.Validate("Travel Box", true);
        // DD_24_07_2025

        GeneralLedgerSetup.Get();
        IF (StagingTable.SRVDTFRM > GeneralLedgerSetup."Allow Posting From") then begin
            IF GeneralLedgerSetup."Allow Posting To" <> 0D then begin
                IF StagingTable.SRVDTFRM < GeneralLedgerSetup."Allow Posting To" then
                    PurchaseHeaderStaging.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
                ELSE
                    //PurchaseHeaderStaging.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
                    PurchaseHeaderStaging.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
            END ELSE
                PurchaseHeaderStaging.VALIDATE("Posting Date", StagingTable.SRVDTFRM)
        END ELSE
            //PurchaseHeaderStaging.VALIDATE("Posting Date",StagingTable.TRX_DATE);//BEGNIYAZ
            PurchaseHeaderStaging.VALIDATE("Posting Date", GeneralLedgerSetup."Allow Posting From");
        //PurchaseHeaderStaging.VALIDATE("Posting Date",StagingTable.TRX_DATE);
        PurchaseHeaderStaging.VALIDATE("Order Date", PurchaseHeaderStaging."Posting Date");
        PurchaseHeaderStaging.VALIDATE("Due Date", StagingTable.DUE_DATE);
        //PurchaseHeaderStaging.VALIDATE("Currency Code",StagingTable.CURRENCY_CODE_SH);//DAT002
        PurchaseHeaderStaging.VALIDATE("Currency Code", GeneralLedgerSetup."LCY Code");//DAT002
                                                                                       //IF StagingTable.CONVERSION_RATE_SH <> 0 then
                                                                                       //PurchaseHeaderStaging.VALIDATE("Currency Factor",StagingTable.CONVERSION_RATE_SH);
        PurchaseHeaderStaging.VALIDATE("Vendor Invoice No.", StagingTable.TRANSACTION_ID);
        PurchaseHeaderStaging.VALIDATE("Your Reference", StagingTable.DATA_SOURCE);
        PurchaseHeaderStaging.VALIDATE("Requested Receipt Date", StagingTable.SRVDTFRM);
        PurchaseHeaderStaging.VALIDATE("Dimension Set ID", GetNewDimensionID(StagRec, PurchaseHeaderStaging."Dimension Set ID"));
        PurchaseHeaderStaging.VALIDATE("Pax Name", COPYSTR(StagingTable.PAXNAM, 1, 50));
        //BEGNIYAZ
        PurchaseHeaderStaging.VALIDATE("Tax Area Code", StagingTable.SRVDSTCIT);
        PurchaseHeaderStaging.VALIDATE(TRX_Date, StagingTable.TRX_DATE);
        PurchaseHeaderStaging.VALIDATE(SRVDTFRM, StagingTable.SRVDTFRM);
        PurchaseHeaderStaging.VALIDATE("Agent Reference", StagingTable."User Defined 2_SL");
        PurchaseHeaderStaging.VALIDATE("Booking ID Filter", StagingTable.BOOKING_ID);
        PurchaseHeaderStaging.VALIDATE("Voucher No Filter", StagingTable."Voucher Number");  //Pradeep@BEG0712020
                                                                                             //BEGNIYAZ
        PurchaseHeaderStaging.INSERT(TRUE);
        OriginalSalesPrice := 0;//DAT002
        UpdatedSalesPrice := 0;//DAT002
        StageRec2.Reset();
        StageRec2.SetRange(SUPCOD, StagingTable.SUPCOD);
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        //StageRec2.SetRange(BOOKING_ID,StagingTable.BOOKING_ID);//DAT002
        StageRec2.SetRange("Voucher Number", StagingTable."Voucher Number");//DAT002
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Purchase Cost incl all Taxes", '<>%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AP_CR');
        IF StageRec2.FindFirst() then
            REPEAT
                //DAT002 >>
                OriginalSalesPrice := StageRec2."Purchase Cost incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    UpdatedSalesPrice := StageRec2."Purchase Cost incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StageRec2."Purchase Cost incl all Taxes" := UpdatedSalesPrice;
                //DAT002 <<
                //DAT01_PD_04032019 >>
                StageRec2.TestField(SRVTYPCOD);
                StageRec2.TestField(SRVDSTCIT);
                CLEAR(Item);
                Item.Get(StageRec2.SRVTYPCOD);
                StageRec2.TestField(SRVDTFRM);
                StageRec2.TestField(TRX_DATE);
                //DAT01_PD_04032019 <<
                PurchaseLineStaging.Init();
                PurchaseLineStaging."Document No." := PurchaseHeaderStaging."No.";
                PurchaseLineStaging."Document Type" := PurchaseHeaderStaging."Document Type";
                PurchaseLineStaging."Line No." := StageRec2.ORIG_SYSTEM_REF_LINE_ID;
                PurchaseLineStaging.VALIDATE(Type, PurchaseLineStaging.Type::Item);
                PurchaseLineStaging.VALIDATE("No.", StageRec2.SRVTYPCOD);
                PurchaseLineStaging.VALIDATE(Description, COPYSTR(StageRec2.SRVCODDSC, 1, 50));
                // DD_24_07_2025
                PurchaseLineStaging.Validate("Techno Heaven", false);
                PurchaseLineStaging.Validate("Travel Box", true);
                // DD_24_07_2025
                VATPostingSetup.Reset();
                VATPostingSetup.SetRange("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
                VATPostingSetup.SetRange("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
                IF VATPostingSetup.FindFirst() then
                    PurchaseLineStaging."Customised VAT %" := VATPostingSetup."VAT %";
                PurchaseLineStaging.VALIDATE("VAT Bus. Posting Group", '');
                PurchaseLineStaging.VALIDATE("VAT Prod. Posting Group", '');
                PurchaseLineStaging.VALIDATE(Quantity, StageRec2.Quantity);
                PurchaseLineStaging."Stag Entry_ID" := StageRec2.ENTRY_ID;
                PurchaseLineStaging.VALIDATE("Staging Amount", (StageRec2."Purchase Cost incl all Taxes" * -1));
                //PurchaseLineStaging.VALIDATE("Direct Unit Cost",(StagingTable."Purchase Cost incl all Taxes" - (StagingTable."Purchase Cost incl all Taxes"/PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage")));
                CalculatedAmt := 0;
                PurchaseLineStaging.TestField(Quantity);
                CASE PurchaseLineStaging."VAT Calculation Based" OF
                    PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity) - PurchaseLineStaging."Fixed Amount VAT") / ((100 + PurchaseLineStaging."Customised VAT %") / 100);
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((PurchaseLineStaging."Fixed Amount VAT" + CalculatedAmt)));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", ((CalculatedAmt * PurchaseLineStaging."Customised VAT %") / 100) * PurchaseLineStaging.Quantity);
                        end;
                    PurchaseLineStaging."VAT Calculation Based"::Percentage:
                        IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        END ELSE
                            IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((StageRec2."Purchase Cost incl all Taxes" * -1) - ((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            END ELSE
                                IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                ELSE
                                    IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");
                    PurchaseLineStaging."VAT Calculation Based"::" ":
                        PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));

                    //BEGNIYAZ 23March2019

                    PurchaseLineStaging."VAT Calculation Based"::Straight:
                        IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then begin
                            PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging.Quantity));
                            PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                        END ELSE
                            IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then begin
                                PurchaseLineStaging.VALIDATE("Direct Unit Cost", ((StageRec2."Purchase Cost incl all Taxes" * -1) - ((StageRec2."Purchase Cost incl all Taxes" * -1) / PurchaseLineStaging."Base Percentage" * PurchaseLineStaging."Reverse VAT Percentage"))
                              / PurchaseLineStaging.Quantity);
                                PurchaseLineStaging.VALIDATE("Customised Tax Amount", PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                            END ELSE
                                IF (PurchaseLineStaging."Base Percentage" <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code")
                                ELSE
                                    IF (PurchaseLineStaging."Base Percentage" = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', PurchaseLineStaging."Tax Area Code", PurchaseLineStaging."Tax Group Code");
                end;

                PurchaseLineStaging.VALIDATE("Staging Amount", (StageRec2."Purchase Cost incl all Taxes" * -1));
                PurchaseLineStaging.VALIDATE("Dimension Set ID", GetNewDimensionID(StageRec2, PurchaseLineStaging."Dimension Set ID"));
                PurchaseLineStaging.BookingRef_ID := StageRec2.BOOKING_ID;
                //BEGNIYAZ
                PurchaseLineStaging.VALIDATE(TRX_Date, StageRec2.TRX_DATE);
                PurchaseLineStaging.VALIDATE(SRVDTFRM, StageRec2.SRVDTFRM);
                PurchaseLineStaging.VALIDATE("Agent Reference", StageRec2."User Defined 2_SL");
                PurchaseLineStaging.VALIDATE("Voucher No Filter", StageRec2."Voucher Number");
                PurchaseLineStaging.VALIDATE("Check In Date", StageRec2.UPDDT);
                PurchaseLineStaging.VALIDATE("Check Out Date", StageRec2.PSTDT);
                PurchaseLineStaging.VALIDATE("Amt. Deferred Not Invoiced", PurchaseLineStaging."Line Amount");
                PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred", PurchaseLineStaging."Customised Tax Amount");
                //BEGNIYAZ
                PurchaseLineStaging.INSERT(TRUE);

            UNTIL StageRec2.Next() = 0;
        CustomisedPurchPost.RUN(PurchaseHeaderStaging);
        IF (GETLASTERRORTEXT = '') AND (IsGblManual) then
            UpdatePostedDocumentNoManual(StagingTable);
        exit(PurchaseHeaderStaging."No.");

    end;

    // [Scope('Internal')]
    procedure SetManual(IsManual: Boolean)
    begin
        IsGblManual := IsManual;
    end;

    local procedure UpdatePostedDocumentNoManual(StagingTable: Record "Staging Table")
    var
        StageRec2: Record "Staging Table";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
    begin
        StageRec2.Reset();
        IF (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV') OR (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR') then begin
            StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
            StageRec2.SETFILTER("Sales Price incl all Taxes", '<>%1', 0);
        END ELSE
            IF (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then begin
                StageRec2.SetRange(SUPCOD, StagingTable.SUPCOD);
                StageRec2.SETFILTER("Purchase Cost incl all Taxes", '<>%1', 0);
            END
            ELSE
                exit;
        StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        //DAT002 >>
        IF (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then
            StageRec2.SetRange("Voucher Number", StagingTable."Voucher Number")
        ELSE
            //DAT002 <<
            StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        //StageRec2.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
        StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, StagingTable.DATA_SOURCE);
        IF StageRec2.FindFirst() then
            REPEAT

                IF StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
                    SalesInvoiceLine.Reset();
                    SalesInvoiceLine.SETCURRENTKEY("Document No.");
                    SalesInvoiceLine.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                    IF SalesInvoiceLine.FindLast() then
                        StageRec2."Posted Document No." := SalesInvoiceLine."Document No.";
                    StageRec2.ErrorDesc := '';
                    StageRec2.Sucess := TRUE;
                end;
                IF StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then begin
                    SalesCrMemoLine.Reset();
                    SalesCrMemoLine.SETCURRENTKEY("Document No.");
                    SalesCrMemoLine.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                    IF SalesCrMemoLine.FindLast() then
                        StageRec2."Posted Document No." := SalesCrMemoLine."Document No.";
                    StageRec2.ErrorDesc := '';
                    StageRec2.Sucess := TRUE;
                end;
                IF (StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then begin
                    PurchaseLineStaging.Reset();
                    PurchaseLineStaging.SETCURRENTKEY("Document No.");
                    PurchaseLineStaging.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                    IF PurchaseLineStaging.FindLast() then
                        StageRec2."Posted Document No." := PurchaseLineStaging."Document No.";
                    StageRec2.ErrorDesc := '';
                    StageRec2.Sucess := TRUE;
                end;
                StageRec2.Modify();
            UNTIL StageRec2.Next() = 0;

        MESSAGE('Posted');
    end;

    // [Scope('Internal')]
    procedure CheckCorrectCompany(StagingRec: Record "Staging Table")
    var
        StagingTable: Record "Staging Table";
        Company: Record Company;
        PostCode: Record "Post Code";
        Staging2: Record "Staging Table";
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
        //DAT002 >>
        CLEAR(BranchCode);
        CLEAR(CityCode);
        CLEAR(MismatchBranch);
        CLEAR(MisMatchCity);
        CLEAR(BranchCompanyName);
        CLEAR(CityCompanyName);



        StagingTable.Reset();
        //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
        StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
        StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
        StagingTable.SetRange(Sucess, FALSE);
        //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
        StagingTable.SETFILTER("Booked Under Company", '%1', '');
        //StagingTable.SetRange(DATA_SOURCE,StagingRec.DATA_SOURCE);
        IF StagingTable.FindFirst() then begin
            BranchCode := StagingTable."Branch Code";
            CityCode := StagingTable.SRVDSTCIT;
            REPEAT

                IF BranchCode <> StagingTable."Branch Code" then
                    MismatchBranch := TRUE;
                IF CityCode <> StagingTable.SRVDSTCIT then
                    MisMatchCity := TRUE;

                BranchCode := StagingTable."Branch Code";
                CityCode := StagingTable.SRVDSTCIT;
            UNTIL StagingTable.Next() = 0;

        end;


        //Scenario 1
        IF (MismatchBranch = FALSE) AND (MisMatchCity = TRUE) then begin
            PostCode.Reset();
            PostCode.SetRange("Branch Code", BranchCode);
            IF PostCode.FindFirst() then begin
                StagingTable.Reset();
                //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
                StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
                StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
                StagingTable.SetRange(Sucess, FALSE);
                //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
                StagingTable.SETFILTER("Booked Under Company", '%1', '');
                //StagingTable.SetRange(DATA_SOURCE,StagingRec.DATA_SOURCE);
                StagingTable.MODIFYALL("Booked Under Company", PostCode."Company Name");
            end;
        end;

        //Scenario 2
        IF (MismatchBranch = FALSE) AND (MisMatchCity = FALSE) then begin
            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            IF PostCode.FindFirst() then begin
                StagingTable.Reset();
                //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
                StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
                StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
                StagingTable.SetRange(Sucess, FALSE);
                //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
                StagingTable.SETFILTER("Booked Under Company", '%1', '');

                //StagingTable.SetRange(DATA_SOURCE,GPostCode."Data Source" + '_AR_INV');
                StagingTable.MODIFYALL("Booked Under Company", PostCode."Company Name");
            end;
        end;

        //Scenario 3 , 4 ,5
        IF (MismatchBranch = FALSE) AND (MisMatchCity = FALSE) then begin
            PostCode.Reset();
            PostCode.SetRange("Branch Code", BranchCode);
            IF PostCode.FindFirst() then
                BranchCompanyName := PostCode."Company Name";

            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            IF PostCode.FindFirst() then
                CityCompanyName := PostCode."Company Name";

            IF BranchCompanyName <> CityCompanyName then begin
                StagingTable.Reset();
                //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
                StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
                StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
                StagingTable.SetRange(Sucess, FALSE);
                //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
                StagingTable.SETFILTER("Booked Under Company", '%1', '');
                //StagingTable.SetRange(DATA_SOURCE,StagingRec.DATA_SOURCE);
                StagingTable.MODIFYALL("Booked Under Company", CityCompanyName);
            END ELSE begin
                StagingTable.Reset();
                //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
                StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
                StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
                StagingTable.SetRange(Sucess, FALSE);
                //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
                StagingTable.SETFILTER("Booked Under Company", '%1', '');
                //StagingTable.SetRange(DATA_SOURCE,StagingRec.DATA_SOURCE);
                StagingTable.MODIFYALL("Booked Under Company", BranchCompanyName);
            end;
        end;



        StagingTable.Reset();
        //StagingTable.SetRange(CUSTOMER_NO,StagingRec.CUSTOMER_NO);//11-05-2019 commneted
        StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
        StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
        StagingTable.SetRange(Sucess, FALSE);
        //StagingTable.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
        //StagingTable.SETFILTER("Booked Under Company",'%1','');
        //StagingTable.SetRange(DATA_SOURCE,StagingRec.DATA_SOURCE);
        IF StagingTable.FindFirst() then
            REPEAT
                FoundBookedBooingID := FALSE;
                Staging2.Reset();
                //Staging2.SetRange("Voucher Number",StagingTable."Voucher Number");
                Staging2.SETFILTER(BOOKING_ID, StagingTable.BOOKING_ID);
                //Staging2.SetRange(CUSTOMER_NO,StagingTable.CUSTOMER_NO);//11-05-2019 commneted
                //Staging2.SetRange(DATA_SOURCE,StagingTable.DATA_SOURCE);
                StagingTable.SETFILTER("Booked Under Company", '<>%1', '');
                IF Staging2.FindFirst() then
                    IF (Staging2.ENTRY_ID <> StagingTable.ENTRY_ID) then begin
                        IF StagingTable."Booked Under Company" <> Staging2."Booked Under Company" then
                            FoundBookedBooingID := TRUE;
                        StagingTable."Booked Under Company" := Staging2."Booked Under Company";
                        StagingTable.Modify();

                    end;
            //UNTIL Staging2.Next() = 0;

            UNTIL StagingTable.Next() = 0;
        //Diff. City with Same Company Code

        IF MismatchBranch = FALSE AND MisMatchCity = TRUE then begin
            StagingTable.Reset();
            StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
            StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
            StagingTable.SetRange(Sucess, FALSE);
            IF StagingTable.FindFirst() then begin
                IsFirstRecord := TRUE;
                MatchedAllCompany := TRUE;
                REPEAT
                    PostCode.Reset();
                    PostCode.SetRange(Code, StagingTable.SRVDSTCIT);
                    IF PostCode.FindFirst() then
                        CityCompanyName := PostCode."Company Name";
                    IF NOT IsFirstRecord then begin
                        IF CityCompanyName <> PrevCityCOmpanyName then
                            MatchedAllCompany := FALSE;
                    end;

                    PostCode.Reset();
                    PostCode.SetRange(Code, StagingTable.SRVDSTCIT);
                    IF PostCode.FindFirst() then
                        PrevCityCOmpanyName := PostCode."Company Name";
                    IsFirstRecord := FALSE;
                UNTIL StagingTable.Next() = 0;
            end;
        end;

        IF MatchedAllCompany AND (NOT FoundBookedBooingID) then begin
            PostCode.Reset();
            PostCode.SetRange(Code, CityCode);
            IF PostCode.FindFirst() then begin
                StagingTable.Reset();
                StagingTable.SetRange(TRX_DATE, StagingRec.TRX_DATE);
                StagingTable.SetRange(BOOKING_ID, StagingRec.BOOKING_ID);
                StagingTable.SetRange(Sucess, FALSE);
                StagingTable.MODIFYALL("Booked Under Company", PostCode."Company Name");
            end;
        end;

        Commit();
        //MESSAGE('MismatchBranch-%1 ,MisMatchCity-%2',MismatchBranch,MisMatchCity);
        //DAT002 <<
    end;
}