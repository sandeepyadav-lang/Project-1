page 50129 "Tour Window New"
{
    PageType = Document;
    SourceTable = "Tour Window";
    ApplicationArea = All;
    UsageCategory = Documents;

    layout
    {
        area(content)
        {
            group("Tour Window")
            {
                field(Reference; B_ID)
                {
                    Caption = 'B_ID';
                    ToolTip = 'Specifies the value of the B_ID field.';
                    trigger OnValidate()
                    begin
                        recTour.SETRANGE("Booking Ref. No.", B_ID);
                        IF recTour.FINDSET() THEN
                            recTour.DELETE();
                        Rec.INIT();
                        Rec."Booking Ref. No." := CopyStr(B_ID, 1, 20);
                        Rec.INSERT();

                        RecStaging.RESET();
                        RecStaging.SETRANGE(BOOKING_ID, B_ID);
                        IF RecStaging.FINDSET() THEN BEGIN
                            B_Name := RecStaging.PAXNAM;
                            /*
                            RecCust.RESET;
                            RecCust.SETRANGE("No.",RecStaging.CUSTOMER_NO);
                            IF RecCust.FINDSET THEN;
                            AgentName := RecCust.Name;
                            */
                            T_Date := RecStaging.SRVDTFRM;
                            RecStaging2.RESET();
                            RecStaging2.SETRANGE(BOOKING_ID, B_ID);
                            RecStaging2.SETRANGE(DATA_SOURCE, 'TBOXDA_UAE_AP_INV');
                            IF RecStaging2.FINDSET() THEN
                                S_Person := RecStaging2.SALESPERSON_CODE;
                            RecTourWin.SETRANGE("Booking ID", B_ID);
                            IF RecTourWin.FINDSET() THEN
                                RecTourWin.DELETEALL();
                            IF RecTourWin.FINDLAST() THEN;
                        END;
                        //Pradeep@BEG---12/04/2020----Start
                        RecStaging.SETFILTER(CUSTOMER_NO, '<>%1', '');
                        IF RecStaging.FINDFIRST() THEN BEGIN
                            RecCust.RESET();
                            RecCust.SETRANGE("No.", RecStaging.CUSTOMER_NO);
                            IF RecCust.FINDFIRST() THEN;
                            AgentName := RecCust.Name;
                        END;
                        //Pradeep@BEG---12/04/2020----End
                    end;
                }
                field("Booking Name"; B_Name)
                {
                    Caption = 'B_Name';
                    ToolTip = 'Specifies the value of the B_Name field.';
                }
                field("Agent Name"; AgentName)
                {
                    Caption = 'AgentName';
                    ToolTip = 'Specifies the value of the AgentName field.';
                }
                field("Travel Date"; T_Date)
                {
                    Caption = 'T_Date';
                    ToolTip = 'Specifies the value of the T_Date field.';
                }
                field(Consultant; S_Person)
                {
                    Caption = 'S_Person';
                    ToolTip = 'Specifies the value of the S_Person field.';
                }
            }
            group("Display Values In")
            {
                field("Base(AED)"; AED)
                {
                    Caption = 'AED';
                    ToolTip = 'Specifies the value of the AED field.';
                    trigger OnValidate()
                    begin
                        IF AED = TRUE THEN
                            USD := FALSE;
                    end;
                }
                field("Booking (USD)"; USD)
                {
                    Caption = 'USD';
                    ToolTip = 'Specifies the value of the USD field.';
                    trigger OnValidate()
                    begin
                        IF USD = TRUE THEN
                            AED := FALSE;
                    end;
                }
            }
            group(Summary)
            {
            }
            group("Booking Summary")
            {
                Editable = false;
                field(BookingCost; Invoices_AP)
                {
                    Caption = 'Invoices_AP';
                    ToolTip = 'Specifies the value of the Invoices_AP field.';
                }
                field(Plus; ((Invoices - Credits) - (Invoices_AP - debit)))
                {
                    Caption = '((Invoices - Credits) - (Invoices_AP - debit))';
                    ToolTip = 'Specifies the value of the ((Invoices - Credits) - (Invoices_AP - debit)) field.';
                }
                field(Markup; ProfitPer)
                {
                    Caption = 'ProfitPer';
                    ToolTip = 'Specifies the value of the ProfitPer field.';
                }
                field(Retail; Retail)
                {
                    Caption = 'Retail';
                    ToolTip = 'Specifies the value of the Retail field.';
                }
                field(Less; Less)
                {
                    Caption = 'Less';
                    ToolTip = 'Specifies the value of the Less field.';
                }
                field(Commission; Commission)
                {
                    Caption = 'Commission';
                    ToolTip = 'Specifies the value of the Commission field.';
                }
                field(Agent; (Invoices - Credits))
                {
                    Caption = '(Invoices - Credits)';
                    ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                }
                group("Debtors Summary")
                {
                    Editable = false;
                    field(Invoices; Invoices)
                    {
                        Caption = 'Invoices';
                        ToolTip = 'Specifies the value of the Invoices field.';
                    }
                    field(Credits; Credits)
                    {
                        Caption = 'Credits';
                        ToolTip = 'Specifies the value of the Credits field.';
                    }
                    field("Current Revenue"; Invoices - Credits - AppliedSales)
                    {
                        Caption = 'Invoices - Credits - AppliedSales';
                        ToolTip = 'Specifies the value of the Invoices - Credits - AppliedSales field.';
                    }
                    field(Receipts; AppliedSales)
                    {
                        Caption = 'AppliedSales';
                        ToolTip = 'Specifies the value of the AppliedSales field.';
                    }
                    field("Cash Due"; Invoices - Credits - AppliedSales)
                    {
                        Caption = 'Invoices - Credits - AppliedSales';
                        ToolTip = 'Specifies the value of the Invoices - Credits - AppliedSales field.';
                    }
                    field("To be Invoiced"; ((TobeInvoice + CRAmtstaging) - (Invoices - Credits)))
                    {
                        Caption = '((TobeInvoice + CRAmtstaging) - (Invoices - Credits))';
                        ToolTip = 'Specifies the value of the ((TobeInvoice + CRAmtstaging) - (Invoices - Credits)) field.';
                    }
                    field("Total Outstanding"; Invoices - (Credits + AppliedSales))
                    {
                        Caption = 'Invoices - (Credits + AppliedSales)';
                        ToolTip = 'Specifies the value of the Invoices - (Credits + AppliedSales) field.';
                    }
                }
                group("Creditors Summary")
                {
                    Editable = false;
                    field("Invoices AP"; Invoices_AP)
                    {
                        Caption = 'Invoices_AP';
                        ToolTip = 'Specifies the value of the Invoices_AP field.';
                    }
                    field("Credits AP"; debit)
                    {
                        Caption = 'debit';
                        ToolTip = 'Specifies the value of the debit field.';
                    }
                    field("Current Expenses"; CurExp)
                    {
                        Caption = 'CurExp';
                        ToolTip = 'Specifies the value of the CurExp field.';
                    }
                    field(Cheques; AppliedAmt_AP)
                    {
                        Caption = 'AppliedAmt_AP';
                        ToolTip = 'Specifies the value of the AppliedAmt_AP field.';
                    }
                    field("Cash Owed"; R_Amt)
                    {
                        Caption = 'R_Amt';
                        ToolTip = 'Specifies the value of the R_Amt field.';
                    }
                    field("Outstanding Vouchers"; R_Amt - debit)
                    {
                        Caption = 'R_Amt - debit';
                        ToolTip = 'Specifies the value of the R_Amt - debit field.';
                    }
                    field("Total Outstanding AP"; R_Amt - (R_Amt - debit))
                    {
                        Caption = 'R_Amt - (R_Amt - debit)';
                        ToolTip = 'Specifies the value of the R_Amt - (R_Amt - debit) field.';
                    }
                }
                group("Booking Profit Exp. Summary")
                {
                    Editable = false;
                    field("Booking Cost"; ABS(PurchInvStg + PurchDBstg))
                    {
                        Caption = 'ABS(PurchInvStg + PurchDBstg)';
                        ToolTip = 'Specifies the value of the ABS(PurchInvStg + PurchDBstg) field.';
                    }
                    field("Agent Value"; ABS(TobeInvoice + CRAmtstaging))
                    {
                        Caption = 'ABS(TobeInvoice + CRAmtstaging)';
                        ToolTip = 'Specifies the value of the ABS(TobeInvoice + CRAmtstaging) field.';
                    }
                    field("Profit Value"; ABS((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)))
                    {
                        Caption = 'ABS((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg))';
                        ToolTip = 'Specifies the value of the ABS((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) field.';
                    }
                    field("Profit Percentage"; ABS(BookingProfitPer))
                    {
                        Caption = 'ABS(BookingProfitPer)';
                        ToolTip = 'Specifies the value of the ABS(BookingProfitPer) field.';
                    }
                    field("Margin Percentage"; ABS(BookingProfitMargin))
                    {
                        Caption = 'ABS(BookingProfitMargin)';
                        ToolTip = 'Specifies the value of the ABS(BookingProfitMargin) field.';
                    }
                }
                group("Current Profit:")
                {
                    Editable = false;
                    field("Booking Cost Profit"; (Invoices_AP - debit))
                    {
                        Caption = '(Invoices_AP - debit)';
                        ToolTip = 'Specifies the value of the (Invoices_AP - debit) field.';
                    }
                    field("Voucher Under/Over"; (exp_Order - Exp_CR) - (Invoices_AP - debit))
                    {
                        Caption = '(exp_Order - Exp_CR) - (Invoices_AP - debit)';
                        ToolTip = 'Specifies the value of the (exp_Order - Exp_CR) - (Invoices_AP - debit) field.';
                    }
                    field("Booking Revenue"; (Invoices - Credits))
                    {
                        Caption = '(Invoices - Credits)';
                        ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                    }
                    field(Profit; ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))))
                    {
                        Caption = '((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit))))';
                        ToolTip = 'Specifies the value of the ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))) field.';
                    }
                    field("Profit %"; CurrProfitPer)
                    {
                        Caption = 'CurrProfitPer';
                        ToolTip = 'Specifies the value of the CurrProfitPer field.';
                    }
                    field("Margin %"; CurrProfitMargin)
                    {
                        Caption = 'CurrProfitMargin';
                        ToolTip = 'Specifies the value of the CurrProfitMargin field.';
                    }
                }
            }
            group("AR Transactions")
            {
                Editable = false;
            }
#pragma warning disable AL0269
            part("AR Details"; "AR Details")
