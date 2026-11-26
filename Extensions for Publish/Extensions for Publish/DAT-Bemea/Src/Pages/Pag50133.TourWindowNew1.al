page 50133 "Tour Window New1"
{
    PageType = Document;
    UsageCategory = Documents;
    SourceTable = "Tour Window";
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group("Tour Window")
            {
                field(Reference; B_ID)
                {
                    Caption = 'B_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the B_ID field.';
                    trigger OnValidate()
                    begin

                        RecStaging.RESET();
                        RecStaging.SETRANGE(BOOKING_ID, B_ID);
                        IF RecStaging.FINDSET() THEN BEGIN
                            B_Name := RecStaging.PAXNAM;
                            RecCust.RESET();
                            RecCust.SETRANGE("No.", RecStaging.CUSTOMER_NO);
                            IF RecCust.FINDSET() THEN;
                            AgentName := RecCust.Name;
                            T_Date := RecStaging.SRVDTFRM;
                            RecStaging2.RESET();
                            RecStaging2.SETRANGE(BOOKING_ID, B_ID);
                            RecStaging2.SETRANGE(DATA_SOURCE, 'TBOXDA_UAE_AP_INV');
                            IF RecStaging2.FINDSET() THEN
                                S_Person := RecStaging2.SALESPERSON_CODE;
                            RecTourWin.SETRANGE("Booking ID", B_ID);
                            IF RecTourWin.FINDSET() THEN
                                RecTourWin.DELETEALL();
                        END;
                    end;
                }
                field("Booking Name"; B_Name)
                {
                    Caption = 'B_Name';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the B_Name field.';
                }
                field("Agent Name"; AgentName)
                {
                    Caption = 'AgentName';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AgentName field.';
                }
                field("Travel Date"; T_Date)
                {
                    Caption = 'T_Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the T_Date field.';
                }
                field(Consultant; S_Person)
                {
                    Caption = 'S_Person';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the S_Person field.';
                }
            }
            group("Display Values In")
            {
                field("Base(AED)"; AED)
                {
                    Caption = 'AED';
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
                    Caption = 'USD';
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
                field(BookingCost; Invoices_AP)
                {
                    Caption = 'Invoices_AP';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoices_AP field.';
                }
                field(Plus; Invoices_AP - Invoices)
                {
                    Caption = 'Invoices_AP - Invoices';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoices_AP - Invoices field.';
                }
                field(Markup; ProfitPer)
                {
                    Caption = 'ProfitPer';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ProfitPer field.';
                }
                field(Retail; Retail)
                {
                    Caption = 'Retail';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Retail field.';
                }
                field(Less; Less)
                {
                    Caption = 'Less';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Less field.';
                }
                field(Commission; Commission)
                {
                    Caption = 'Commission';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Commission field.';
                }
                field(Agent; Invoices)
                {
                    Caption = 'Invoices';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoices field.';
                }
                group("Debtors Summary")
                {
                    Editable = false;
                    field(Invoices; Invoices)
                    {
                        Caption = 'Invoices';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices field.';
                    }
                    field(Credits; Credits)
                    {
                        Caption = 'Credits';
                        ToolTip = 'Specifies the value of the Credits field.';
                    }
                    field("Current Revenue"; Invoices + Credits)
                    {
                        Caption = 'Invoices + Credits';
                        ToolTip = 'Specifies the value of the Invoices + Credits field.';
                    }
                    field(Receipts; AppliedSales)
                    {
                        Caption = 'AppliedSales';
                        ToolTip = 'Specifies the value of the AppliedSales field.';
                    }
                    field("Cash Due"; CashDue)
                    {
                        Caption = 'CashDue';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the CashDue field.';
                    }
                    field("To be Invoiced"; TobeInvoice - Invoices)
                    {
                        Caption = 'TobeInvoice - Invoices';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the TobeInvoice - Invoices field.';
                    }
                    field("Total Outstanding"; Invoices - (Credits + AppliedSales))
                    {
                        Caption = 'Invoices - (Credits + AppliedSales)';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices - (Credits + AppliedSales) field.';
                    }
                }
                group("Creditors Summary")
                {
                    Editable = false;
                    field("Invoices AP"; Invoices_AP)
                    {
                        Caption = 'Invoices_AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices_AP field.';
                    }
                    field("Credits AP"; debit)
                    {
                        Caption = 'debit';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the debit field.';
                    }
                    field("Current Expenses"; exp_Order - Exp_CR)
                    {
                        Caption = 'exp_Order - Exp_CR';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the exp_Order - Exp_CR field.';
                    }
                    field(Cheques; AppliedAmt_AP)
                    {
                        Caption = 'AppliedAmt_AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the AppliedAmt_AP field.';
                    }
                    field("Cash Owed"; R_Amt)
                    {
                        Caption = 'R_Amt';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the R_Amt field.';
                    }
                    field("Outstanding Vouchers"; R_Amt - debit)
                    {
                        Caption = 'R_Amt - debit';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the R_Amt - debit field.';
                    }
                    field("Total Outstanding AP"; R_Amt - (R_Amt - debit))
                    {
                        Caption = 'R_Amt - (R_Amt - debit)';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the R_Amt - (R_Amt - debit) field.';
                    }
                }
                group("Booking Profit Exp. Summary")
                {
                    Editable = false;
                    field("Booking Cost"; Invoices_AP)
                    {
                        Caption = 'Invoices_AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices_AP field.';
                    }
                    field("Agent Value"; Invoices)
                    {
                        Caption = 'Invoices';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices field.';
                    }
                    field("Profit Value"; ABS(Invoices_AP - Invoices))
                    {
                        Caption = 'ABS(Invoices_AP - Invoices)';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ABS(Invoices_AP - Invoices) field.';
                    }
                    field("Profit Percentage"; ProfitPer)
                    {
                        Caption = 'ProfitPer';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ProfitPer field.';
                    }
                    field("Margin Percentage"; MarginPer)
                    {
                        Caption = 'MarginPer';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the MarginPer field.';
                    }
                }
                group("Current Profit:")
                {
                    Editable = false;
                    field("Booking Cost Profit"; Invoices_AP)
                    {
                        Caption = 'Invoices_AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices_AP field.';
                    }
                    field("Voucher Under/Over"; (exp_Order - Exp_CR) - Invoices_AP)
                    {
                        Caption = '(exp_Order - Exp_CR) - Invoices_AP';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the (exp_Order - Exp_CR) - Invoices_AP field.';
                    }
                    field("Booking Revenue"; Invoices)
                    {
                        Caption = 'Invoices';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Invoices field.';
                    }
                    field(Profit; PValue)
                    {
                        Caption = 'PValue';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the PValue field.';
                    }
                    field("Profit %"; ProfitPer1)
                    {
                        Caption = 'ProfitPer1';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the ProfitPer1 field.';
                    }
                    field("Margin %"; MarginPer1)
                    {
                        Caption = 'MarginPer1';
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the MarginPer1 field.';
                    }
                }
            }
            group("AR Transactions")
            {
                Editable = false;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                part("AR Details"; "AR Details")
                {
                    Caption = 'AR Details';
                }
            }
            group("AP Transactions")
            {
                Editable = false;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                part("APTransactions"; "AP Details")
                {
                    Caption = 'AP Transactions';
                }
            }
            group(Vouchers)
            {
                Editable = false;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                part("Voucher Details"; "Voucher Details")
                {
                    Caption = 'Voucher Details';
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
                        recSales.SETRANGE("Booking ID Filter", B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                recSales.CALCFIELDS("Amount Including VAT");
                                Invoices += recSales."Amount Including VAT";
                            UNTIL recSales.NEXT() = 0;

                        RecSalCR.RESET();
                        RecSalCR.SETRANGE("Booking ID Filter", B_ID);
                        IF RecSalCR.FINDSET() THEN
                            REPEAT
                                RecSalCR.CALCFIELDS("Amount Including VAT");
                                Credits += RecSalCR."Amount Including VAT";
                            UNTIL RecSalCR.NEXT() = 0;

                        recSales.RESET();
                        recSales.SETRANGE("Booking ID Filter", B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                recSalCLE.RESET();
                                recSalCLE.SETRANGE("Document No.", recSales."No.");
                                IF recSalCLE.FINDSET() THEN
                                    REPEAT
                                        AppliedSales += ABS(recSalCLE."Closed by Amount");
                                        CashDue += recSalCLE."Remaining Amount";
                                    UNTIL recSalCLE.NEXT() = 0;
                            UNTIL recSales.NEXT() = 0;

                        recStageSales.RESET();
                        recStageSales.SETRANGE(BOOKING_ID, B_ID);
                        recStageSales.SETRANGE(DATA_SOURCE, 'TBOXDA_UAE_AR_INV');
                        IF recStageSales.FINDSET() THEN
                            REPEAT
                                TobeInvoice += recStageSales."Sales Price incl all Taxes";
                            UNTIL recStageSales.NEXT() = 0;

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
                        IF RecPurchStage.FINDSET() THEN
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

                        recPurch.RESET();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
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
                            ProfitPer1 := PValue / (Invoices + VoucherUnder) * 100;
                        IF (Invoices_AP <> 0) OR (VoucherUnder <> 0) THEN
                            MarginPer1 := PValue / (Invoices_AP + VoucherUnder) * 100;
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

                        recSales.RESET();
                        recSales.SETRANGE("Booking ID Filter", B_ID);
                        IF recSales.FINDSET() THEN
                            REPEAT
                                recSalCLE.RESET();
                                recSalCLE.SETRANGE("Document No.", recSales."No.");
                                IF recSalCLE.FINDSET() THEN
                                    REPEAT
                                        AppliedSales += (ABS(recSalCLE."Closed by Amount")) / recGL."Currency Conversion Value-USD";
                                        CashDue += (recSalCLE."Remaining Amount" / recGL."Currency Conversion Value-USD");
                                    UNTIL recSalCLE.NEXT() = 0;
                            UNTIL recSales.NEXT() = 0;

                        recStageSales.RESET();
                        recStageSales.SETRANGE(BOOKING_ID, B_ID);
                        recStageSales.SETRANGE(DATA_SOURCE, 'TBOXDA_UAE_AR_INV');
                        IF recStageSales.FINDSET() THEN
                            REPEAT
                                TobeInvoice += (recStageSales."Sales Price incl all Taxes" / recGL."Currency Conversion Value-USD");
                            UNTIL recStageSales.NEXT() = 0;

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

                        recpurstage.RESET();
                        recpurstage.SETRANGE(BookingRef_ID, B_ID);
                        recpurstage.SETRANGE("Document Type", recpurstage."Document Type"::Order);
                        IF RecPurchStage.FINDSET() THEN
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

                        recPurch.RESET();
                        recPurch.SETRANGE("Booking ID Filter", B_ID);
                        IF recPurch.FINDSET() THEN
                            REPEAT
                                recpurVLE.RESET();
                                recpurVLE.SETRANGE("Document No.", recPurch."No.");
                                IF recpurVLE.FINDSET() THEN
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
                    END; //USD

                    //Summary

                    //Summary

                    Setfilter_AR();
                    Setfilter_AP();
                    Setfilter_Voucher();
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
        RecVLE: Record "Vendor Ledger Entry";
        RecVend: Record Vendor;
        RecPurchInv: Record "Purch. Inv. Header";
        RecPurchCR: Record "Purch. Cr. Memo Hdr.";
        RecDVLE: Record "Detailed Vendor Ledg. Entry";
        RecPostDef: Record "Purchase Header - Staging";
        RecPurchStage: Record "Purchase Line - Staging";
        RecPurchStage1: Record "Purchase Line - Staging";
        RecPurchStage1_CR: Record "Purchase Line - Staging";
        recPIVLine: Record "Purch. Inv. Line";
        RecStaging: Record "Staging Table";
        RecStaging2: Record "Staging Table";
        RecCust: Record Customer;
        RecSalesInv: Record "Sales Invoice Header";
        RecTourWin: Record "Tour window Transaction";
        RecCLE: Record "Cust. Ledger Entry";
        RecCLE1: Record "Cust. Ledger Entry";
        RecCLE2: Record "Cust. Ledger Entry";
        RecSalesCR: Record "Sales Cr.Memo Header";
        recGL: Record "General Ledger Setup";
        RecDCLE: Record "Detailed Cust. Ledg. Entry";
        RecPurchStage2: Record "Purchase Line - Staging";
        RecPurchStage3: Record "Purchase Line - Staging";
        recPurchInvLine: Record "Purch. Inv. Line";
        RecPurchCRLine: Record "Purch. Cr. Memo Line";
        recSales: Record "Sales Invoice Header";
        RecSalCR: Record "Sales Cr.Memo Header";
        recStageSales: Record "Staging Table";
        recPurch: Record "Purch. Inv. Header";
        recPurCR: Record "Purch. Cr. Memo Hdr.";
        recpurstage: Record "Purchase Line - Staging";
        recpurstage_CR: Record "Purchase Line - Staging";
        recpurVLE: Record "Vendor Ledger Entry";
        recSalCLE: Record "Cust. Ledger Entry";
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

    local procedure Setfilter_AR()
    begin
        recGL.GET();
        IF AED = TRUE THEN BEGIN
            RecSalesInv.RESET();
            RecSalesInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesInv.FINDSET() THEN
                REPEAT
                    RecSalesInv.CALCFIELDS(RecSalesInv."Amount Including VAT", RecSalesInv.Amount);
                    RecTourWin.RESET();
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
                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN;
                    RecSalesCR.RESET();
                    RecSalesCR.SETRANGE("Applies-to Doc. No.", RecSalesInv."No.");
                    IF RecSalesCR.FINDSET() THEN;
                    RecSalesCR.CALCFIELDS(RecSalesCR.Amount, RecSalesCR."Amount Including VAT");
                    RecTourWin."Total AR" := RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"));
                    RecTourWin.TransNo += 1;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();
                    //Payment Entry
                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDCLE.RESET();
                        RecDCLE.SETRANGE("Entry Type", RecDCLE."Entry Type"::Application);
                        RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.", RecCLE."Closed by Entry No.");
                        RecDCLE.SETRANGE("Cust. Ledger Entry No.", RecCLE."Entry No.");
                        IF RecDCLE.FINDSET() THEN
                            REPEAT
                                AppAmt += ABS(RecDCLE.Amount);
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
                                RecTourWin."Total AR" := RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecDCLE.Amount));
                                RecTourWin.TransNo += 1;
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin."Entry No." := RecDCLE."Entry No.";
                                TotAR += RecTourWin."Total AR";
                                RecTourWin.INSERT();
                            UNTIL RecDCLE.NEXT() = 0;
                    END;
                UNTIL RecSalesInv.NEXT() = 0;
        END;  //AED

        //USD

        IF USD = TRUE THEN BEGIN
            RecSalesInv.RESET();
            RecSalesInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecSalesInv.FINDSET() THEN
                REPEAT
                    RecSalesInv.CALCFIELDS(RecSalesInv."Amount Including VAT", RecSalesInv.Amount);
                    RecTourWin.RESET();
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
                    RecTourWin."Total AR" := (RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecCLE."Closed by Amount"))) / recGL."Currency Conversion Value-USD";
                    RecTourWin.TransNo += 1;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();
                    //Payment Entry
                    RecCLE.RESET();
                    RecCLE.SETRANGE("Document No.", RecSalesInv."No.");
                    IF RecCLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDCLE.RESET();
                        RecDCLE.SETRANGE("Entry Type", RecDCLE."Entry Type"::Application);
                        RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.", RecCLE."Closed by Entry No.");
                        RecDCLE.SETRANGE("Cust. Ledger Entry No.", RecCLE."Entry No.");
                        IF RecDCLE.FINDSET() THEN
                            REPEAT
                                AppAmt += (ABS(RecDCLE.Amount)) / recGL."Currency Conversion Value-USD";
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
                                RecTourWin."Total AR" := (RecSalesInv."Amount Including VAT" - (RecSalesCR."Amount Including VAT" + ABS(RecDCLE.Amount))) / recGL."Currency Conversion Value-USD";
                                RecTourWin.TransNo += 1;
                                RecTourWin."Entry No." := RecDCLE."Entry No.";
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin.INSERT();
                            UNTIL RecDCLE.NEXT() = 0;
                    END;
                UNTIL RecSalesInv.NEXT() = 0;
        END;
    end;

    local procedure Setfilter_AP()
    begin
        recGL.GET();
        IF AED = TRUE THEN BEGIN
            RecPurchInv.RESET();
            RecPurchInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchInv.FINDSET() THEN
                REPEAT
                    RecPurchInv.CALCFIELDS(RecPurchInv."Amount Including VAT", RecPurchInv.Amount);
                    RecTourWin.RESET();
                    RecTourWin.INIT();
                    RecTourWin.Supplier := RecPurchInv."Buy-from Vendor No.";
                    RecTourWin.Date := RecPurchInv."Posting Date";
                    RecTourWin.Reference := RecPurchInv."No.";
                    RecTourWin.Apply := RecPurchInv."Vendor Invoice No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchInv."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchInv.Amount;

                    RecTourWin."Trans Amount Incl VAT" := RecPurchInv."Amount Including VAT";
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN;
                    RecPurchCR.RESET();
                    RecPurchCR.SETRANGE("Applies-to Doc. No.", RecPurchInv."No.");
                    IF RecPurchCR.FINDSET() THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount, RecPurchCR."Amount Including VAT");
                    RecTourWin."Total AP" := RecPurchInv."Amount Including VAT" - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"));
                    RecTourWin.TransNo += 1;
                    RecPurchInv.CALCFIELDS("Customized PO No.");
                    RecTourWin."Customize PO No." := RecPurchInv."Customized PO No.";
                    recPIVLine.RESET();
                    recPIVLine.SETRANGE("Document No.", RecPurchInv."No.");
                    IF recPIVLine.FINDSET() THEN
                        RecTourWin."Customize PO Line No." := recPIVLine."Customised PO Line No.";
                    // RecTourWin."Customize PO Line No." := RecPurchInv.
                    RecTourWin."VAT Amount Linked" := RecPurchInv."Amount Including VAT" - RecPurchInv.Amount;
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchInv."Customized PO No.");
                    IF RecPostDef.FINDSET() THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;
                    RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();

                    //Payment Entry
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN BEGIN
                        AppAmt := 0;
                        RecDVLE.RESET();
                        RecDVLE.SETRANGE("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SETRANGE("Applied Vend. Ledger Entry No.", RecVLE."Closed by Entry No.");
                        RecDVLE.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                        IF RecDVLE.FINDSET() THEN
                            REPEAT
                                AppAmt += ABS(RecDVLE.Amount);
                                RecTourWin.INIT();
                                RecTourWin.Agent := RecVLE."Vendor No.";
                                RecTourWin.Date := RecDVLE."Posting Date";
                                RecTourWin.Reference := RecDVLE."Document No.";
                                RecTourWin.Apply := RecPurchInv."No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                                RecTourWin.Currency := RecDVLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDVLE.Amount;
                                RecTourWin."Trans Amount Incl VAT" := RecDVLE.Amount;
                                RecTourWin."Total AP" := RecPurchInv."Amount Including VAT" - (RecPurchCR."Amount Including VAT" + ABS(RecDVLE.Amount));
                                RecTourWin.TransNo += 1;
                                RecTourWin."Booking ID" := B_ID;
                                RecTourWin."Entry No." := RecDVLE."Entry No.";

                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                    END;
                UNTIL RecPurchInv.NEXT() = 0;
        END;
        //AED

        //USD

        IF USD = TRUE THEN BEGIN
            RecPurchInv.RESET();
            RecPurchInv.SETRANGE("Booking ID Filter", B_ID);
            IF RecPurchInv.FINDSET() THEN
                REPEAT
                    RecPurchInv.CALCFIELDS(RecPurchInv."Amount Including VAT", RecPurchInv.Amount);
                    RecTourWin.RESET();
                    RecTourWin.INIT();
                    RecTourWin.Supplier := RecPurchInv."Buy-from Vendor No.";
                    RecTourWin.Date := RecPurchInv."Posting Date";
                    RecTourWin.Reference := RecPurchInv."No.";
                    RecTourWin.Apply := RecPurchInv."Vendor Invoice No.";
                    RecTourWin.Tran_Type := 'Invoice';
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                    RecTourWin.Currency := RecPurchInv."Currency Code";
                    RecTourWin.Trans_Amount := RecPurchInv.Amount / recGL."Currency Conversion Value-USD";

                    RecTourWin."Trans Amount Incl VAT" := RecPurchInv."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN;

                    RecPurchCR.RESET();
                    RecPurchCR.SETRANGE("Applies-to Doc. No.", RecPurchInv."No.");
                    IF RecPurchCR.FINDSET() THEN;
                    RecPurchCR.CALCFIELDS(RecPurchCR.Amount, RecPurchCR."Amount Including VAT");
                    RecTourWin."Total AP" := (RecPurchInv."Amount Including VAT" - (RecPurchCR."Amount Including VAT" + ABS(RecVLE."Closed by Amount"))) / recGL."Currency Conversion Value-USD";
                    RecTourWin.TransNo += 1;
                    RecPurchInv.CALCFIELDS("Customized PO No.");
                    RecTourWin."Customize PO No." := RecPurchInv."Customized PO No.";
                    recPIVLine.RESET();
                    recPIVLine.SETRANGE("Document No.", RecPurchInv."No.");
                    IF recPIVLine.FINDSET() THEN
                        RecTourWin."Customize PO Line No." := recPIVLine."Customised PO Line No.";
                    RecTourWin."VAT Amount Linked" := (RecPurchInv."Amount Including VAT" - RecPurchInv.Amount) / recGL."Currency Conversion Value-USD";
                    RecPostDef.RESET();
                    RecPostDef.SETRANGE("No.", RecPurchInv."Customized PO No.");
                    IF RecPostDef.FINDSET() THEN;
                    RecTourWin."Voucher Status" := RecPostDef.Invoice;
                    RecTourWin.Voucher := RecPurchInv."Voucher No Filter";
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();
                    //Payment Entry
                    RecVLE.RESET();
                    RecVLE.SETRANGE("Document No.", RecPurchInv."No.");
                    IF RecVLE.FINDSET() THEN BEGIN
                        // REPEAT
                        AppAmt := 0;
                        RecDVLE.RESET();
                        RecDVLE.SETRANGE("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SETRANGE("Applied Vend. Ledger Entry No.", RecVLE."Closed by Entry No.");
                        RecDVLE.SETRANGE("Vendor Ledger Entry No.", RecVLE."Entry No.");
                        IF RecDVLE.FINDSET() THEN
                            REPEAT
                                AppAmt += (ABS(RecDVLE.Amount)) / recGL."Currency Conversion Value-USD";
                                RecTourWin.INIT();
                                RecTourWin.Agent := RecVLE."Vendor No.";
                                RecTourWin.Date := RecDVLE."Posting Date";
                                RecTourWin.Reference := RecDVLE."Document No.";
                                RecTourWin.Apply := RecPurchInv."No.";
                                RecTourWin.Tran_Type := 'Payment';
                                RecTourWin."Document Type" := RecTourWin."Document Type"::Purchase;
                                RecTourWin.Currency := RecDVLE."Currency Code";
                                RecTourWin.Trans_Amount := RecDVLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Trans Amount Incl VAT" := RecDVLE.Amount / recGL."Currency Conversion Value-USD";
                                RecTourWin."Total AP" := (RecPurchInv."Amount Including VAT" - (RecPurchCR."Amount Including VAT" + ABS(RecDVLE.Amount))) / recGL."Currency Conversion Value-USD";
                                RecTourWin.TransNo += 1;
                                RecTourWin."Entry No." := RecDVLE."Entry No.";
                                RecTourWin."Booking ID" := B_ID;

                                RecTourWin.INSERT();
                            UNTIL RecDVLE.NEXT() = 0;
                        //    UNTIL RecPurchInv.NEXT = 0;
                    END;
                UNTIL RecPurchInv.NEXT() = 0;
        END;
        //USD
    end;

    local procedure Setfilter_Voucher()
    begin
        recGL.GET();
        IF AED = TRUE THEN BEGIN
            RecPurchStage.RESET();
            RecPurchStage.SETRANGE(BookingRef_ID, B_ID);
            IF RecPurchStage.FINDSET() THEN
                RecPurchStage.SETCURRENTKEY("Voucher No Filter");

            REPEAT
                IF PrevDoc <> RecPurchStage."Voucher No Filter" THEN BEGIN
                    RecTourWin.RESET();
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
                    RecPurchStage1.RESET();
                    RecPurchStage1.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage1.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage1.SETRANGE("Document Type", RecPurchStage1."Document Type"::Order);
                    IF RecPurchStage1.FINDSET() THEN
                        REPEAT
                            Amt += RecPurchStage1."Line Amount";
                            Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                            Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                            InvAmt += RecPurchStage1."Invoiced Amount";
                            TotTax += RecPurchStage1."Total Tax Deferred";
                            Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                        UNTIL RecPurchStage1.NEXT() = 0;

                    RecPurchStage1_CR.RESET();
                    RecPurchStage1_CR.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage1_CR.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage1_CR.SETRANGE("Document Type", RecPurchStage1_CR."Document Type"::"Credit Memo");
                    IF RecPurchStage1_CR.FINDSET() THEN
                        REPEAT
                            Amt_CR += RecPurchStage1_CR."Line Amount";
                            TotTax_CR += RecPurchStage1_CR."Total Tax Deferred";
                        //     Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                        //     Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                        //    Amt3 += RecPurchStage1."Invoiced Amount";
                        //    Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                        UNTIL RecPurchStage1_CR.NEXT() = 0;

                    RecPurchStage2.RESET();
                    RecPurchStage2.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage2.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage2.SETRANGE("Document Type", RecPurchStage2."Document Type"::Order);
                    IF RecPurchStage2.FINDSET() THEN
                        REPEAT
                            OrderAmt += RecPurchStage2."Line Amount" + RecPurchStage2."Total Tax Deferred";
                        UNTIL RecPurchStage2.NEXT() = 0;
                    RecPurchStage3.RESET();
                    RecPurchStage3.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage3.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage3.SETRANGE("Document Type", RecPurchStage3."Document Type"::"Credit Memo");
                    IF RecPurchStage3.FINDSET() THEN
                        REPEAT
                            OrderCR += RecPurchStage3."Line Amount" + RecPurchStage3."Total Tax Deferred";
                        UNTIL RecPurchStage2.NEXT() = 0;

                    recPurchInvLine.RESET();
                    recPurchInvLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                    recPurchInvLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    IF recPurchInvLine.FINDSET() THEN
                        REPEAT
                            VATLinkOrder += recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount;
                            Amt3 += recPurchInvLine."Amount Including VAT";
                        UNTIL recPurchInvLine.NEXT() = 0;

                    RecPurchCRLine.RESET();
                    RecPurchCRLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                    RecPurchCRLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    IF RecPurchCRLine.FINDSET() THEN
                        REPEAT
                            VATLinkCR += RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount;
                            Amt3_CR += RecPurchCRLine."Amount Including VAT";
                        UNTIL RecPurchCRLine.NEXT() = 0;

                    RecTourWin.Voucher := RecPurchStage."Voucher No Filter";
                    RecTourWin.Cost := Amt - Amt_CR;
                    RecTourWin.Outstanding := Amt1;
                    RecTourWin.Vouchered := OrderAmt - OrderCR; //Amt2;
                    RecTourWin."Under/Over" := (Amt3 - Amt3_CR) - RecTourWin.Vouchered;
                    RecTourWin.Invoice := InvAmt;
                    RecTourWin.Trans_Amount := Amt3;
                    RecTourWin."Customize PO No." := RecPurchStage."No.";
                    RecTourWin."Customize PO Line No." := RecPurchStage."Line No.";
                    RecTourWin."VAT Amount" := TotTax - TotTax_CR;
                    RecTourWin."Cost Amoun Incl.VAT" := RecTourWin.Cost + RecTourWin."VAT Amount";
                    PrevDoc := RecPurchStage.BookingRef_ID;
                    RecTourWin."Voucher Status" := RecPurchStage.Invoiced;
                    RecTourWin."VAT Amount Linked" := VATLinkOrder - VATLinkCR;
                    RecTourWin."Remaining Amount not Invoiced" := Amt4;
                    RecTourWin."Total Voucher" := OrderAmt - OrderCR;
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Voucher;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();
                END;
            UNTIL RecPurchInv.NEXT() = 0;
        END;
        //AED

        //USD
        IF USD = TRUE THEN BEGIN
            RecPurchStage.RESET();
            RecPurchStage.SETRANGE(BookingRef_ID, B_ID);
            IF RecPurchStage.FINDSET() THEN
                RecPurchStage.SETCURRENTKEY("Voucher No Filter");

            REPEAT
                IF PrevDoc <> RecPurchStage."Voucher No Filter" THEN BEGIN
                    RecTourWin.RESET();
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
                    RecPurchStage1.RESET();
                    RecPurchStage1.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage1.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage1.SETRANGE("Document Type", RecPurchStage1."Document Type"::Order);
                    IF RecPurchStage1.FINDSET() THEN
                        REPEAT
                            Amt += RecPurchStage1."Line Amount" / recGL."Currency Conversion Value-USD";
                            Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced" / recGL."Currency Conversion Value-USD";
                            Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred" / recGL."Currency Conversion Value-USD";
                            InvAmt += RecPurchStage1."Invoiced Amount" / recGL."Currency Conversion Value-USD";
                            TotTax += RecPurchStage1."Total Tax Deferred" / recGL."Currency Conversion Value-USD";
                            Amt4 += (RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount") / recGL."Currency Conversion Value-USD";
                        UNTIL RecPurchStage1.NEXT() = 0;

                    RecPurchStage1_CR.RESET();
                    RecPurchStage1_CR.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage1_CR.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage1_CR.SETRANGE("Document Type", RecPurchStage1_CR."Document Type"::"Credit Memo");
                    IF RecPurchStage1_CR.FINDSET() THEN
                        REPEAT
                            Amt_CR += RecPurchStage1_CR."Line Amount" / recGL."Currency Conversion Value-USD";
                            TotTax_CR += RecPurchStage1_CR."Total Tax Deferred" / recGL."Currency Conversion Value-USD";
                        //     Amt1 += RecPurchStage1."Amt. Deferred Not Invoiced";
                        //     Amt2 += RecPurchStage1."Line Amount" + RecPurchStage1."Total Tax Deferred";
                        //    Amt3 += RecPurchStage1."Invoiced Amount";
                        //    Amt4 += RecPurchStage1."Amt. Deferred Not Invoiced" + RecPurchStage1."Customised Tax Amount";
                        UNTIL RecPurchStage1_CR.NEXT() = 0;

                    RecPurchStage2.RESET();
                    RecPurchStage2.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage2.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage2.SETRANGE("Document Type", RecPurchStage2."Document Type"::Order);
                    IF RecPurchStage2.FINDSET() THEN
                        REPEAT
                            OrderAmt += (RecPurchStage2."Line Amount" + RecPurchStage2."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                        UNTIL RecPurchStage2.NEXT() = 0;
                    RecPurchStage3.RESET();
                    RecPurchStage3.SETRANGE(BookingRef_ID, RecPurchStage.BookingRef_ID);
                    RecPurchStage3.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    RecPurchStage3.SETRANGE("Document Type", RecPurchStage3."Document Type"::"Credit Memo");
                    IF RecPurchStage3.FINDSET() THEN
                        REPEAT
                            OrderCR += (RecPurchStage3."Line Amount" + RecPurchStage3."Total Tax Deferred") / recGL."Currency Conversion Value-USD";
                        UNTIL RecPurchStage2.NEXT() = 0;

                    recPurchInvLine.RESET();
                    recPurchInvLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                    recPurchInvLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    IF recPurchInvLine.FINDSET() THEN
                        REPEAT
                            VATLinkOrder += (recPurchInvLine."Amount Including VAT" - recPurchInvLine.Amount) / recGL."Currency Conversion Value-USD";
                            Amt3 += recPurchInvLine."Amount Including VAT";
                        UNTIL recPurchInvLine.NEXT() = 0;

                    RecPurchCRLine.RESET();
                    RecPurchCRLine.SETRANGE("Booking ID Filter", RecPurchStage.BookingRef_ID);
                    RecPurchCRLine.SETRANGE("Voucher No Filter", RecPurchStage."Voucher No Filter");
                    IF RecPurchCRLine.FINDSET() THEN
                        REPEAT
                            VATLinkCR += (RecPurchCRLine."Amount Including VAT" - RecPurchCRLine.Amount) / recGL."Currency Conversion Value-USD";
                            Amt3_CR += RecPurchCRLine."Amount Including VAT" / recGL."Currency Conversion Value-USD";
                        UNTIL RecPurchCRLine.NEXT() = 0;

                    RecTourWin.Voucher := RecPurchStage."Voucher No Filter";
                    RecTourWin.Cost := Amt - Amt_CR;
                    RecTourWin.Outstanding := Amt1;
                    RecTourWin.Vouchered := OrderAmt - OrderCR; //Amt2;
                    RecTourWin."Under/Over" := (Amt3 - Amt3_CR) - RecTourWin.Vouchered;
                    RecTourWin.Invoice := InvAmt;
                    RecTourWin.Trans_Amount := Amt3;
                    RecTourWin."Customize PO No." := RecPurchStage."No.";
                    RecTourWin."Customize PO Line No." := RecPurchStage."Line No.";
                    RecTourWin."VAT Amount" := TotTax - TotTax_CR;
                    RecTourWin."Cost Amoun Incl.VAT" := RecTourWin.Cost + RecTourWin."VAT Amount";
                    PrevDoc := RecPurchStage.BookingRef_ID;
                    RecTourWin."Voucher Status" := RecPurchStage.Invoiced;
                    RecTourWin."VAT Amount Linked" := VATLinkOrder - VATLinkCR;
                    RecTourWin."Remaining Amount not Invoiced" := Amt4;
                    RecTourWin."Total Voucher" := OrderAmt - OrderCR;
                    RecTourWin."Document Type" := RecTourWin."Document Type"::Voucher;
                    RecTourWin."Booking ID" := B_ID;
                    RecTourWin.INSERT();
                END;
            UNTIL RecPurchInv.NEXT() = 0;
        END;
        //USD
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
    end;
}