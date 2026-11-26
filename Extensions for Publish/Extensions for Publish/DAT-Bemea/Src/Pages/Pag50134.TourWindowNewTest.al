page 50134 "Tour Window New Test"
{
    Caption = 'Tour Window New Test';
    PageType = Document;
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = "Tour Window";

    layout
    {
        area(content)
        {
            group("Tour Window")
            {
                field(Reference; B_ID)
                {
                    Caption = 'Reference';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the B_ID field.';

                    trigger OnValidate()
                    begin
                        recTour.SETRANGE("Booking Ref. No.", B_ID);
                        IF recTour.FindSet() THEN
                            recTour.Delete();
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
                    Caption = 'Booking Name';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the B_Name field.';
                }
                field("Agent Name"; AgentName)
                {
                    Caption = 'Agent Name';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AgentName field.';
                }
                field("Travel Date"; T_Date)
                {
                    Caption = 'Travel Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the T_Date field.';
                }
                field(Consultant; S_Person)
                {
                    Caption = 'Consultant';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the S_Person field.';
                }
            }
            group("Display Values In")
            {
                field("Base(AED)"; AED)
                {
                    Caption = 'Base(AED)';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AED field.';

                    trigger OnValidate()
                    begin
                        IF AED = TRUE THEN
                            USD := FALSE;
                    end;
                }
                field("Booking (USD)"; USD)
                {
                    Caption = 'Booking (USD)';
                    ApplicationArea = All;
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
                field(BookingCost; (CurExp))
                {
                    Caption = 'BookingCost';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the (CurExp) field.';
                }
                field(Plus; ((Invoices - Credits) - (Invoices_AP - debit)))
                {
                    Caption = 'Markup';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Markup field.';
                }
                field(Markup; (ProfitPer))
                {
                    Caption = 'Markup %';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Markup % field.';
                }
                field(Retail; (Invoices - Credits))
                {
                    Caption = 'Retail';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                }
                field(Less; (Invoices_AP) - debit)
                {
                    Caption = 'Less';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the (Invoices_AP) - debit field.';
                }
                field(Commission; (Commission))
                {
                    Caption = 'Commission';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the (Commission) field.';
                }
                field(Agent; (Invoices - Credits))
                {
                    Caption = 'Agent';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                }
                group("Debtors Summary")
                {
                    Editable = false;
                    field(Invoices; (Invoices))
                    {
                        Caption = 'Invoices';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices) field.';
                    }
                    field(Credits; (Credits))
                    {
                        Caption = 'Credits';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Credits) field.';
                    }
                    field("Current Revenue"; (Invoices - Credits))
                    {
                        Caption = 'Current Revenue';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                    }
                    field(Receipts; ABS(AppliedSales))
                    {
                        Caption = 'Receipts';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ABS(AppliedSales) field.';
                    }
                    field("Cash Due"; (CashDue))
                    {
                        Caption = 'Cash Due';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (CashDue) field.';
                    }
                    field("To be Invoiced"; ((TobeInvoice + CRAmtstaging) - (ABS(Invoices) - ABS(Credits))))
                    {
                        Caption = 'To be Invoiced';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ((TobeInvoice + CRAmtstaging) - (ABS(Invoices) - ABS(Credits))) field.';
                    }
                    field("Total Outstanding"; (Invoices - ABS((Credits + ABS(AppliedSales)))))
                    {
                        Caption = 'Total Outstanding';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices - ABS((Credits + ABS(AppliedSales)))) field.';
                    }
                }
                group("Creditors Summary")
                {
                    Editable = false;
                    field("Invoices AP"; (Invoices_AP))
                    {
                        Caption = 'Invoices AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices_AP) field.';
                    }
                    field("Credits AP"; (debit))
                    {
                        Caption = 'Credits AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (debit) field.';
                    }
                    field("Current Expenses"; (Invoices_AP) - debit)
                    {
                        Caption = 'Current Expenses';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices_AP) - debit field.';
                    }
                    field(Cheques; (AppliedAmt_AP))
                    {
                        Caption = 'Cheques';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (AppliedAmt_AP) field.';
                    }
                    field("Cash Owed"; ((Invoices_AP) - debit) - (AppliedAmt_AP))
                    {
                        Caption = 'Cash Owed';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ((Invoices_AP) - debit) - (AppliedAmt_AP) field.';
                    }
                    field("Outstanding Vouchers"; (exp_Order - Exp_CR))
                    {
                        Caption = 'Outstanding Vouchers';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (exp_Order - Exp_CR) field.';
                    }
                    field("Total Outstanding AP"; (exp_Order - Exp_CR) + ((Invoices_AP) - debit) - (AppliedAmt_AP))
                    {
                        Caption = 'Total Outstanding AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (exp_Order - Exp_CR) + ((Invoices_AP) - debit) - (AppliedAmt_AP) field.';
                    }
                }
                group("Booking Profit Exp. Summary")
                {
                    Editable = false;
                    field("Booking Cost"; (PurchInvStg + PurchDBstg))
                    {
                        Caption = 'Booking Cost';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (PurchInvStg + PurchDBstg) field.';
                    }
                    field("Agent Value"; (TobeInvoice + CRAmtstaging))
                    {
                        Caption = 'Agent Value';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (TobeInvoice + CRAmtstaging) field.';
                    }
                    field("Profit Value"; ((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)))
                    {
                        Caption = 'Profit Value';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ((TobeInvoice + CRAmtstaging) - (PurchInvStg + PurchDBstg)) field.';
                    }
                    field("Profit Percentage"; (BookingProfitPer))
                    {
                        Caption = 'Profit Percentage';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (BookingProfitPer) field.';
                    }
                    field("Margin Percentage"; (BookingProfitMargin))
                    {
                        Caption = 'Margin Percentage';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (BookingProfitMargin) field.';
                    }
                }
                group("Current Profit:")
                {
                    Editable = false;
                    field("Booking Cost Profit"; (Invoices_AP - debit))
                    {
                        Caption = 'Booking Cost Profit';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices_AP - debit) field.';
                    }
                    field("Voucher Under/Over"; ((exp_Order - Exp_CR) - (Invoices_AP - debit)))
                    {
                        Caption = 'Voucher Under/Over';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ((exp_Order - Exp_CR) - (Invoices_AP - debit)) field.';
                    }
                    field("Booking Revenue"; (Invoices - Credits))
                    {
                        Caption = 'Booking Revenue';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices - Credits) field.';
                    }
                    field(Profit; (Invoices - Credits) - (Invoices_AP - debit))
                    {
                        Caption = 'Profit';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (Invoices - Credits) - (Invoices_AP - debit) field.';
                    }
                    field("Profit %"; (CurrProfitPer))
                    {
                        Caption = 'Margin %';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Margin % field.';
                    }
                    field("Margin %"; (CurrProfitMargin))
                    {
                        Caption = 'Markup %';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Markup % field.';
                    }
                }
            }

            group("AR Transactions")
            {
                Editable = false;
            }
            part("AR Details"; "AR Details")
            {
                SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
            }
            field("Total AR"; (decGrandTotalAR))
            {
                Caption = 'Total AR';
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the (decGrandTotalAR) field.';
            }
            group("AP Transactions1")
            {
                Editable = false;
            }
            part("AP Transactions"; "AP Details")
            {
                Caption = 'AP Transactions';
                SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
            }
            field("Total AP"; (decGrandTotalAp))
            {
                Caption = 'Total AP';
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the (decGrandTotalAp) field.';
            }
            group(Vouchers)
            {
                Editable = false;
            }
            part("Voucher Details"; "Voucher Details")
            {
                SubPageLink = "Booking ID" = FIELD("Booking Ref. No.");
            }
            field(Total; (decGrandTotalVoucher))
            {
                Caption = 'Total';
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the (decGrandTotalVoucher) field.';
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
                ApplicationArea = All;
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
                        recSales.SETRANGE(BookingRef_ID, B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                //recSales.CALCFIELDS("Amount Including VAT");
                                Invoices += recSales."Amount Including VAT";
                            UNTIL recSales.NEXT() = 0;


                        RecSalCR.RESET();
                        RecSalCR.SETRANGE(BookingRef_ID, B_ID);
                        IF RecSalCR.FINDSET() THEN
                            REPEAT
                                //RecSalCR.CALCFIELDS("Amount Including VAT");
                                Credits += ABS(RecSalCR."Amount Including VAT");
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
                            CLEAR(NewDoc);
                            /*
                            recSIL.RESET;
                            recSIL.SETRANGE(BookingRef_ID,B_ID);
                            IF recSIL.FINDSET THEN
                            REPEAT
                            IF NewDoc<>recSIL."Document No." THEN
                            BEGIN
                            recSalCLE.RESET;
                            recSalCLE.SETRANGE("Document No.",recSIL."Document No.");
                            //recSalCLE.SETRANGE("Document Type",recSalCLE."Document Type"::Payment);
                            IF recSalCLE.FINDSET THEN
                              REPEAT
                              recSalCLE.CALCFIELDS("Remaining Amount",Amount);
                              //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                              recCLErcpt.RESET;
                              recCLErcpt.SETRANGE("Cust. Ledger Entry No.",recSalCLE."Entry No.");
                              recCLErcpt.SETRANGE("Entry Type",recCLErcpt."Entry Type"::Application);
                              IF recCLErcpt.FINDSET THEN
                              REPEAT
                               //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                               AppliedSales += recCLErcpt.Amount;
                               UNTIL recCLErcpt.NEXT=0;

                               //AppliedSales += ABS(recSalCLE.Amount);
                               CashDue += recSalCLE."Remaining Amount";
                               UNTIL recSalCLE.NEXT = 0;
                               CLEAR(NewDoc);
                               NewDoc:=recSIL."Document No.";
                               END;
                            UNTIL recSIL.NEXT=0;
                            */
                            recSalCLE.RESET();
                            recSalCLE.SETRANGE("Booking ID Filter", B_ID);
                            //recSalCLE.SETRANGE("Document Type",recSalCLE."Document Type"::Payment);
                            IF recSalCLE.FINDSET() THEN
                                REPEAT
                                    recSalCLE.CALCFIELDS("Remaining Amount", Amount);
                                    //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                                    recCLErcpt.RESET();
                                    recCLErcpt.SETRANGE("Cust. Ledger Entry No.", recSalCLE."Entry No.");
                                    recCLErcpt.SETRANGE("Entry Type", recCLErcpt."Entry Type"::Application);
                                    IF recCLErcpt.FINDSET() THEN
                                        REPEAT
                                            //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                                            AppliedSales += recCLErcpt.Amount;
                                        UNTIL recCLErcpt.NEXT() = 0;

                                    //AppliedSales += ABS(recSalCLE.Amount);
                                    CashDue += recSalCLE."Remaining Amount";
                                UNTIL recSalCLE.NEXT() = 0;
                            //AppliedSales:=(Credits+Invoices)-CashDue;

                            CLEAR(CRAmtstaging);
                            CLEAR(PurchInvStg);
                            CLEAR(PurchDBstg);
                            recStageSales.RESET();
                            recStageSales.SETRANGE(BOOKING_ID, B_ID);
                            IF recStageSales.FINDSET() THEN
                                REPEAT
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_INV' THEN
                                        TobeInvoice += (recStageSales."Sales Price incl all Taxes");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AR_CR' THEN
                                        CRAmtstaging += (recStageSales."Sales Price incl all Taxes");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_INV' THEN
                                        PurchInvStg += (recStageSales."Purchase Cost incl all Taxes");
                                    IF recStageSales.DATA_SOURCE = 'TBOXDA_UAE_AP_CR' THEN
                                        PurchDBstg += (recStageSales."Purchase Cost incl all Taxes");
                                UNTIL recStageSales.NEXT() = 0;
                        END;
                        //Pradeep@BEG---12/04/2020----End

                        //Creditors Summary:
                        recPurchLine.RESET();
                        recPurchLine.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurchLine.FINDSET() THEN
                            REPEAT
                                //recPurch.CALCFIELDS("Amount Including VAT");
                                Invoices_AP += recPurchLine."Amount Including VAT";
                            UNTIL recPurchLine.NEXT() = 0;
                        Invoices_AP := ABS(Invoices_AP);

                        RecPurchCRLine.RESET();
                        RecPurchCRLine.SETRANGE("Booking ID Filter", B_ID);
                        IF RecPurchCRLine.FINDSET() THEN
                            REPEAT
                                //RecPurchCR.CALCFIELDS("Amount Including VAT");
                                debit += (RecPurchCRLine."Amount Including VAT");
                            UNTIL RecPurchCRLine.NEXT() = 0;
                        debit := ABS(debit);

                        recpurstage.RESET();
                        recpurstage.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage.SETRANGE("Document Type", recpurstage."Document Type"::Order);
                        IF recpurstage.FINDSET() THEN
                            REPEAT
                                exp_Order += ABS(recpurstage."Line Amount") + ABS(recpurstage."Total Tax Deferred");
                            UNTIL recpurstage.NEXT() = 0;

                        recpurstage_CR.RESET();
                        recpurstage_CR.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage_CR.SETRANGE("Document Type", recpurstage_CR."Document Type"::"Credit Memo");
                        IF recpurstage_CR.FINDSET() THEN
                            REPEAT
                                Exp_CR += ABS(recpurstage_CR."Line Amount") + ABS(recpurstage_CR."Total Tax Deferred");
                            UNTIL recpurstage_CR.NEXT() = 0;

                        CurExp := ABS(exp_Order - Exp_CR);

                        CLEAR(NewDoc);
                        recPurchLine.RESET();
                        recPurchLine.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurchLine.FINDSET() THEN
                            REPEAT
                                IF NewDoc <> recPurchLine."Document No." THEN BEGIN
                                    recpurVLE.RESET();
                                    recpurVLE.SETRANGE("Document No.", recPurchLine."Document No.");
                                    IF recpurVLE.FINDSET() THEN
                                        REPEAT
                                            recpurVLE.CALCFIELDS("Remaining Amount");

                                            recDVLEnew.RESET();
                                            recDVLEnew.SETRANGE("Vendor Ledger Entry No.", recpurVLE."Entry No.");
                                            recDVLEnew.SETRANGE("Entry Type", recDVLEnew."Entry Type"::Application);
                                            IF recDVLEnew.FINDSET() THEN
                                                REPEAT
                                                    AppliedAmt_AP += recDVLEnew.Amount;
                                                UNTIL recDVLEnew.NEXT() = 0;

                                            R_Amt += (recpurVLE."Remaining Amount");
                                        UNTIL recpurVLE.NEXT() = 0;
                                    CLEAR(NewDoc);
                                    NewDoc := recPurchLine."Document No.";
                                END;
                            UNTIL recPurchLine.NEXT() = 0;
                        AppliedAmt_AP := ABS(AppliedAmt_AP);
                        R_Amt := ABS(R_Amt);

                        //Calculate PCM Application amount---start
                        CLEAR(PCMapplied);
                        CLEAR(PCMrem);
                        RecPurchCRLine1.RESET;
                        RecPurchCRLine1.SETRANGE("Booking ID Filter", B_ID);
                        IF RecPurchCRLine1.FINDSET() THEN
                            REPEAT
                                RecVLE.RESET();
                                RecVLE.SETRANGE("Document No.", RecPurchCRLine1."Document No.");
                                IF RecVLE.FINDSET() THEN
                                    REPEAT
                                        recDVLEnew.RESET();
                                        recDVLEnew.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                                        recDVLEnew.SETRANGE("Entry Type", recDVLEnew."Entry Type"::Application);
                                        IF recDVLEnew.FINDSET() THEN
                                            REPEAT
                                                PCMapplied += recDVLEnew.Amount;
                                            UNTIL recDVLEnew.NEXT() = 0;
                                        PCMrem += RecVLE."Remaining Amount";
                                    UNTIL RecVLE.NEXT() = 0;
                            UNTIL RecPurchCRLine1.NEXT() = 0;
                        //Calculate PCM Application amount---end
                        AppliedAmt_AP := AppliedAmt_AP + PCMapplied;
                        R_Amt := R_Amt + PCMrem;

                        VoucherUnder := (exp_Order - Exp_CR) - Invoices_AP;
                        IF (Invoices - Credits) <> 0 THEN
                            ProfitPer := ((Invoices - Credits) - (Invoices_AP - debit)) / (Invoices - Credits) * 100;
                        IF (Invoices_AP - debit) <> 0 THEN
                            MarginPer := ((Invoices_AP - debit) - (Invoices - Credits)) / (Invoices_AP - debit) * 100;
                        PValue := Invoices - (Invoices_AP + VoucherUnder);
                        IF (Invoices <> 0) OR (VoucherUnder <> 0) THEN
                            ProfitPer1 := ABS(PValue / (Invoices + VoucherUnder) * 100);
                        IF (Invoices_AP <> 0) OR (VoucherUnder <> 0) THEN
                            IF (Invoices_AP + VoucherUnder) <> 0 THEN
                                MarginPer1 := ABS(PValue / (Invoices_AP + VoucherUnder) * 100);

                        //Pradeep@BEG----Start----12/04/2020
                        CLEAR(CurrProfitPer);
                        CLEAR(CurrProfitMargin);
                        IF (Invoices - Credits) <> 0 THEN
                            CurrProfitPer := ((Invoices - Credits) - (Invoices_AP - debit)) / (Invoices - Credits) * (100);
                        IF (Invoices_AP - debit) <> 0 THEN
                            CurrProfitMargin := ((Invoices - Credits) - (Invoices_AP - debit)) / (Invoices_AP - debit) * (100);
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
                        recSales.SETRANGE(BookingRef_ID, B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                //recSales.CALCFIELDS("Amount Including VAT");
                                Invoices += (recSales."Amount Including VAT" / recGL."Currency Conversion Value-USD");

                            UNTIL recSales.NEXT() = 0;

                        RecSalCR.RESET();
                        RecSalCR.SETRANGE(BookingRef_ID, B_ID);
                        IF RecSalCR.FINDSET() THEN
                            REPEAT
                                //RecSalCR.CALCFIELDS("Amount Including VAT");
                                Credits += ABS(RecSalCR."Amount Including VAT") / recGL."Currency Conversion Value-USD";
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
                            CLEAR(NewDoc);
                            CLEAR(AppliedSales);
                            CLEAR(CashDue);
                            /*
                            recSIL.RESET;
                            recSIL.SETRANGE(BookingRef_ID,B_ID);
                            IF recSIL.FINDSET THEN
                            REPEAT
                            IF NewDoc<>recSIL."Document No." THEN
                            BEGIN
                            recSalCLE.RESET;
                            recSalCLE.SETRANGE("Document No.",recSIL."Document No.");
                            //recSalCLE.SETRANGE("Document Type",recSalCLE."Document Type"::Payment);
                            IF recSalCLE.FINDSET THEN
                              REPEAT
                              //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                              recSalCLE.CALCFIELDS(Amount,"Remaining Amount");

                              recCLErcpt.RESET;
                              recCLErcpt.SETRANGE("Cust. Ledger Entry No.",recSalCLE."Entry No.");
                              recCLErcpt.SETRANGE("Entry Type",recCLErcpt."Entry Type"::Application);
                              IF recCLErcpt.FINDSET THEN
                              REPEAT
                               //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                               AppliedSales += recCLErcpt.Amount/recGL."Currency Conversion Value-USD";
                               UNTIL recCLErcpt.NEXT=0;
                               //AppliedSales += (ABS(recSalCLE.Amount))/recGL."Currency Conversion Value-USD";
                               CashDue += (recSalCLE."Remaining Amount" / recGL."Currency Conversion Value-USD");
                               UNTIL recSalCLE.NEXT = 0;
                               CLEAR(NewDoc);
                               NewDoc:=recSIL."Document No.";
                               END;
                            UNTIL recSIL.NEXT=0;
                            */
                            recSalCLE.RESET();
                            recSalCLE.SETRANGE("Document No.", B_ID);
                            //recSalCLE.SETRANGE("Document Type",recSalCLE."Document Type"::Payment);
                            IF recSalCLE.FINDSET() THEN
                                REPEAT
                                    //MESSAGE('CLE Entry No %1 ',recSalCLE."Entry No.");
                                    recSalCLE.CALCFIELDS(Amount, "Remaining Amount");

                                    recCLErcpt.RESET();
                                    recCLErcpt.SETRANGE("Cust. Ledger Entry No.", recSalCLE."Entry No.");
                                    recCLErcpt.SETRANGE("Entry Type", recCLErcpt."Entry Type"::Application);
                                    IF recCLErcpt.FINDSET() THEN
                                        REPEAT
                                            //MESSAGE('Rcpt Entry No %1 ',recCLErcpt."Entry No.");
                                            AppliedSales += recCLErcpt.Amount / recGL."Currency Conversion Value-USD";
                                        UNTIL recCLErcpt.NEXT() = 0;
                                    //AppliedSales += (ABS(recSalCLE.Amount))/recGL."Currency Conversion Value-USD";
                                    CashDue += (recSalCLE."Remaining Amount" / recGL."Currency Conversion Value-USD");
                                UNTIL recSalCLE.NEXT() = 0;

                            //AppliedSales:=(Credits+Invoices) - CashDue;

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
                        recPurchLine.RESET();
                        recPurchLine.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurchLine.FINDSET() THEN
                            REPEAT
                                //recPurch.CALCFIELDS("Amount Including VAT");
                                Invoices_AP += (recPurchLine."Amount Including VAT" / recGL."Currency Conversion Value-USD");
                            UNTIL recPurchLine.NEXT() = 0;
                        Invoices_AP := ABS(Invoices_AP);

                        RecPurchCRLine.RESET();
                        RecPurchCRLine.SETRANGE("Booking ID Filter", B_ID);
                        IF RecPurchCRLine.FINDSET() THEN
                            REPEAT
                                //RecPurchCR.CALCFIELDS("Amount Including VAT");
                                debit += (RecPurchCRLine."Amount Including VAT" / recGL."Currency Conversion Value-USD");
                            UNTIL RecPurchCRLine.NEXT() = 0;
                        debit := ABS(debit);

                        recpurstage.RESET();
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

                        CLEAR(NewDoc);
                        recPurchLine.RESET();
                        recPurchLine.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurchLine.FINDSET() THEN
                            REPEAT
                                IF NewDoc <> recPurchLine."Document No." THEN BEGIN
                                    recpurVLE.RESET();
                                    recpurVLE.SETRANGE("Document No.", recPurchLine."Document No.");
                                    IF recpurVLE.FINDSET() THEN
                                        REPEAT
                                            recpurVLE.CALCFIELDS("Remaining Amount");

                                            recDVLEnew.RESET();
                                            recDVLEnew.SETRANGE("Vendor Ledger Entry No.", recpurVLE."Entry No.");
                                            recDVLEnew.SETRANGE("Entry Type", recDVLEnew."Entry Type"::Application);
                                            IF recDVLEnew.FINDSET() THEN
                                                REPEAT
                                                    AppliedAmt_AP += (recDVLEnew.Amount) / recGL."Currency Conversion Value-USD";
                                                UNTIL recDVLEnew.NEXT() = 0;

                                            R_Amt += (recpurVLE."Remaining Amount" / recGL."Currency Conversion Value-USD");
                                        UNTIL recpurVLE.NEXT() = 0;
                                    CLEAR(NewDoc);
                                    NewDoc := recPurchLine."Document No.";
                                END;
                            UNTIL recPurchLine.NEXT() = 0;
                        AppliedAmt_AP := ABS(AppliedAmt_AP);
                        R_Amt := ABS(R_Amt);

                        VoucherUnder := (exp_Order - Exp_CR) - Invoices_AP;
                        IF (Invoices - Credits) <> 0 THEN
                            ProfitPer := ((Invoices - Credits) - (Invoices_AP - debit)) / (Invoices - Credits) * 100;
                        IF (Invoices_AP - debit) <> 0 THEN
                            MarginPer := ((Invoices_AP - debit) - (Invoices - Credits)) / (Invoices_AP - debit) * 100;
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
                    Setfilter_AR;
                    InsertAppliedAR(B_ID);  //Pradeep@BEG---18/11/2020
                    Setfilter_AP;
                    UpadateAPVoucherStatus(B_ID);   //Pradeep@BEG---30/11/2020
                    Setfilter_Voucher;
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
        RecPurchCRLine1: Record "Purch. Cr. Memo Line";
        recUser: Record User;
        recVLEPayment: Record "Vendor Ledger Entry";
        recCLEPayment: Record "Cust. Ledger Entry";
        recCLErcpt: Record "Detailed Cust. Ledg. Entry";
        recSIL: Record "Sales Invoice Line";
        recPurchLine: Record "Purch. Inv. Line";
        recDVLEnew: Record "Detailed Vendor Ledg. Entry";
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
        RecPurchCRLine: Record "Purch. Cr. Memo Line";
        recPurchInvLine: Record "Purch. Inv. Line";
        recSales: Record "Sales Invoice Line";
        RecSalCR: Record "Sales Cr.Memo Line";
        recSalCLE: Record "Cust. Ledger Entry";
        recStageSales: Record "Staging Table";
        recPurch: Record "Purch. Inv. Header";
        recPurCR: Record "Purch. Cr. Memo Hdr.";
        recpurstage: Record "Purchase Line - Staging";
        recpurstage_CR: Record "Purchase Line - Staging";
        recpurVLE: Record "Vendor Ledger Entry";
        recPIVLine: Record "Purch. Inv. Line";
        RecPurchCRLine_AP: Record "Purch. Cr. Memo Line";
        PCMapplied: Decimal;
        PCMrem: Decimal;
        CurExp: Decimal;
        TotAR: Decimal;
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
        NewDoc: Code[30];
        AED: Boolean;
        USD: Boolean;
        B_Name: Text[100];
        AgentName: Text[100];
        S_Person: Code[30];
        B_ID: Code[30];
        PrevDoc: Code[30];
        DocType: Option " ","Order","Credit Memo";
        T_Date: Date;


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

                    RecTourWin.Init();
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
                                AppAmt += RecDCLE.Amount;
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
                                ;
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
                                AppAmt += (RecDCLE.Amount) / recGL."Currency Conversion Value-USD";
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
                                ;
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
                decPayment += (RecTourWin1."Total AR");
            UNTIL RecTourWin1.NEXT() = 0;
        IF USD = TRUE THEN
            decGrandTotalAR := (ABS(decInv) - (ABS(decCR) + ABS(decPayment))) / recGL."Currency Conversion Value-USD"
        ELSE
            decGrandTotalAR := ABS(decInv) - (ABS(decCR) + ABS(decPayment));

    end;

    local procedure InsertAppliedAR(BookingID: Code[50])
    var
        recTWT: Record "Tour window Transaction";
        recCLEar: Record "Cust. Ledger Entry";
        recCLEinsert: Record "Detailed Cust. Ledg. Entry";
        LastTransNo: Integer;
    begin
        //Pradeep@BEG----18/11/2020----Start
        recTWT.Reset();
        CLEAR(LastTransNo);
        recTWT.SETFILTER(TransNo, '>%1', 0);
        IF recTWT.FindLast() THEN
            LastTransNo := recTWT.TransNo + 1;

        recGL.Get();
        recCLEar.Reset();
        recCLEar.SETRANGE("Booking ID Filter", BookingID);
        recCLEar.SETRANGE("Document Type", recCLEar."Document Type"::"Credit Memo");
        IF recCLEar.FindSet() THEN
            REPEAT
                recCLEinsert.Reset();
                recCLEinsert.SETRANGE("Cust. Ledger Entry No.", recCLEar."Entry No.");
                recCLEinsert.SETRANGE("Entry Type", recCLEinsert."Entry Type"::Application);
                IF recCLEinsert.FindSet() THEN
                    REPEAT

                        recTWT.Reset();
                        recTWT.Init();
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
                        recTWT.Audit := CopyStr('AR-CR-Applied ' + recCLEinsert."Document No.", 1, 30);
                        recTWT."User ID" := CopyStr(recCLEinsert."User ID", 1, 30);
                        recUser.Reset();
                        recUser.SETRANGE("User Name", recCLEinsert."User ID");
                        IF recUser.FindFirst() THEN;
                        recTWT."User Name" := CopyStr(recUser."Full Name", 1, 30);

                        recTWT.Insert();
                        LastTransNo += 1;
                    UNTIL recCLEinsert.Next() = 0;

            UNTIL recCLEar.Next() = 0;
        //Pradeep@BEG----18/11/2020----End
    end;

    local procedure Setfilter_AP()
    begin
        recGL.Get();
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
                    IF RecPostDef.FINDSET() THEN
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
                        AppAmt := 0;
                        RecDVLE.RESET();
                        RecDVLE.SETRANGE("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SETFILTER("Document Type", '<>%1', RecDVLE."Document Type"::"Credit Memo");
                        RecDVLE.SETRANGE(Unapplied, FALSE);
                        //  RecDVLE.SETRANGE("Applied Vend. Ledger Entry No.",RecVLE."Closed by Entry No.");
                        RecDVLE.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                        IF RecDVLE.FINDSET() THEN
                            REPEAT
                                AppAmt += (RecDVLE.Amount);
                                RecTourWin.INIT();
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
                                ;
                                IF recVLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recVLEPayment."Payment Method Code";


                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                    END;
                UNTIL RecPurchInv.NEXT() = 0;

            //CR
            IF RecTourWin.FINDLAST() THEN;
            RecPurchCR_AP.RESET();
            RecPurchCR_AP.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchCR_AP.FINDSET() THEN
                REPEAT
                    RecPurchCR_AP.CALCFIELDS(RecPurchCR_AP."Amount Including VAT", RecPurchCR_AP.Amount);
                    //  RecTourWin.RESET;
                    RecTourWin.INIT;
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
                    IF RecPostDef.FINDSET() THEN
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
                    RecPostDef.RESET();    //30112020
                    RecPostDef.SETRANGE("No.", RecPurchInv."Customized PO No.");
                    IF RecPostDef.FINDSET() THEN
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
                                AppAmt += ((RecDVLE.Amount)) / recGL."Currency Conversion Value-USD";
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
                                ;
                                IF recVLEPayment.FINDSET() THEN;
                                RecTourWin."Payment Method Code" := recVLEPayment."Payment Method Code";

                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                        //    UNTIL RecPurchInv.NEXT = 0;

                    END;
                UNTIL RecPurchInv.NEXT() = 0;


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
                    IF RecPurchCRLine_AP.FINDSET() THEN;
                    RecTourWin."Customize PO No." := RecPurchCRLine_AP."Customised PO No.";
                    RecTourWin."Customize PO Line No." := RecPurchCRLine_AP."Customised PO Line No.";
                    RecTourWin.Voucher := RecPurchCRLine_AP."Voucher No Filter";
                    RecTourWin."VAT Amount Linked" := (RecPurchCR_AP."Amount Including VAT" - RecPurchCR_AP.Amount) / recGL."Currency Conversion Value-USD";
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchCRLine_AP."Customised PO No.");
                    IF RecPostDef.FINDSET() THEN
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
                decPaymentAP += (RecTourWin2."Total AP");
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
            RecPurchStage.RESET();
            RecPurchStage.SETRANGE(BookingRef_ID, B_ID);
            IF RecPurchStage.FINDSET() THEN
                RecPurchStage.SETCURRENTKEY("Voucher No Filter");
            REPEAT
                IF (PrevDoc <> RecPurchStage."Voucher No Filter") OR (DocType <> RecPurchStage."Document Type".AsInteger()) THEN BEGIN

                    // Dhaval Dangar
                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::Order then
                        DocType := DocType::Order;

                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        DocType := DocType::"Credit Memo";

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
                                Amt += RecPurchStage1."Amount Including VAT";     //Pradeep@BEG---adding---"Amount Including VAT" in place of "Line Amount"---12/04/2020
                                Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                                Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                                InvAmt += RecPurchStage1."Invoiced Amount";
                                TotTax += RecPurchStage1."Total Tax Deferred";
                                Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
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
                                RecPurchCRLine.RESET;
                                RecPurchCRLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                                RecPurchCRLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                                IF RecPurchCRLine.FINDSET THEN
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
                        DocType := DocType::Order;

                    if RecPurchStage."Document Type" = RecPurchStage."Document Type"::"Credit Memo" then
                        DocType := DocType::"Credit Memo";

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
        IF RecTourWin3.FINDSET() THEN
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

    local procedure UpadateAPVoucherStatus(BookID: Code[50])
    var
        recPostStag: Record "Purchase Line - Staging";
        recTWT: Record "Tour window Transaction";
    begin
        recTWT.RESET();
        recTWT.SETRANGE("Document Type", recTWT."Document Type"::Purchase);
        recTWT.SETRANGE("Booking ID", BookID);
        IF recTWT.FINDSET() THEN
            REPEAT
                recPostStag.RESET();
                recPostStag.SETRANGE(BookingRef_ID, BookID);
                recPostStag.SETRANGE("Voucher No Filter", recTWT.Voucher);
                recPostStag.SETRANGE(Invoiced, TRUE);
                IF recPostStag.FINDFIRST() THEN BEGIN
                    recTWT."Voucher Status" := TRUE;
                    recTWT.MODIFY();
                END;
            UNTIL recTWT.NEXT() = 0;
    end;
}