#pragma warning restore AL0269
            {
                SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
            }
            field("Total AR"; ABS(decGrandTotalAR))
            {
                Caption = 'ABS(decGrandTotalAR)';
                ToolTip = 'Specifies the value of the ABS(decGrandTotalAR) field.';
            }
            group(APTransactions)
            {
                Editable = false;

                part("AP Transactions"; "AP Details")
                {
                    Caption = 'AP Transactions';
                    SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
                }
                field("Total AP"; ABS(decGrandTotalAp))
                {
                    Caption = 'ABS(decGrandTotalAp)';
                    ToolTip = 'Specifies the value of the ABS(decGrandTotalAp) field.';
                }
            }
            group(Vouchers)
            {
                Editable = false;

                part("Voucher Details"; "Voucher Details")
                {
                    SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
                }
                field(Total; ABS(decGrandTotalVoucher))
                {
                    Caption = 'ABS(decGrandTotalVoucher)';
                    ToolTip = 'Specifies the value of the ABS(decGrandTotalVoucher) field.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Print)
            {
                ShortCutKey = 'F9';
                Image = Print;
                ToolTip = 'Executes the Print action.';

                trigger OnAction()
                begin
                    IF B_ID = '' THEN
                        ERROR('Reference must not be empty');
                    RecTourWin.RESET();
                    RecTourWin.SETRANGE("Booking ID", B_ID);
                    IF RecTourWin.FINDSET() THEN
                        RecTourWin.DELETEALL();
                    ClearVar();
                    //Summary
                    recGL.GET();
                    IF AED = TRUE THEN BEGIN
                        recSales.RESET();
                        recSales.SETRANGE("Booking ID Filter", B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                recSales.CALCFIELDS("Amount Including VAT");
                                Invoices += recSales."Amount Including VAT";
                            UNTIL recSales.NEXT() = 0;

                        RecSalCR.RESET();
                        RecSalCR.SETRANGE("Booking ID Filter", B_ID);
                        IF RecSalCR.FINDSET THEN
                            REPEAT
                                RecSalCR.CALCFIELDS("Amount Including VAT");
                                Credits += RecSalCR."Amount Including VAT";
                            UNTIL RecSalCR.NEXT() = 0;
                        /* //Commented by Pradeep@BEG----12/04/2020
                        recSales.RESET;
                        recSales.SETRANGE("Booking ID Filter",B_ID);
                        IF recSales.FINDSET THEN
                          BEGIN
                            REPEAT
                              recSalCLE.RESET;
                              recSalCLE.SETRANGE("Document No.",recSales."No.");
                              IF recSalCLE.FINDSET THEN
                                BEGIN
                                  REPEAT
                                    AppliedSales += ABS(recSalCLE."Closed by Amount");
                                    CashDue += recSalCLE."Remaining Amount";
                                  UNTIL recSalCLE.NEXT = 0;
                                END;
                              UNTIL recSales.NEXT = 0;
                            END;
                        */ //Commented by Pradeep@BEG----12/04/2020

                        //Pradeep@BEG---12/04/2020----Start
                        IF AED = TRUE THEN BEGIN
                            USD := FALSE;
                            CLEAR(AppliedSales);
                            CLEAR(CashDue);
                            recSalCLE.RESET();
                            recSalCLE.SETRANGE("Booking ID Filter", B_ID);
                            //recSalCLE.SETRANGE("Document Type",recSalCLE."Document Type"::Payment);
                            IF recSalCLE.FINDSET() THEN
                                REPEAT
                                    //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                                    recCLErcpt.RESET();
                                    recCLErcpt.SETRANGE("Closed by Entry No.", recSalCLE."Entry No.");
                                    //recCLErcpt.SETRANGE("Document Type",recCLErcpt."Document Type"::Payment);
                                    IF recCLErcpt.FINDSET() THEN
                                        REPEAT
                                            //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                                            AppliedSales += ABS(recCLErcpt."Closed by Amount");
                                            CashDue += recCLErcpt."Remaining Amount";
                                        UNTIL recCLErcpt.NEXT() = 0;
                                UNTIL recSalCLE.NEXT() = 0;

                            CLEAR(CRAmtstaging);
                            CLEAR(PurchInvStg);
                            CLEAR(PurchDBstg);
                            recStageSales.RESET();
                            recStageSales.SETRANGE(BOOKING_ID, B_ID);
                            IF recStageSales.FINDSET() THEN
                                REPEAT
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_INV' THEN
                                        TobeInvoice += recStageSales."Sales Price incl all Taxes";
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_CR' THEN
                                        CRAmtstaging += recStageSales."Sales Price incl all Taxes";
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_INV' THEN
                                        PurchInvStg += recStageSales."Purchase Cost incl all Taxes";
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_CR' THEN
                                        PurchDBstg += recStageSales."Purchase Cost incl all Taxes";
                                UNTIL recStageSales.NEXT() = 0;
                        END;
                        //Pradeep@BEG---12/04/2020----End

                        //Creditors Summary:
                        recPurch.RESET();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                recPurch.CALCFIELDS("Amount Including VAT");
                                Invoices_AP += recPurch."Amount Including VAT";
                            UNTIL recPurch.NEXT() = 0;

                        RecPurchCR.RESET();
                        RecPurchCR.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                RecPurchCR.CALCFIELDS("Amount Including VAT");
                                debit += RecPurchCR."Amount Including VAT";
                            UNTIL RecPurchCR.NEXT() = 0;

                        recpurstage.RESET();
                        recpurstage.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage.SETRANGE("Document Type", recpurstage."Document Type"::Order);
                        IF recpurstage.FINDSET() THEN
                            REPEAT
                                exp_Order += recpurstage."Line Amount" + recpurstage."Total Tax Deferred";
                            UNTIL recpurstage.NEXT() = 0;

                        recpurstage_CR.RESET();
                        recpurstage_CR.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage_CR.SETRANGE("Document Type", recpurstage_CR."Document Type"::"Credit Memo");
                        IF recpurstage_CR.FINDSET() THEN
                            REPEAT
                                Exp_CR += recpurstage_CR."Line Amount" + recpurstage_CR."Total Tax Deferred";
                            UNTIL recpurstage_CR.NEXT() = 0;

                        CurExp := exp_Order - Exp_CR;
                        recPurch.RESET();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET THEN
                            REPEAT
                                recpurVLE.RESET();
                                recpurVLE.SETRANGE("Document No.", recPurch."No.");
                                IF recpurVLE.FINDSET() THEN
                                    REPEAT
                                        AppliedAmt_AP += ABS(recpurVLE."Closed by Amount");
                                        R_Amt += recpurVLE."Remaining Amount";
                                    UNTIL recpurVLE.NEXT() = 0;
                            UNTIL recPurch.NEXT() = 0;

                        VoucherUnder := (exp_Order - Exp_CR) - Invoices_AP;
                        IF Invoices <> 0 THEN
                            ProfitPer := (Invoices_AP - Invoices) / Invoices * 100;
                        IF Invoices_AP <> 0 THEN
                            MarginPer := (Invoices_AP - Invoices) / Invoices_AP * 100;
                        PValue := Invoices - (Invoices_AP + VoucherUnder);
                        IF (Invoices <> 0) OR (VoucherUnder <> 0) THEN
                            ProfitPer1 := ABS(PValue / (Invoices + VoucherUnder) * 100);
                        IF (Invoices_AP <> 0) OR (VoucherUnder <> 0) THEN
                            IF (Invoices_AP + VoucherUnder) <> 0 THEN
                                MarginPer1 := ABS(PValue / (Invoices_AP + VoucherUnder) * 100);

                        //Pradeep@BEG----Start----12/04/2020
                        CLEAR(CurrProfitPer);
                        CLEAR(CurrProfitMargin);
                        IF ((Invoices - Credits) + (exp_Order - Exp_CR) - (Invoices_AP - debit)) <> 0 THEN
                            CurrProfitPer := ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))) / ((Invoices - Credits) + (exp_Order - Exp_CR) - (Invoices_AP - debit)) * (100);
                        IF ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit))) <> 0 THEN
                            CurrProfitMargin := ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))) / ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit))) * (100);
                        //Pradeep@BEG----End------12/04/2020
                        //Pradeep@BEG----Start----12/04/2020
                        CLEAR(BookingProfitPer);
                        CLEAR(BookingProfitMargin);
                        CLEAR(BookingProfitPer);
                        CLEAR(BookingProfitMargin);
                        IF ((TobeInvoice + CRAmtstaging) <> 0) THEN
                            BookingProfitPer := (((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) / (TobeInvoice + CRAmtstaging)) * (100);
                        IF ((PurchInvStg + PurchDBstg) <> 0) THEN
                            BookingProfitMargin := (((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) / (PurchInvStg + PurchDBstg)) * (100);
                        //Pradeep@BEG----End------12/04/2020
                    END; //AED

                    //USD
                    recGL.GET();
                    IF USD = TRUE THEN BEGIN
                        recSales.RESET();
                        recSales.SETRANGE("Booking ID Filter", B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                recSales.CALCFIELDS("Amount Including VAT");
                                Invoices += (recSales."Amount Including VAT" / recGL."Currency Conversion Value-USD");
                            UNTIL recSales.NEXT() = 0;

                        RecSalCR.RESET();
                        RecSalCR.SETRANGE("Booking ID Filter", B_ID);
                        IF RecSalCR.FINDSET() THEN
                            REPEAT
                                RecSalCR.CALCFIELDS("Amount Including VAT");
                                Credits += RecSalCR."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                            UNTIL RecSalCR.NEXT() = 0;
                        /*  Commented by Pradeep@BEG----12/04/2020
                        recSales.RESET;
                        recSales.SETRANGE("Booking ID Filter",B_ID);
                        IF recSales.FINDSET THEN
                          BEGIN
                            REPEAT
                              recSalCLE.RESET;
                              recSalCLE.SETRANGE("Document No.",recSales."No.");
                              IF recSalCLE.FINDSET THEN
                                BEGIN
                                  REPEAT
                                    AppliedSales += (ABS(recSalCLE."Closed by Amount"))/recGL."Currency Conversion Value-USD";
                                    CashDue += (recSalCLE."Remaining Amount" / recGL."Currency Conversion Value-USD");
                                  UNTIL recSalCLE.NEXT = 0;
                                END;
                              UNTIL recSales.NEXT = 0;
                            END;
                        */ //Commented by Pradeep@BEG----12/04/2020

                        //Pradeep@BEG---12/04/2020----Start
                        IF USD = TRUE THEN BEGIN
                            AED := FALSE;
                            recGL.GET();
                            CLEAR(AppliedSales);
                            CLEAR(CashDue);
                            recSalCLE.RESET();
                            recSalCLE.SETRANGE("Booking ID Filter", B_ID);
                            IF recSalCLE.FINDSET() THEN
                                REPEAT
                                    //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                                    recCLErcpt.RESET();
                                    recCLErcpt.SETRANGE("Closed by Entry No.", recSalCLE."Entry No.");
                                    //recCLErcpt.SETRANGE("Document Type",recCLErcpt."Document Type"::Payment);
                                    IF recCLErcpt.FINDSET() THEN
                                        REPEAT
                                            //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                                            AppliedSales += (ABS(recCLErcpt."Closed by Amount")) / recGL."Currency Conversion Value-USD";
                                            CashDue += (recCLErcpt."Remaining Amount" / recGL."Currency Conversion Value-USD");
                                        UNTIL recCLErcpt.NEXT() = 0;
                                UNTIL recSalCLE.NEXT() = 0;

                            CLEAR(CRAmtstaging);
                            CLEAR(PurchDBstg);
                            CLEAR(PurchInvStg);
                            recStageSales.RESET();
                            recStageSales.SETRANGE(BOOKING_ID, B_ID);
                            IF recStageSales.FINDSET() THEN
                                REPEAT
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_INV' THEN
                                        TobeInvoice += (recStageSales."Sales Price incl all Taxes" / recGL."Currency Conversion Value-USD");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_CR' THEN
                                        CRAmtstaging += (recStageSales."Sales Price incl all Taxes" / recGL."Currency Conversion Value-USD");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_INV' THEN
                                        PurchInvStg += (recStageSales."Purchase Cost incl all Taxes" / recGL."Currency Conversion Value-USD");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_CR' THEN
                                        PurchDBstg += (recStageSales."Purchase Cost incl all Taxes" / recGL."Currency Conversion Value-USD");
                                UNTIL recStageSales.NEXT() = 0;
                        END;
                        //Pradeep@BEG---12/04/2020----End

                        //Creditors Summary:
                        recPurch.RESET();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                recPurch.CALCFIELDS("Amount Including VAT");
                                Invoices_AP += (recPurch."Amount Including VAT" / recGL."Currency Conversion Value-USD");
                            UNTIL recPurch.NEXT() = 0;

                        RecPurchCR.RESET();
                        RecPurchCR.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                RecPurchCR.CALCFIELDS("Amount Including VAT");
                                debit += (RecPurchCR."Amount Including VAT" / recGL."Currency Conversion Value-USD");
                            UNTIL RecPurchCR.NEXT() = 0;

                        recpurstage.RESET;
                        recpurstage.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage.SETRANGE("Document Type", recpurstage."Document Type"::Order);
                        IF recpurstage.FINDSET() THEN
                            REPEAT
                                exp_Order += (recpurstage."Line Amount" + recpurstage."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                            UNTIL recpurstage.NEXT() = 0;

                        recpurstage_CR.RESET();
                        recpurstage_CR.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage_CR.SETRANGE("Document Type", recpurstage_CR."Document Type"::"Credit Memo");
                        IF recpurstage_CR.FINDSET() THEN
                            REPEAT
                                Exp_CR += (recpurstage_CR."Line Amount" + recpurstage_CR."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                            UNTIL recpurstage_CR.NEXT() = 0;

                        recPurch.Reset();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                recpurVLE.Reset();
                                recpurVLE.SETRANGE("Document No.", recPurch."No.");
                                IF recpurVLE.FindSet() THEN
                                    REPEAT
                                        AppliedAmt_AP += (ABS(recpurVLE."Closed by Amount")) / recGL."Currency Conversion Value-USD";
                                        R_Amt += recpurVLE."Remaining Amount" / recGL."Currency Conversion Value-USD";
                                    UNTIL recpurVLE.NEXT() = 0;
                            UNTIL recPurch.NEXT() = 0;

                        VoucherUnder := (exp_Order - Exp_CR) - Invoices_AP;
                        IF Invoices <> 0 THEN
                            ProfitPer := (Invoices_AP - Invoices) / Invoices * 100;
                        IF Invoices_AP <> 0 THEN
                            MarginPer := (Invoices_AP - Invoices) / Invoices_AP * 100;
                        PValue := Invoices - (Invoices_AP + VoucherUnder);
                        IF (Invoices <> 0) OR (VoucherUnder <> 0) THEN
                            ProfitPer1 := PValue / (Invoices + VoucherUnder) * 100;
                        IF (Invoices_AP <> 0) OR (VoucherUnder <> 0) THEN
                            MarginPer1 := PValue / (Invoices_AP + VoucherUnder) * 100;
                        //Pradeep@BEG----Start----12/04/2020
                        CLEAR(CurrProfitPer);
                        CLEAR(CurrProfitMargin);
                        IF ((Invoices - Credits) + (exp_Order - Exp_CR) - (Invoices_AP - debit)) <> 0 THEN
                            CurrProfitPer := ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))) / ((Invoices - Credits) + (exp_Order - Exp_CR) - (Invoices_AP - debit)) * (100);
                        IF ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit))) <> 0 THEN
                            CurrProfitMargin := ((Invoices - Credits) - ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit)))) / ((Invoices_AP - debit) + ((exp_Order - Exp_CR) - (Invoices_AP - debit))) * (100);
                        //Pradeep@BEG----End------12/04/2020
                        //Pradeep@BEG----Start----12/04/2020
                        CLEAR(BookingProfitPer);
                        CLEAR(BookingProfitMargin);
                        IF ((TobeInvoice + CRAmtstaging) <> 0) THEN
                            BookingProfitPer := ((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) / (TobeInvoice + CRAmtstaging) * (100);
                        IF ((PurchInvStg + PurchDBstg) <> 0) THEN
                            BookingProfitMargin := ((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) / (PurchInvStg + PurchDBstg) * (100);
                        //Pradeep@BEG----End------12/04/2020
                    END; //USD

                    //Summary

                    //Summary

                    Setfilter_AR();
                    InsertAppliedAR(B_ID);  //Pradeep@BEG---18/11/2020
                    Setfilter_AP();
                    Setfilter_Voucher();
                    CurrPage.UPDATE(FALSE);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        B_ID := '';
        B_Name := '';
        T_Date := 0D;
        S_Person := '';
        AgentName := '';
        AED := TRUE;
    end;

    var
        recTour: Record "Tour Window";
        RecStaging: Record "Staging Table";
        RecStaging2: Record "Staging Table";
        RecCust: Record Customer;
        RecSalesCR_AR: Record "Sales Cr.Memo Header";
        RecSalesInv: Record "Sales Invoice Header";
        RecTourWin: Record "Tour window Transaction";
        RecTourWin1: Record "Tour window Transaction";
        RecTourWin2: Record "Tour window Transaction";
        RecTourWin3: Record "Tour window Transaction";
        RecCLE: Record "Cust. Ledger Entry";
        RecCLE1: Record "Cust. Ledger Entry";
        RecCLE2: Record "Cust. Ledger Entry";
        RecSalesCR: Record "Sales Cr.Memo Header";
        recGL: Record "General Ledger Setup";
        RecDCLE: Record "Detailed Cust. Ledg. Entry";
        RecVLE: Record "Vendor Ledger Entry";
        RecVend: Record Vendor;
        RecPurchInv: Record "Purch. Inv. Header";
        RecPurchCR: Record "Purch. Cr. Memo Hdr.";
        RecPurchCR_AP: Record "Purch. Cr. Memo Hdr.";
        RecDVLE: Record "Detailed Vendor Ledg. Entry";
        RecPostDef: Record "Purchase Header - Staging";
        RecPurchStage: Record "Purchase Line - Staging";
        RecPurchStage1: Record "Purchase Line - Staging";
        RecPurchStage1_CR: Record "Purchase Line - Staging";
        RecPurchStage2: Record "Purchase Line - Staging";
        RecPurchStage3: Record "Purchase Line - Staging";
        recPurchInvLine: Record "Purch. Inv. Line";
        RecPurchCRLine: Record "Purch. Cr. Memo Line";
        recSales: Record "Sales Invoice Header";
        RecSalCR: Record "Sales Cr.Memo Header";
        recSalCLE: Record "Cust. Ledger Entry";
        recStageSales: Record "Staging Table";
        recPurch: Record "Purch. Inv. Header";
        recPurCR: Record "Purch. Cr. Memo Hdr.";
        recpurstage: Record "Purchase Line - Staging";
        recpurstage_CR: Record "Purchase Line - Staging";
        recpurVLE: Record "Vendor Ledger Entry";
        recPIVLine: Record "Purch. Inv. Line";
        RecPurchCRLine_AP: Record "Purch. Cr. Memo Line";
        recVLEPayment: Record "Vendor Ledger Entry";
        recCLEPayment: Record "Cust. Ledger Entry";
        recCLErcpt: Record "Cust. Ledger Entry";
        recUser: Record User;
        CurExp: Decimal;
        TotAR: Decimal;
        AED: Boolean;
        USD: Boolean;
        B_Name: Text[100];
        AgentName: Text[100];
        T_Date: Date;
        S_Person: Code[30];
        B_ID: Code[30];
        AppAmt: Decimal;
        Amt: Decimal;
        Amt_CR: Decimal;
        Amt1: Decimal;
        Amt2: Decimal;
        Amt3: Decimal;
        Amt3_CR: Decimal;
        OrderAmt: Decimal;
        OrderCR: Decimal;
        CostVATOrder: Decimal;
        CostVATCR: Decimal;
        VATLinkOrder: Decimal;
        VATLinkCR: Decimal;
        Amt4: Decimal;
        PrevDoc: Code[30];
        InvAmt: Decimal;
        TotTax: Decimal;
        TotTax_CR: Decimal;
        "//Summary": Decimal;
        Invoices: Decimal;
        Credits: Decimal;
        AppliedSales: Decimal;
        CashDue: Decimal;
        TobeInvoice: Decimal;
        "//CReditors": Integer;
        Invoices_AP: Decimal;
        debit: Decimal;
        exp_Order: Decimal;
        Exp_CR: Decimal;
        AppliedAmt_AP: Decimal;
        R_Amt: Decimal;
        ProfitPer: Decimal;
        MarginPer: Decimal;
        ProfitPer1: Decimal;
        MarginPer1: Decimal;
        PValue: Decimal;
        VoucherUnder: Decimal;
        Retail: Decimal;
        Less: Decimal;
        Commission: Decimal;
        DocType: Option " ","Order","Credit Memo";
        decInv: Decimal;
        decCR: Decimal;
        decPayment: Decimal;
        decGrandTotalAR: Decimal;
        decInvAP: Decimal;
        decCRAP: Decimal;
        decPaymentAP: Decimal;
        decGrandTotalAp: Decimal;
        decInvVOC: Decimal;
        decCRVOC: Decimal;
        decGrandTotalVoucher: Decimal;
        CRAmtstaging: Decimal;
        PurchInvStg: Decimal;
        PurchDBstg: Decimal;
        BookingProfitPer: Decimal;
        BookingProfitMargin: Decimal;
        CurrProfitPer: Decimal;
        CurrProfitMargin: Decimal;

    local procedure Setfilter_AR()
    begin
        recGL.GET();
        RecTourWin.RESET();
        IF RecTourWin.FINDLAST() THEN;
        IF AED = TRUE THEN BEGIN
            RecSalesInv.RESET();
            RecSalesInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesInv.FINDSET() THEN
                REPEAT
                    RecSalesInv.CALCFIELDS(RecSalesInv."Amount Including VAT", RecSalesInv.Amount);
                    // RecTourWin.RESET;

                    RecTourWin.INIT();
                    RecTourWin.Agent := RecSalesInv."Sell-to Customer No.";
                    RecTourWin.Date := RecSalesInv."Posting Date";
                    RecTourWin.Reference := RecSalesInv."No.";
                    RecTourWin.Apply := RecSalesInv."No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                    RecTourWin.Currency := RecSalesInv."Currency Code";
                    RecTourWin.Trans_Amount := RecSalesInv.Amount;
                    RecTourWin."Trans Amount Incl VAT" := RecSalesInv."Amount Including VAT";

                    /*RecCLE.RESET;
                    RecCLE.SETRANGE("Document No.",RecSalesInv."No.");
                    IF RecCLE.FINDSET THEN;

                    RecSalesCR.RESET;
                    RecSalesCR.SETRANGE("Applies-to Doc. No.",RecSalesInv."No.");
                    IF RecSalesCR.FINDSET THEN;
                    RecSalesCR.CALCFIELDS(RecSalesCR.Amount,RecSalesCR."Amount Including VAT");*/

                    RecTourWin."Total AR" := RecSalesInv."Amount Including VAT";// - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecTourWin."Booking ID" := B_ID;

                    RecTourWin.Audit := 'Invoice ' + RecTourWin.Reference;
                    RecTourWin."User ID" := RecSalesInv."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecSalesInv."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";

                    RecTourWin.INSERT();
                    //Payment Entry
                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDCLE.RESET();
                        RecDCLE.SETRANGE("Entry Type", RecDCLE."Entry Type"::Application);
                        RecDCLE.SETFILTER("Document Type", '<>%1', RecDCLE."Document Type"::"Credit Memo");
                        RecDCLE.SETRANGE(Unapplied, FALSE);
                        // RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
                        RecDCLE.SETRANGE("Cust. Ledger Entry No.", RecCLE."Entry No.");
                        IF RecDCLE.FINDSET() THEN
                            REPEAT
                                AppAmt += ABS(RecDCLE.Amount);
                                IF RecTourWin.FINDLAST() THEN;
                                RecTourWin.INIT();
                                RecTourWin.Agent := RecCLE."Customer No.";
                                RecTourWin.Date := RecDCLE."Posting Date";
                                RecTourWin.Reference := RecDCLE."Document No.";
                                RecTourWin.Apply := RecSalesInv."No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                                RecTourWin.Currency := RecDCLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDCLE.Amount;
                                RecTourWin."Trans Amount Incl VAT" := RecDCLE.Amount;
                                RecTourWin."Total AR" := (RecDCLE.Amount); //RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecDCLE.Amount));
                                RecTourWin.TransNo += 1;
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin."Entry No." := RecDCLE."Entry No.";
                                TotAR += RecTourWin."Total AR";
                                RecTourWin.Audit := 'Payment ' + RecTourWin.Reference;
                                RecTourWin."User ID" := RecDCLE."User ID";
                                recUser.RESET();
                                recUser.SETRANGE("User Name", RecDCLE."User ID");
                                IF recUser.FINDSET() THEN;
                                RecTourWin."User Name" := recUser."Full Name";
                                recCLEPayment.RESET();
                                recCLEPayment.SETRANGE("Entry No.", RecDCLE."Applied Cust. Ledger Entry No.");
                                IF recCLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recCLEPayment."Payment Method Code";
                                RecTourWin.INSERT();
                            UNTIL RecDCLE.NEXT() = 0;
                    END;
                UNTIL RecSalesInv.NEXT() = 0;

            //CR
            IF RecTourWin.FINDLAST() THEN;
            RecSalesCR_AR.RESET();
            RecSalesCR_AR.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesCR_AR.FINDSET() THEN
                REPEAT
                    RecSalesCR_AR.CALCFIELDS(RecSalesCR_AR."Amount Including VAT", RecSalesCR_AR.Amount);
                    //    RecTourWin.RESET;
                    RecTourWin.INIT();
                    RecTourWin.Agent := RecSalesCR_AR."Sell-to Customer No.";
                    RecTourWin.Date := RecSalesCR_AR."Posting Date";
                    RecTourWin.Reference := RecSalesCR_AR."No.";
                    RecTourWin.Apply := RecSalesCR_AR."Applies-to Doc. No.";
                    RecTourWin.Tran_Type := 'Credit Memo';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                    RecTourWin.Currency := RecSalesCR_AR."Currency Code";
                    RecTourWin.Trans_Amount := RecSalesCR_AR.Amount;
                    RecTourWin."Trans Amount Incl VAT" := RecSalesCR_AR."Amount Including VAT";

                    /* RecCLE.RESET;
                     RecCLE.SETRANGE("Document No.",RecSalesInv."No.");
                     IF RecCLE.FINDSET THEN;

                     RecSalesCR.RESET;
                     RecSalesCR.SETRANGE("Applies-to Doc. No.",RecSalesInv."No.");
                     IF RecSalesCR.FINDSET THEN;
                     RecSalesCR.CALCFIELDS(RecSalesCR.Amount,RecSalesCR."Amount Including VAT");*/

                    RecTourWin."Total AR" := RecSalesCR_AR."Amount Including VAT";// RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.Audit := 'CR Memo ' + RecTourWin.Reference;
                    RecTourWin."User ID" := RecSalesCR_AR."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecSalesCR_AR."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";
                    RecTourWin.INSERT();
                UNTIL RecSalesCR_AR.NEXT() = 0;

            //CR End;
        END;

        //AED

        //USD

        IF USD = TRUE THEN BEGIN
            IF RecTourWin.FINDLAST() THEN;
            RecSalesInv.RESET();
            RecSalesInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesInv.FINDSET THEN
                REPEAT
                    RecSalesInv.CALCFIELDS(RecSalesInv."Amount Including VAT", RecSalesInv.Amount);
                    // RecTourWin.RESET;

                    RecTourWin.INIT();
                    RecTourWin.Agent := RecSalesInv."Sell-to Customer No.";
                    RecTourWin.Date := RecSalesInv."Posting Date";
                    RecTourWin.Reference := RecSalesInv."No.";
                    RecTourWin.Apply := RecSalesInv."No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                    RecTourWin.Currency := RecSalesInv."Currency Code";
                    RecTourWin.Trans_Amount := RecSalesInv.Amount / recGL."Currency Conversion Value-USD";
                    RecTourWin."Trans Amount Incl VAT" := RecSalesInv."Amount Including VAT" / recGL."Currency Conversion Value-USD";

                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN;

                    RecSalesCR.RESET();
                    RecSalesCR.SETRANGE("Applies-to Doc. No.", RecSalesInv."No.");
                    IF RecSalesCR.FINDSET() THEN;
                    RecSalesCR.CALCFIELDS(RecSalesCR.Amount, RecSalesCR."Amount Including VAT");

                    RecTourWin."Total AR" := (RecSalesInv."Amount Including VAT") / recGL."Currency Conversion Value-USD"; // - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"))) /recGL."Currency Conversion Value-USD";

                    RecTourWin.TransNo += 1;
                    RecTourWin.Audit := 'Invoice ' + RecTourWin.Reference;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecSalesInv."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecSalesInv."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";
                    RecTourWin.INSERT();
                    //Payment Entry
                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDCLE.RESET();
                        RecDCLE.SETRANGE("Entry Type", RecDCLE."Entry Type"::Application);
                        RecDCLE.SETFILTER("Document Type", '<>%1', RecDCLE."Document Type"::"Credit Memo");
                        RecDCLE.SETRANGE(Unapplied, FALSE);
                        // RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
                        RecDCLE.SETRANGE("Cust. Ledger Entry No.", RecCLE."Entry No.");
                        IF RecDCLE.FINDSET() THEN
                            REPEAT
                                AppAmt += (ABS(RecDCLE.Amount)) / recGL."Currency Conversion Value-USD";
                                ;
                                RecTourWin.INIT();
                                RecTourWin.Agent := RecCLE."Customer No.";
                                RecTourWin.Date := RecDCLE."Posting Date";
                                RecTourWin.Reference := RecDCLE."Document No.";
                                RecTourWin.Apply := RecSalesInv."No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                                RecTourWin.Currency := RecDCLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDCLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Trans Amount Incl VAT" := RecDCLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Total AR" := (RecDCLE.Amount) / recGL."Currency Conversion Value-USD";//(RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecDCLE.Amount))) /recGL."Currency Conversion Value-USD";
                                RecTourWin.TransNo += 1;
                                RecTourWin."Entry No." := RecDCLE."Entry No.";
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin.Audit := 'Payment ' + RecTourWin.Reference;
                                RecTourWin."User ID" := RecDCLE."User ID";
                                recUser.RESET();
                                recUser.SETRANGE("User Name", RecDCLE."User ID");
                                IF recUser.FINDSET() THEN;
                                RecTourWin."User Name" := recUser."Full Name";
                                recCLEPayment.RESET();
                                recCLEPayment.SETRANGE("Entry No.", RecDCLE."Applied Cust. Ledger Entry No.");
                                IF recCLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recCLEPayment."Payment Method Code";
                                RecTourWin.INSERT();
                            UNTIL RecDCLE.NEXT() = 0;
                    END;
                UNTIL RecSalesInv.NEXT() = 0;
            IF RecTourWin.FINDLAST() THEN;
            RecSalesCR_AR.RESET();
            RecSalesCR_AR.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesCR_AR.FINDSET() THEN
                REPEAT
                    RecSalesCR_AR.CALCFIELDS(RecSalesCR_AR."Amount Including VAT", RecSalesCR_AR.Amount);
                    //  RecTourWin.RESET;
                    RecTourWin.INIT();
                    RecTourWin.Agent := RecSalesCR_AR."Sell-to Customer No.";
                    RecTourWin.Date := RecSalesCR_AR."Posting Date";
                    RecTourWin.Reference := RecSalesCR_AR."No.";
                    RecTourWin.Apply := RecSalesCR_AR."Applies-to Doc. No.";
                    RecTourWin.Tran_Type := 'Credit Memo';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Sales;
                    RecTourWin.Currency := RecSalesCR_AR."Currency Code";
                    RecTourWin.Trans_Amount := RecSalesCR_AR.Amount;
                    RecTourWin."Trans Amount Incl VAT" := RecSalesCR_AR."Amount Including VAT";
                    RecTourWin.Audit := 'CR Memo ' + RecTourWin.Reference;

                    /* RecCLE.RESET;
                     RecCLE.SETRANGE("Document No.",RecSalesInv."No.");
                     IF RecCLE.FINDSET THEN;

                     RecSalesCR.RESET;
                     RecSalesCR.SETRANGE("Applies-to Doc. No.",RecSalesInv."No.");
                     IF RecSalesCR.FINDSET THEN;
                     RecSalesCR.CALCFIELDS(RecSalesCR.Amount,RecSalesCR."Amount Including VAT");*/

                    RecTourWin."Total AR" := RecSalesCR_AR."Amount Including VAT";// RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecSalesCR_AR."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecSalesCR_AR."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";

                    RecTourWin.INSERT();
                UNTIL RecSalesCR_AR.NEXT() = 0;

            //CR End;
        END;

        decInv := 0;
        decCR := 0;
        decPayment := 0;
        decGrandTotalAR := 0;
        RecTourWin1.RESET();
        RecTourWin1.SETRANGE("Document Type", RecTourWin1."Document Type"::Sales);
        RecTourWin1.SETRANGE("Booking ID", B_ID);
        RecTourWin1.SETRANGE(Tran_Type, 'Invoice');
        IF RecTourWin1.FINDSET() THEN
            REPEAT
                decInv += RecTourWin1."Total AR";
            UNTIL RecTourWin1.NEXT() = 0;

        RecTourWin1.RESET();
        RecTourWin1.SETRANGE("Document Type", RecTourWin1."Document Type"::Sales);
        RecTourWin1.SETRANGE("Booking ID", B_ID);
        RecTourWin1.SETRANGE(Tran_Type, 'Credit Memo');
        IF RecTourWin1.FINDSET() THEN
            REPEAT
                decCR += RecTourWin1."Total AR";
            UNTIL RecTourWin1.NEXT() = 0;

        RecTourWin1.RESET();
        RecTourWin1.SETRANGE("Document Type", RecTourWin1."Document Type"::Sales);
        RecTourWin1.SETRANGE("Booking ID", B_ID);
        RecTourWin1.SETRANGE(Tran_Type, 'Payment');
        IF RecTourWin1.FINDSET() THEN
            REPEAT
                decPayment += ABS(RecTourWin1."Total AR");
            UNTIL RecTourWin1.NEXT() = 0;
        IF USD = TRUE THEN
            decGrandTotalAR := (decInv - (decCR + (decPayment))) / recGL."Currency Conversion Value-USD"
        ELSE
            decGrandTotalAR := decInv - (decCR + (decPayment));
    end;

    local procedure InsertAppliedAR(BookingID: Code[50])
    var
        recTWT: Record "Tour window Transaction";
        recCLEar: Record "Cust. Ledger Entry";
        recCLEinsert: Record "Detailed Cust. Ledg. Entry";
        LastTransNo: Integer;
    begin
        //Pradeep@BEG----18/11/2020----Start
        recTWT.RESET();
        CLEAR(LastTransNo);
        recTWT.SETFILTER(TransNo, '>%1', 0);
        IF recTWT.FINDLAST() THEN
            LastTransNo := recTWT.TransNo + 1;

        recGL.GET();
        recCLEar.RESET();
        recCLEar.SETRANGE("Booking ID Filter", BookingID);
        recCLEar.SETRANGE("Document Type", recCLEar."Document Type"::"Credit Memo");
        IF recCLEar.FINDSET() THEN
            REPEAT
                recCLEinsert.RESET();
                recCLEinsert.SETRANGE("Cust. Ledger Entry No.", recCLEar."Entry No.");
                recCLEinsert.SETRANGE("Entry Type", recCLEinsert."Entry Type"::Application);
                IF recCLEinsert.FINDSET() THEN
                    REPEAT
                        recTWT.RESET();
                        recTWT.INIT();
                        recTWT.TransNo := LastTransNo;
                        recTWT."Document Type" := recTWT."Document Type"::"Applied Credit Memo-AR";
                        recTWT.Agent := recCLEinsert."Customer No.";
                        recTWT.Date := recCLEinsert."Posting Date";
                        recTWT.Reference := recCLEar."Document No.";
                        recTWT.Apply := recCLEinsert."Document No.";
                        recTWT.Tran_Type := 'AR-CR-Applied';
                        IF AED = TRUE THEN BEGIN
                            recTWT.Currency := recCLEinsert."Currency Code";
                            recTWT.Trans_Amount := recCLEinsert.Amount;
                            recTWT."Trans Amount Incl VAT" := recCLEinsert.Amount;
                            recTWT."Total AR" := recCLEinsert.Amount;
                        END;
                        IF USD = TRUE THEN BEGIN
                            recTWT.Currency := 'USD';
                            recTWT.Trans_Amount := recCLEinsert.Amount / recGL."Currency Conversion Value-USD";
                            recTWT."Trans Amount Incl VAT" := recCLEinsert.Amount / recGL."Currency Conversion Value-USD";
                            recTWT."Total AR" := recCLEinsert.Amount / recGL."Currency Conversion Value-USD";
                        END;

                        recTWT."Booking ID" := CopyStr(BookingID, 1, 30);
                        recTWT.Audit := Format(CopyStr('AR-CR-Applied ' + recCLEinsert."Document No.", 1, 30));
                        recTWT."User ID" := CopyStr(recCLEinsert."User ID", 1, 30);
                        recUser.RESET();
                        recUser.SETRANGE("User Name", recCLEinsert."User ID");
                        IF recUser.FINDFIRST() THEN;
                        recTWT."User Name" := CopyStr(recUser."Full Name", 1, 50);

                        recTWT.INSERT();
                        LastTransNo += 1;
                    UNTIL recCLEinsert.NEXT() = 0;
            UNTIL recCLEar.NEXT() = 0;
        //Pradeep@BEG----18/11/2020----End
    end;

    local procedure Setfilter_AP()
    begin
        recGL.GET();
        IF AED = TRUE THEN BEGIN
            IF RecTourWin.FINDLAST() THEN;
            RecPurchInv.RESET();
            RecPurchInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchInv.FINDSET() THEN
                REPEAT
                    RecPurchInv.CALCFIELDS(RecPurchInv."Amount Including VAT", RecPurchInv.Amount);
                    //  RecTourWin.RESET;
                    RecTourWin.INIT();
                    //RecTourWin.Supplier := RecPurchInv."Buy-from Vendor No.";    //Commented by Pradeep@BEG----12/04/2020
                    RecTourWin.Supplier := RecPurchInv."Pay-to Vendor No.";        //Pradeep@BEG----12/04/2020
                    RecTourWin.Date := RecPurchInv."Posting Date";

                    RecTourWin.Reference := RecPurchInv."No.";
                    RecTourWin.Apply := RecPurchInv."Vendor Invoice No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchInv."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchInv.Amount;
                    RecTourWin.Audit := 'Invoice ' + RecTourWin.Reference;
                    RecTourWin."Trans Amount Incl VAT" := RecPurchInv."Amount Including VAT";

                    /*RecVLE.RESET;
                    RecVLE.SETRANGE("Document No.",RecPurchInv."No.");
                    IF RecVLE.FINDSET THEN;

                    RecPurchCR.RESET;
                    RecPurchCR.SETRANGE("Applies-to Doc. No.",RecPurchInv."No.");
                    IF RecPurchCR.FINDSET THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount,RecPurchCR."Amount Including VAT");
                    */
                    RecTourWin."Total AP" := RecPurchInv."Amount Including VAT";// - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecPurchInv.CALCFIELDS("Customized PO No.");
                    RecTourWin."Customize PO No." := RecPurchInv."Customized PO No.";
                    recPIVLine.RESET();
                    recPIVLine.SETRANGE("Document No.", RecPurchInv."No.");
                    IF recPIVLine.FINDSET() THEN
                        RecTourWin."Customize PO Line No." := recPIVLine."Customised PO Line No.";
                    RecTourWin.Voucher := recPIVLine."Voucher No Filter";
                    // RecTourWin."Customize PO Line No." := RecPurchInv.
                    RecTourWin."VAT Amount Linked" := RecPurchInv."Amount Including VAT" - RecPurchInv.Amount;
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchInv."Customized PO No.");
                    IF RecPostDef.FINDSET() THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;
                    RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecPurchInv."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecPurchInv."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";

                    RecTourWin.INSERT;

                    //Payment Entry
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDVLE.RESET();
                        RecDVLE.SETRANGE("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SETFILTER("Document Type", '<>%1', RecDVLE."Document Type"::"Credit Memo");
                        RecDVLE.SETRANGE(Unapplied, FALSE);
                        //  RecDVLE.SETRANGE("Applied Vend. Ledger Entry No.",RecVLE."Closed by Entry No.");
                        RecDVLE.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                        IF RecDVLE.FINDSET THEN
                            REPEAT
                                AppAmt += ABS(RecDVLE.Amount);
                                RecTourWin.INIT;
                                RecTourWin.Supplier := RecVLE."Vendor No.";
                                RecTourWin.Date := RecDVLE."Posting Date";
                                RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                                RecTourWin.Reference := RecDVLE."Document No.";
                                RecTourWin.Apply := RecPurchInv."Vendor Invoice No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                                RecTourWin.Currency := RecDVLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDVLE.Amount;
                                RecTourWin."Trans Amount Incl VAT" := RecDVLE.Amount;
                                RecTourWin."Total AP" := (RecDVLE.Amount);// - (RecPurchCR."Amount Including VAT" + ABS(RecDVLE.Amount));
                                RecTourWin.TransNo += 1;
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin.Audit := 'Payment ' + RecTourWin.Reference;
                                RecTourWin."Entry No." := RecDVLE."Entry No.";
                                RecTourWin."User ID" := RecDVLE."User ID";
                                recUser.RESET();
                                recUser.SETRANGE("User Name", RecDVLE."User ID");
                                IF recUser.FINDSET() THEN;
                                RecTourWin."User Name" := recUser."Full Name";
                                recVLEPayment.RESET();
                                recVLEPayment.SETRANGE("Entry No.", RecDVLE."Applied Vend. Ledger Entry No.");
                                IF recVLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recVLEPayment."Payment Method Code";
                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                    END;
                UNTIL RecPurchInv.NEXT() = 0;

            //CR()
            IF RecTourWin.FINDLAST() THEN;
            RecPurchCR_AP.RESET();
            RecPurchCR_AP.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchCR_AP.FINDSET() THEN
                REPEAT
                    RecPurchCR_AP.CALCFIELDS(RecPurchCR_AP."Amount Including VAT", RecPurchCR_AP.Amount);
                    //  RecTourWin.RESET;
                    RecTourWin.INIT();
                    //RecTourWin.Supplier := RecPurchCR_AP."Buy-from Vendor No.";   //Commented by Pradeep@BEG----12/04/2020
                    RecTourWin.Supplier := RecPurchCR_AP."Pay-to Vendor No.";       //Pradeep@BEG----12/04/2020
                    RecTourWin.Date := RecPurchCR_AP."Posting Date";
                    RecTourWin.Reference := RecPurchCR_AP."No.";

                    RecTourWin.Apply := RecPurchCR_AP."Applies-to Doc. No.";
                    RecTourWin.Tran_Type := 'Credit Memo';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchCR_AP."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchCR_AP.Amount;
                    RecTourWin.Audit := 'CR Memo ' + RecTourWin.Reference;

                    RecTourWin."Trans Amount Incl VAT" := RecPurchCR_AP."Amount Including VAT";

                    /*RecVLE.RESET;
                    RecVLE.SETRANGE("Document No.",RecPurchInv."No.");
                    IF RecVLE.FINDSET THEN;

                    RecPurchCR.RESET;
                    RecPurchCR.SETRANGE("Applies-to Doc. No.",RecPurchInv."No.");
                    IF RecPurchCR.FINDSET THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount,RecPurchCR."Amount Including VAT");
                    */
                    RecTourWin."Total AP" := RecPurchCR_AP."Amount Including VAT";// - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecPurchCRLine_AP.RESET();
                    RecPurchCRLine_AP.SETRANGE("Document No.", RecPurchCR_AP."No.");
                    IF RecPurchCRLine_AP.FINDSET() THEN;
                    RecTourWin."Customize PO No." := RecPurchCRLine_AP."Customised PO No.";
                    RecTourWin."Customize PO Line No." := RecPurchCRLine_AP."Customised PO Line No.";
                    RecTourWin.Voucher := RecPurchCRLine_AP."Voucher No Filter";
                    RecTourWin."VAT Amount Linked" := RecPurchCR_AP."Amount Including VAT" - RecPurchCR_AP.Amount;
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchCRLine_AP."Customised PO No.");
                    IF RecPostDef.FINDSET() THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;
                    RecTourWin.Voucher := RecPurchCR_AP."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecPurchCR_AP."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecPurchCR_AP."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";

                    RecTourWin.INSERT();
                UNTIL RecPurchCR_AP.NEXT() = 0;

            //CR End;
        END;
        //AED

        //USD

        IF USD = TRUE THEN BEGIN
            IF RecTourWin.FINDLAST() THEN;
            RecPurchInv.RESET();
            RecPurchInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchInv.FINDSET() THEN
                REPEAT
                    RecPurchInv.CALCFIELDS(RecPurchInv."Amount Including VAT", RecPurchInv.Amount);
                    // RecTourWin.RESET;
                    RecTourWin.INIT();
                    //RecTourWin.Supplier := RecPurchInv."Buy-from Vendor No.";  //Commented by Pradeep@BEG----12/04/2020
                    RecTourWin.Supplier := RecPurchInv."Pay-to Vendor No.";      //Pradeep@BEG----12/04/2020
                    RecTourWin.Date := RecPurchInv."Posting Date";
                    RecTourWin.Reference := RecPurchInv."No.";
                    RecTourWin.Apply := RecPurchInv."Vendor Invoice No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchInv."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchInv.Amount / recGL."Currency Conversion Value-USD";
                    RecTourWin.Audit := 'Invoice ' + RecTourWin.Reference;
                    RecTourWin."Trans Amount Incl VAT" := RecPurchInv."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN;

                    RecPurchCR.RESET();
                    RecPurchCR.SETRANGE("Applies-to Doc. No.", RecPurchInv."No.");
                    IF RecPurchCR.FINDSET() THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount, RecPurchCR."Amount Including VAT");
                    RecTourWin."Total AP" := (RecPurchInv."Amount Including VAT");// - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"))) /recGL."Currency Conversion Value-USD";
                    RecTourWin.TransNo += 1;
                    RecPurchInv.CALCFIELDS("Customized PO No.");
                    RecTourWin."Customize PO No." := RecPurchInv."Customized PO No.";
                    recPIVLine.RESET();
                    recPIVLine.SETRANGE("Document No.", RecPurchInv."No.");
                    IF recPIVLine.FINDSET() THEN
                        RecTourWin."Customize PO Line No." := recPIVLine."Customised PO Line No.";
                    RecTourWin.Voucher := recPIVLine."Voucher No Filter";
                    RecTourWin."VAT Amount Linked" := (RecPurchInv."Amount Including VAT" - RecPurchInv.Amount) / recGL."Currency Conversion Value-USD";
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchInv."Customized PO No.");
                    IF RecPostDef.FINDSET() THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;

                    RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecPurchInv."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecPurchInv."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";
                    RecTourWin.INSERT();
                    //Payment Entry
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN BEGIN
                        // REPEAT
                        AppAmt := 0;
                        RecDVLE.RESET();
                        RecDVLE.SETRANGE("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SETFILTER("Document Type", '<>%1', RecDVLE."Document Type"::"Credit Memo");
                        RecDVLE.SETRANGE(Unapplied, FALSE);
                        //  RecDVLE.SETRANGE("Applied Vend. Ledger Entry No.",RecVLE."Closed by Entry No.");
                        RecDVLE.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                        IF RecDVLE.FINDSET() THEN
                            REPEAT
                                AppAmt += (ABS(RecDVLE.Amount)) / recGL."Currency Conversion Value-USD";
                                RecTourWin.INIT();
                                RecTourWin.Agent := RecVLE."Vendor No.";
                                RecTourWin.Date := RecDVLE."Posting Date";
                                RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                                RecTourWin.Reference := RecDVLE."Document No.";
                                RecTourWin.Apply := RecPurchInv."No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                                RecTourWin.Currency := RecDVLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDVLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Trans Amount Incl VAT" := RecDVLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Total AP" := (RecDVLE.Amount) / recGL."Currency Conversion Value-USD"; //(RecPurchInv."Amount Including VAT");// - (RecPurchCR."Amount Including VAT" + ABS(RecDVLE.Amount))) /recGL."Currency Conversion Value-USD";
                                RecTourWin.TransNo += 1;
                                RecTourWin."Entry No." := RecDVLE."Entry No.";
                                RecTourWin.Audit := 'Payment ' + RecTourWin.Reference;
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin."User ID" := RecDVLE."User ID";
                                recUser.RESET();
                                recUser.SETRANGE("User Name", RecDVLE."User ID");
                                IF recUser.FINDSET() THEN;
                                RecTourWin."User Name" := recUser."Full Name";
                                recVLEPayment.RESET();
                                recVLEPayment.SETRANGE("Entry No.", RecDVLE."Applied Vend. Ledger Entry No.");
                                IF recVLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recVLEPayment."Payment Method Code";

                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                        //    UNTIL RecPurchInv.NEXT = 0;
                    END;
                UNTIL RecPurchInv.NEXT = 0;

            //CR
            IF RecTourWin.FINDLAST() THEN;
            RecPurchCR_AP.RESET();
            RecPurchCR_AP.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchCR_AP.FINDSET() THEN
                REPEAT
                    RecPurchCR_AP.CALCFIELDS(RecPurchCR_AP."Amount Including VAT", RecPurchCR_AP.Amount);
                    //  RecTourWin.RESET;
                    RecTourWin.INIT();
                    //RecTourWin.Supplier := RecPurchCR_AP."Buy-from Vendor No.";   //Commented by Pradeep@BEG----12/04/2020
                    RecTourWin.Supplier := RecPurchCR_AP."Pay-to Vendor No.";        //Pradeep@BEG----12/04/2020
                    RecTourWin.Date := RecPurchCR_AP."Posting Date";
                    RecTourWin.Reference := RecPurchCR_AP."No.";
                    RecTourWin.Apply := RecPurchCR_AP."Applies-to Doc. No.";
                    RecTourWin.Tran_Type := 'Credit Memo';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchCR_AP."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchCR_AP.Amount / recGL."Currency Conversion Value-USD";
                    RecTourWin.Audit := 'CR Memo ' + RecTourWin.Reference;

                    RecTourWin."Trans Amount Incl VAT" := RecPurchCR_AP."Amount Including VAT" / recGL."Currency Conversion Value-USD";

                    /*RecVLE.RESET;
                    RecVLE.SETRANGE("Document No.",RecPurchInv."No.");
                    IF RecVLE.FINDSET THEN;

                    RecPurchCR.RESET;
                    RecPurchCR.SETRANGE("Applies-to Doc. No.",RecPurchInv."No.");
                    IF RecPurchCR.FINDSET THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount,RecPurchCR."Amount Including VAT");
                    */
                    RecTourWin."Total AP" := RecPurchCR_AP."Amount Including VAT" / recGL."Currency Conversion Value-USD";// - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"));

                    RecTourWin.TransNo += 1;
                    RecPurchCRLine_AP.RESET();
                    RecPurchCRLine_AP.SETRANGE("Document No.", RecPurchCR_AP."No.");
                    IF RecPurchCRLine_AP.FINDSET THEN;
                    RecTourWin."Customize PO No." := RecPurchCRLine_AP."Customised PO No.";
                    RecTourWin."Customize PO Line No." := RecPurchCRLine_AP."Customised PO Line No.";
                    RecTourWin.Voucher := RecPurchCRLine_AP."Voucher No Filter";
                    RecTourWin."VAT Amount Linked" := (RecPurchCR_AP."Amount Including VAT" - RecPurchCR_AP.Amount) / recGL."Currency Conversion Value-USD";
                    RecPostDef.RESET;
                    RecPostDef.SETRANGE("No.", RecPurchCRLine_AP."Customised PO No.");
                    IF RecPostDef.FINDSET THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;
                    RecTourWin.Voucher := RecPurchCR_AP."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin."User ID" := RecPurchCR_AP."User ID";
                    recUser.RESET();
                    recUser.SETRANGE("User Name", RecPurchCR_AP."User ID");
                    IF recUser.FINDSET() THEN;
                    RecTourWin."User Name" := recUser."Full Name";
                    RecTourWin.INSERT();
                UNTIL RecPurchCR_AP.NEXT() = 0;

            //CR End;
        END;
        //USD
        decInvAP := 0;
        decCRAP := 0;
        decPaymentAP := 0;
        decGrandTotalAp := 0;
        RecTourWin2.RESET();
        RecTourWin2.SETRANGE("Document Type", RecTourWin2."Document Type"::Purchase);
        RecTourWin2.SETRANGE("Booking ID", B_ID);
        RecTourWin2.SETRANGE(Tran_Type, 'Invoice');
        IF RecTourWin2.FINDSET() THEN
            REPEAT
                decInvAP += RecTourWin2."Total AP";
            UNTIL RecTourWin2.NEXT() = 0;

        RecTourWin2.RESET();
        RecTourWin2.SETRANGE("Document Type", RecTourWin2."Document Type"::Purchase);
        RecTourWin2.SETRANGE("Booking ID", B_ID);
        RecTourWin2.SETRANGE(Tran_Type, 'Credit Memo');
        IF RecTourWin2.FINDSET() THEN
            REPEAT
                decCRAP += RecTourWin2."Total AP";
            UNTIL RecTourWin1.NEXT() = 0;

        RecTourWin2.RESET();
        RecTourWin2.SETRANGE("Document Type", RecTourWin2."Document Type"::Purchase);
        RecTourWin2.SETRANGE("Booking ID", B_ID);
        RecTourWin2.SETRANGE(Tran_Type, 'Payment');
        IF RecTourWin2.FINDSET() THEN
            REPEAT
                decPaymentAP += ABS(RecTourWin2."Total AP");
            UNTIL RecTourWin1.NEXT() = 0;

        IF USD = TRUE THEN
            decGrandTotalAp := (decInvAP - (decCRAP + decPaymentAP)) / recGL."Currency Conversion Value-USD"
        ELSE
            decGrandTotalAp := decInvAP - (decCRAP + decPaymentAP);
    end;

    local procedure Setfilter_Voucher()
    begin
        recGL.GET();
        IF RecTourWin.FINDLAST() THEN;
        PrevDoc := '';
        DocType := DocType::" ";
        IF AED = TRUE THEN BEGIN
            RecPurchStage.RESET;
            RecPurchStage.SETRANGE(BookingRef_ID, B_ID);
            IF RecPurchStage.FINDSET THEN
                RecPurchStage.SETCURRENTKEY("Voucher No Filter");

            REPEAT
                IF (PrevDoc <> RecPurchStage."Voucher No Filter") OR (DocType <> RecPurchStage."Document Type".AsInteger()) THEN BEGIN

                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order then
                        DocType := DocType::Order;


                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        DocType := DocType::"Credit Memo";

                    // Dhaval Dangar
                    // DocType := RecPurchStage."Document Type";
                    // Dhaval Dangar

                    //  RecTourWin.RESET;
                    RecTourWin.INIT();
                    Amt := 0;
                    Amt1 := 0;
                    Amt2 := 0;
                    Amt3 := 0;
                    Amt4 := 0;
                    Amt_CR := 0;
                    Amt3_CR := 0;
                    InvAmt := 0;
                    TotTax := 0;
                    TotTax_CR := 0;
                    OrderAmt := 0;
                    OrderCR := 0;
                    Amt4 := 0;
                    VATLinkCR := 0;
                    VATLinkOrder := 0;
                    RecTourWin.TransNo += 1;
                    RecTourWin.Supplier := RecPurchStage."Buy-from Vendor No.";
                    RecTourWin.Reference := RecPurchStage.BookingRef_ID;
                    RecStaging.RESET;
                    RecStaging.SETRANGE(BOOKING_ID, RecPurchStage.BookingRef_ID);
                    RecStaging.SETRANGE("Voucher Number", RecPurchStage."Voucher No Filter");
                    IF RecStaging.FINDSET THEN;
                    RecTourWin.Date := RecStaging.UPDDT;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order THEN BEGIN
                        RecPurchStage1.RESET;
                        RecPurchStage1.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage1.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage1.SETRANGE("Document Type", RecPurchStage1."Document Type"::Order);
                        IF RecPurchStage1.FINDSET THEN
                            REPEAT
                                Amt += RecPurchStage1."Amount Including VAT";     //Pradeep@BEG---adding---"Amount Including VAT" in place of "Line Amount"---12/04/2020
                                Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                                Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                                InvAmt += RecPurchStage1."Invoiced Amount";
                                TotTax += RecPurchStage1."Total Tax Deferred";
                                Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                                RecTourWin.Tran_Type := 'Order';
                                RecTourWin.Audit := 'Voucher ' + RecPurchStage."Voucher No Filter";
                                RecTourWin."Remaining Amount not Invoiced" := Amt4;
                            UNTIL RecPurchStage1.NEXT = 0;
                    END;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" THEN BEGIN
                        RecPurchStage1_CR.RESET;
                        RecPurchStage1_CR.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage1_CR.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage1_CR.SETRANGE("Document Type", RecPurchStage1_CR."Document Type"::"Credit Memo");
                        IF RecPurchStage1_CR.FINDSET THEN
                            REPEAT
                                Amt += RecPurchStage1_CR."Amount Including VAT";  //Pradeep@BEG---adding---"Amount Including VAT" in place of "Line Amount"---12/04/2020
                                Amt1 += RecPurchStage1_CR."Amt. Deferred Not Invoiced";
                                Amt2 += RecPurchStage1_CR."Line Amount" + RecPurchStage1_CR."Total Tax Deferred";
                                InvAmt += RecPurchStage1_CR."Invoiced Amount";
                                TotTax += RecPurchStage1_CR."Total Tax Deferred";
                                Amt4 += RecPurchStage1_CR."Amt. Deferred Not Invoiced" + RecPurchStage1_CR."Customised Tax Amount";
                                RecTourWin.Tran_Type := 'Credit Memo';

                                RecTourWin.Audit := 'Vocuher CR. ' + RecPurchStage."Voucher No Filter";
                                RecTourWin."Remaining Amount not Invoiced" := 0;
                                //    Amt_CR += RecPurchStage1_CR."Line Amount";
                                TotTax_CR += RecPurchStage1_CR."Total Tax Deferred";   //Uncommented by Pradeep@BEG---12/04/2020
                                                                                       //     Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                                                                                       //     Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                                                                                       //    Amt3 += RecPurchStage1."Invoiced Amount";
                                                                                       //    Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                            UNTIL RecPurchStage1_CR.NEXT() = 0;
                    END;

                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order THEN BEGIN
                        RecPurchStage2.RESET();
                        RecPurchStage2.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage2.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage2.SETRANGE("Document Type", RecPurchStage2."Document Type"::Order);
                        IF RecPurchStage2.FINDSET() THEN
                            REPEAT
                                OrderAmt += RecPurchStage2."Amount Including VAT" + RecPurchStage2."Total Tax Deferred";   //Pradeep@BEG---adding---Amount Including VAT----12/04/2020
                                recPurchInvLine.RESET();
                                recPurchInvLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                                recPurchInvLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                                IF recPurchInvLine.FINDSET() THEN
                                    REPEAT
                                        VATLinkOrder += recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount;
                                        Amt3 += recPurchInvLine."Amount Including VAT";
                                    UNTIL recPurchInvLine.NEXT() = 0;
                            UNTIL RecPurchStage2.NEXT() = 0;
                    END;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" THEN BEGIN
                        RecPurchStage3.RESET();
                        RecPurchStage3.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage3.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage3.SETRANGE("Document Type", RecPurchStage3."Document Type"::"Credit Memo");
                        IF RecPurchStage3.FINDSET() THEN
                            REPEAT
                                // OrderCR += RecPurchStage3."Line Amount" + RecPurchStage3."Total Tax Deferred";
                                OrderAmt += RecPurchStage3."Amount Including VAT" + RecPurchStage3."Total Tax Deferred";   //Pradeep@BEG---adding---Amount Including VAT----12/04/2020
                                RecPurchCRLine.RESET();
                                RecPurchCRLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                                RecPurchCRLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                                IF RecPurchCRLine.FINDSET() THEN
                                    REPEAT
                                        // VATLinkCR
                                        VATLinkOrder += RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount;
                                        //  Amt3_CR
                                        Amt3 += RecPurchCRLine."Amount Including VAT";
                                    UNTIL RecPurchCRLine.NEXT() = 0;
                            UNTIL RecPurchStage2.NEXT() = 0;
                    END;

                    /*
                     recPurchInvLine.RESET;
                     recPurchInvLine.SETRANGE("Booking ID Filter",RecPurchStage.BookingRef_ID);
                     recPurchInvLine.SETRANGE("Voucher No Filter",RecPurchStage."Voucher No Filter");
                     IF recPurchInvLine.FINDSET THEN
                       BEGIN
                         REPEAT
                           VATLinkOrder += recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount;
                           Amt3 += recPurchInvLine."Amount Including VAT";
                         UNTIL recPurchInvLine.NEXT = 0;
                       END;

                     RecPurchCRLine.RESET;
                     RecPurchCRLine.SETRANGE("Booking ID Filter",RecPurchStage.BookingRef_ID);
                     RecPurchCRLine.SETRANGE("Voucher No Filter",RecPurchStage."Voucher No Filter");
                     IF RecPurchCRLine.FINDSET THEN
                       BEGIN
                         REPEAT
                          // VATLinkCR
                            VATLinkOrder += RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount;
                         //  Amt3_CR
                         Amt3 += RecPurchCRLine."Amount Including VAT";
                         UNTIL RecPurchCRLine.NEXT = 0;
                       END;
                       */
                    RecTourWin.Voucher := RecPurchStage."Voucher No Filter";
                    RecTourWin.Cost := Amt;// - Amt_CR;
                    RecTourWin.Outstanding := Amt1;
                    RecTourWin.Vouchered := OrderAmt;// - OrderCR; //Amt2;
                    RecTourWin."Under/Over" := (Amt3) - RecTourWin.Vouchered;//(Amt3 - Amt3_CR) - RecTourWin.Vouchered;
                    RecTourWin.Invoice := InvAmt;
                    RecTourWin.Trans_Amount := Amt3;
                    RecTourWin."Customize PO No." := RecPurchStage."No.";
                    RecTourWin."Customize PO Line No." := RecPurchStage."Line No.";
                    RecTourWin."VAT Amount" := TotTax - TotTax_CR;   //- TotTax_CR written by Pradeep@BEG----12/04/2020
                    RecTourWin."Cost Amoun Incl.VAT" := RecTourWin.Cost + RecTourWin."VAT Amount";
                    PrevDoc := RecPurchStage."Voucher No Filter";
                    RecTourWin."Voucher Status" := RecPurchStage.Invoiced;
                    RecTourWin."VAT Amount Linked" := VATLinkOrder;// - VATLinkCR;
                                                                   // RecTourWin."Remaining Amount not Invoiced" := Amt4;
                    RecTourWin."Total Voucher" := OrderAmt;// - OrderCR;
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Voucher;

                    // Dhaval Dangar
                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order then
                        RecTourWin.DocType := RecTourWin.DocType::Order;


                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        RecTourWin.DocType := RecTourWin.DocType::"Credit Memo";

                    // RecTourWin.DocType := RecPurchStage."Document Type";
                    // Dhaval Dangar
                    RecTourWin."Booking ID" := B_ID;

                    RecTourWin.INSERT();
                END;
            UNTIL RecPurchStage.NEXT() = 0;
        END;
        //USD

        IF USD = TRUE THEN BEGIN
            recGL.GET();
            RecPurchStage.RESET();
            RecPurchStage.SETRANGE(BookingRef_ID, B_ID);
            IF RecPurchStage.FINDSET() THEN
                RecPurchStage.SETCURRENTKEY("Voucher No Filter");

            REPEAT
                IF (PrevDoc <> RecPurchStage."Voucher No Filter") OR (DocType <> RecPurchStage."Document Type".AsInteger()) THEN BEGIN

                    // Dhaval Dangar
                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order then
                        RecTourWin.DocType := RecTourWin.DocType::Order;


                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        RecTourWin.DocType := RecTourWin.DocType::"Credit Memo";

                    // DocType := RecPurchStage."Document Type";
                    // Dhaval Dangar

                    //  RecTourWin.RESET;
                    RecTourWin.INIT;
                    Amt := 0;
                    Amt1 := 0;
                    Amt2 := 0;
                    Amt3 := 0;
                    Amt4 := 0;
                    Amt_CR := 0;
                    Amt3_CR := 0;
                    InvAmt := 0;
                    TotTax := 0;
                    TotTax_CR := 0;
                    OrderAmt := 0;
                    OrderCR := 0;
                    Amt4 := 0;
                    VATLinkCR := 0;
                    VATLinkOrder := 0;
                    RecTourWin.TransNo += 1;
                    RecTourWin.Supplier := RecPurchStage."Buy-from Vendor No.";
                    RecTourWin.Reference := RecPurchStage.BookingRef_ID;
                    RecStaging.RESET();
                    RecStaging.SETRANGE(BOOKING_ID, RecPurchStage.BookingRef_ID);
                    RecStaging.SETRANGE("Voucher Number", RecPurchStage."Voucher No Filter");
                    IF RecStaging.FINDSET() THEN;
                    RecTourWin.Date := RecStaging.UPDDT;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order THEN BEGIN
                        RecPurchStage1.RESET();
                        RecPurchStage1.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage1.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage1.SETRANGE("Document Type", RecPurchStage1."Document Type"::Order);
                        IF RecPurchStage1.FINDSET() THEN
                            REPEAT
                                Amt += RecPurchStage1."Amount Including VAT" / recGL."Currency Conversion Value-USD"; //Pradeep@BEG---adding---"Amount Including VAT" in place of "Line Amount"---12/04/2020
                                Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced" / recGL."Currency Conversion Value-USD";
                                Amt2 += (RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                                InvAmt += RecPurchStage1."Invoiced Amount" / recGL."Currency Conversion Value-USD";
                                TotTax += RecPurchStage1."Total Tax Deferred" / recGL."Currency Conversion Value-USD";
                                Amt4 += (RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount") / recGL."Currency Conversion Value-USD";
                                RecTourWin.Tran_Type := 'Order';
                                RecTourWin.Audit := 'Voucher ' + RecPurchStage."Voucher No Filter";
                                RecTourWin."Remaining Amount not Invoiced" := Amt4;
                            UNTIL RecPurchStage1.NEXT() = 0;
                    END;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" THEN BEGIN
                        RecPurchStage1_CR.RESET();
                        RecPurchStage1_CR.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage1_CR.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage1_CR.SETRANGE("Document Type", RecPurchStage1_CR."Document Type"::"Credit Memo");
                        IF RecPurchStage1_CR.FINDSET() THEN
                            REPEAT
                                Amt += RecPurchStage1_CR."Amount Including VAT" / recGL."Currency Conversion Value-USD";  //Pradeep@BEG---adding---"Amount Including VAT" in place of "Line Amount"---12/04/2020
                                Amt1 += RecPurchStage1_CR."Amt. Deferred Not Invoiced" / recGL."Currency Conversion Value-USD";
                                Amt2 += (RecPurchStage1_CR."Line Amount" + RecPurchStage1_CR."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                                InvAmt += RecPurchStage1_CR."Invoiced Amount" / recGL."Currency Conversion Value-USD";
                                TotTax += RecPurchStage1_CR."Total Tax Deferred" / recGL."Currency Conversion Value-USD";
                                Amt4 += (RecPurchStage1_CR."Amt. Deferred Not Invoiced" + RecPurchStage1_CR."Customised Tax Amount") / recGL."Currency Conversion Value-USD";
                                RecTourWin.Tran_Type := 'Credit Memo';

                                RecTourWin.Audit := 'Vocuher CR. ' + RecPurchStage."Voucher No Filter";
                                RecTourWin."Remaining Amount not Invoiced" := 0;
                                //    Amt_CR += RecPurchStage1_CR."Line Amount";
                                TotTax_CR += RecPurchStage1_CR."Total Tax Deferred";    //Uncommented by Pradeep@BEG----12/04/2020
                                                                                        //     Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                                                                                        //     Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                                                                                        //    Amt3 += RecPurchStage1."Invoiced Amount";
                                                                                        //    Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                            UNTIL RecPurchStage1_CR.NEXT() = 0;
                    END;

                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order THEN BEGIN
                        RecPurchStage2.RESET();
                        RecPurchStage2.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage2.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage2.SETRANGE("Document Type", RecPurchStage2."Document Type"::Order);
                        IF RecPurchStage2.FINDSET() THEN
                            REPEAT
                                OrderAmt += (RecPurchStage2."Amount Including VAT" + RecPurchStage2."Total Tax Deferred") / recGL."Currency Conversion Value-USD";  //Pradeep@BEG---adding---Amount Including VAT---12/04/2020
                                recPurchInvLine.RESET();
                                recPurchInvLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                                recPurchInvLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                                IF recPurchInvLine.FINDSET() THEN
                                    REPEAT
                                        VATLinkOrder += (recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount) / recGL."Currency Conversion Value-USD";
                                        Amt3 += recPurchInvLine."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                                    UNTIL recPurchInvLine.NEXT() = 0;
                            UNTIL RecPurchStage2.NEXT() = 0;
                    END;
                    IF RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" THEN BEGIN
                        RecPurchStage3.RESET();
                        RecPurchStage3.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                        RecPurchStage3.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                        RecPurchStage3.SETRANGE("Document Type", RecPurchStage3."Document Type"::"Credit Memo");
                        IF RecPurchStage3.FINDSET() THEN
                            REPEAT
                                // OrderCR += RecPurchStage3."Line Amount" + RecPurchStage3."Total Tax Deferred";
                                OrderAmt += (RecPurchStage3."Amount Including VAT" + RecPurchStage3."Total Tax Deferred") / recGL."Currency Conversion Value-USD";  //Pradeep@BEG---adding---Amount Including VAT---12/04/2020
                                RecPurchCRLine.RESET();
                                RecPurchCRLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                                RecPurchCRLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                                IF RecPurchCRLine.FINDSET() THEN
                                    REPEAT
                                        // VATLinkCR
                                        VATLinkOrder += (RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount) / recGL."Currency Conversion Value-USD";
                                        //  Amt3_CR
                                        Amt3 += RecPurchCRLine."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                                    UNTIL RecPurchCRLine.NEXT() = 0;
                            UNTIL RecPurchStage2.NEXT() = 0;
                    END;

                    /*
                     recPurchInvLine.RESET;
                     recPurchInvLine.SETRANGE("Booking ID Filter",RecPurchStage.BookingRef_ID);
                     recPurchInvLine.SETRANGE("Voucher No Filter",RecPurchStage."Voucher No Filter");
                     IF recPurchInvLine.FINDSET THEN
                       BEGIN
                         REPEAT
                           VATLinkOrder += recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount;
                           Amt3 += recPurchInvLine."Amount Including VAT";
                         UNTIL recPurchInvLine.NEXT = 0;
                       END;

                     RecPurchCRLine.RESET;
                     RecPurchCRLine.SETRANGE("Booking ID Filter",RecPurchStage.BookingRef_ID);
                     RecPurchCRLine.SETRANGE("Voucher No Filter",RecPurchStage."Voucher No Filter");
                     IF RecPurchCRLine.FINDSET THEN
                       BEGIN
                         REPEAT
                          // VATLinkCR
                            VATLinkOrder += RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount;
                         //  Amt3_CR
                         Amt3 += RecPurchCRLine."Amount Including VAT";
                         UNTIL RecPurchCRLine.NEXT = 0;
                       END;
                       */
                    RecTourWin.Voucher := RecPurchStage."Voucher No Filter";
                    RecTourWin.Cost := Amt;// - Amt_CR;
                    RecTourWin.Outstanding := Amt1;
                    RecTourWin.Vouchered := OrderAmt;// - OrderCR; //Amt2;
                    RecTourWin."Under/Over" := (Amt3) - RecTourWin.Vouchered;//(Amt3 - Amt3_CR) - RecTourWin.Vouchered;
                    RecTourWin.Invoice := InvAmt;
                    RecTourWin.Trans_Amount := Amt3;
                    RecTourWin."Customize PO No." := RecPurchStage."No.";
                    RecTourWin."Customize PO Line No." := RecPurchStage."Line No.";
                    RecTourWin."VAT Amount" := TotTax - TotTax_CR;  //- TotTax_CR  written by Pradeep@BEG----12/04/2020
                    RecTourWin."Cost Amoun Incl.VAT" := RecTourWin.Cost + RecTourWin."VAT Amount";
                    PrevDoc := RecPurchStage."Voucher No Filter";
                    RecTourWin."Voucher Status" := RecPurchStage.Invoiced;
                    RecTourWin."VAT Amount Linked" := VATLinkOrder;// - VATLinkCR;
                                                                   // RecTourWin."Remaining Amount not Invoiced" := Amt4;
                    RecTourWin."Total Voucher" := OrderAmt;// - OrderCR;
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Voucher;
                    // Dhaval Dangar

                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order then
                        RecTourWin.DocType := RecTourWin.DocType::Order;

                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        RecTourWin.DocType := RecTourWin.DocType::"Credit Memo";
                    // RecTourWin.DocType := RecPurchStage."Document Type";
                    // Dhaval Dangar

                    RecTourWin."Booking ID" := B_ID;

                    RecTourWin.INSERT();
                END;
            UNTIL RecPurchStage.NEXT() = 0;
        END;
        //USD
        decInvVOC := 0;
        decCRVOC := 0;
        decGrandTotalVoucher := 0;
        RecTourWin3.RESET();
        RecTourWin3.SETRANGE("Document Type", RecTourWin3."Document Type"::Voucher);
        RecTourWin3.SETRANGE("Booking ID", B_ID);
        RecTourWin3.SETRANGE(Tran_Type, 'Order');
        IF RecTourWin3.FINDSET() THEN
            REPEAT
                decInvVOC += RecTourWin3."Total Voucher"
            UNTIL RecTourWin2.NEXT() = 0;

        RecTourWin3.RESET();
        RecTourWin3.SETRANGE("Document Type", RecTourWin3."Document Type"::Voucher);
        RecTourWin3.SETRANGE("Booking ID", B_ID);
        RecTourWin3.SETRANGE(Tran_Type, 'Credit Memo');
        IF RecTourWin3.FINDSET THEN
            REPEAT
                decCRVOC += RecTourWin3."Total Voucher";
            UNTIL RecTourWin3.NEXT() = 0;
        IF USD = TRUE THEN
            decGrandTotalVoucher := (decInvVOC - decCRVOC) / recGL."Currency Conversion Value-USD"
        ELSE
            decGrandTotalVoucher := (decInvVOC - decCRVOC);
    end;

    local procedure ClearVar()
    begin
        Invoices := 0;
        Credits := 0;
        AppliedSales := 0;
        CashDue := 0;
        TobeInvoice := 0;
        Invoices_AP := 0;
        debit := 0;
        exp_Order := 0;
        Exp_CR := 0;
        AppliedAmt_AP := 0;
        R_Amt := 0;
        VoucherUnder := 0;
        ProfitPer := 0;
        MarginPer := 0;
        PValue := 0;
        ProfitPer1 := 0;
        MarginPer1 := 0;
        CurExp := 0;
        decCR := 0;
        decCRAP := 0;
        decCRVOC := 0;
        decGrandTotalAp := 0;
        decGrandTotalAR := 0;
        decGrandTotalVoucher := 0;
        decInv := 0;
        decInvAP := 0;
        decInvVOC := 0;
    end;
}