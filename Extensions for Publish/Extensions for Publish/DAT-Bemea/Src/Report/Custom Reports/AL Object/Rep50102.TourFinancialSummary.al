report 50102 "Tour Financial Summary"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/TourFinancialSummary.rdl';

    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = SRVDTFRM, "Booking ID Filter";
            column(COMPANYNAME; CompanyName)
            {
            }
            // column(CurrReport_PAGENO; CurrReport.PageNo())
            // {
            // }
            column(PAGENOCaption; PAGENOCaptionLbl)
            {
            }
            column(No_SalesInvoiceHeader; "Sales Invoice Header"."No.")
            {
            }
            column(BilltoCustomerNo_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Customer No.")
            {
            }
            column(BilltoName_SalesInvoiceHeader; "Sales Invoice Header"."Bill-to Name")
            {
            }
            column(PostingDate_SalesInvoiceHeader; TravelDate)
            {
            }
            column(g_txtBookingRefValue; "Sales Invoice Header"."Booking ID Filter")
            {
            }
            column(g_cdeBranchCode; "Sales Invoice Header"."Shortcut Dimension 1 Code")
            {
            }
            column(g_txtBranchName; g_txtBranchName)
            {
            }
            column(g_cdeDepartmentCode; "Sales Invoice Header"."Shortcut Dimension 2 Code")
            {
            }
            column(g_cdeDepartmentName; g_cdeDepartmentName)
            {
            }
            column(g_decPurchPmtRcvd; AppliedPaid)
            {
            }
            column(g_decTotDirectUnitCost; g_decTotDirectUnitCost)
            {
            }
            column(g_decSalesPmtRcvd; AppliedRcpt)
            {
            }
            column(Text001; Text001Lbl)
            {
            }
            column(Text002; Text002Lbl)
            {
            }
            column(Period; DATE2DMY(TravelDate, 2))
            {
            }
            column(g_decTotSalesAmt; TotalSales)
            {
            }
            column(g_decTotPurchAmt; TotalCost)
            {
            }
            column(g_decTotOpenPurchAmt; g_decTotOpenPurchAmt)
            {
            }
            column(g_decTotClosePurchAmt; g_decTotClosePurchAmt)
            {
            }
            column(Name; Name)
            {
            }
            column(BookingCost; BookingCost)
            {
            }
            column(bookingAmt; gdectotalbookingAmt)
            {
            }
            column(Consultant; Consultant)
            {
            }
            column(decVocucherd; TotalCost)
            {
            }
            column(decActual; decActual)
            {
            }
            column(adult; adult)
            {
            }
            column(Child; child)
            {
            }
            column(SalesTax; SalesTax)
            {
            }
            column(VATCost; VATCost)
            {
            }
            column(vatlink; VATLink)
            {
            }
            column(CurrentMargin; TotalSales - decActual)
            {
            }
            column(MarginPC; MarginPC)
            {
            }
            column(CurrMarginPC; CurrMarginPC)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //Pradeep@BEG---30/04/2020---Start
                Clear(TravelDate);
                recSTG.Reset();
                recSTG.SetRange(BOOKING_ID, "Sales Invoice Header"."Booking ID Filter");
                recStaging.SetRange(DATA_SOURCE, 'TBOXDA_UAE_AR_INV');
                if recSTG.FindFirst() then
                    TravelDate := recSTG.SRVDTFRM;

                recSIH.Reset();
                Clear(TotSaleInv);
                recSIH.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recSIH.FindSet() then
                    repeat
                        recSIH.CalcFields("Amount Including VAT");
                        TotSaleInv += recSIH."Amount Including VAT";
                    until recSIH.Next() = 0;

                recSCMH.Reset();
                Clear(TotSaleCR);
                recSCMH.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recSCMH.FindSet() then
                    repeat
                        recSCMH.CalcFields("Amount Including VAT");
                        TotSaleCR += Abs(recSCMH."Amount Including VAT");
                    until recSCMH.Next() = 0;

                Clear(TotalSales);
                TotalSales := TotSaleInv - TotSaleCR;

                recSTG.Reset();
                Clear(BookCostCR);
                Clear(BookCostInv);
                Clear(BookingCost);
                recSTG.SetRange(BOOKING_ID, "Sales Invoice Header"."Booking ID Filter");
                recSTG.SetFilter(DATA_SOURCE, '%1|%2', 'TBOXDA_UAE_AP_INV', 'TBOXDA_UAE_AP_CR');
                if recSTG.FindSet() then
                    repeat
                        if recSTG.DATA_SOURCE = 'TBOXDA_UAE_AP_INV' then
                            BookCostInv += Abs(recSTG."Purchase Cost incl all Taxes");
                        if recSTG.DATA_SOURCE = 'TBOXDA_UAE_AP_CR' then
                            BookCostCR += Abs(recSTG."Purchase Cost incl all Taxes");
                    until recSTG.Next() = 0;

                BookingCost := BookCostInv - BookCostCR;

                Clear(AppliedRcpt);
                recCLE.Reset();
                recCLE.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recCLE.FindSet() then
                    repeat
                        recCLErcpt.Reset();
                        recCLErcpt.SetRange("Closed by Entry No.", recCLE."Entry No.");
                        recCLErcpt.SetRange("Document Type", recCLErcpt."Document Type"::Payment);
                        if recCLErcpt.FindSet() then
                            repeat
                                AppliedRcpt += Abs(recCLErcpt."Closed by Amount");
                            until recCLErcpt.Next() = 0;
                    until recCLE.Next() = 0;

                Clear(AppliedPaid);
                recVLE.Reset();
                recVLE.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recVLE.FindSet() then
                    repeat
                        recVLEpaid.Reset();
                        recVLEpaid.SetRange("Closed by Entry No.", recVLE."Entry No.");
                        recVLEpaid.SetRange("Document Type", recVLEpaid."Document Type"::Payment);
                        if recVLEpaid.FindSet() then
                            repeat
                                AppliedPaid += Abs(recVLEpaid."Closed by Amount");
                            until recVLEpaid.Next() = 0;
                    until recVLE.Next() = 0;

                recPIH.Reset();
                Clear(ActualInv);
                recPIH.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recPIH.FindSet() then
                    repeat
                        recPIH.CalcFields("Amount Including VAT");
                        ActualInv += recPIH."Amount Including VAT";
                    until recPIH.Next() = 0;

                recPCMH.Reset();
                Clear(ActualCR);
                recPCMH.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recPCMH.FindSet() then
                    repeat
                        recPCMH.CalcFields("Amount Including VAT");
                        ActualCR += Abs(recPCMH."Amount Including VAT");
                    until recPCMH.Next() = 0;

                Clear(decActual);
                decActual := ActualInv - ActualCR;
                //Pradeep@BEG---01/05/2020---End

                "Sales Invoice Header".CalcFields(Amount);
                //g_decTotSalesAmt := "Sales Invoice Header".Amount;
                adult := 0;
                child := 0;
                Max := 0;
                Max1 := 0;
                Name := '';
                MarginPC := 0;
                Clear(Consultant);
                Clear(gdectotalbookingAmt);
                Clear(BookInv);
                Clear(BookCR);
                //BEGSuba
                recStaging.Reset();
                recStaging.SetRange(BOOKING_ID, "Sales Invoice Header"."Booking ID Filter");
                recStaging.SetFilter(DATA_SOURCE, '=%1|=%2', 'TBOXDA_UAE_AR_INV', 'TBOXDA_UAE_AR_CR');
                //recStaging.SetRange("Branch Code","Sales Invoice Header"."Shortcut Dimension 1 Code");
                //recStaging.SetRange("Department Code","Sales Invoice Header"."Shortcut Dimension 2 Code");
                //recStaging.SetRange("Voucher Number","Sales Invoice Header"."Voucher No Filter");
                recStaging.SetCurrentKey(NO_OF_ADULT);
                if recStaging.FindSet() then
                    repeat                                                               //Pradeep@BEG--01/05/2020---Start
                        if recStaging.DATA_SOURCE = 'TBOXDA_UAE_AR_INV' then
                            BookInv += recStaging."Sales Price incl all Taxes";
                        if recStaging.DATA_SOURCE = 'TBOXDA_UAE_AR_CR' then
                            BookCR += Abs(recStaging."Sales Price incl all Taxes");
                        //gdectotalbookingAmt += recStaging."Sales Price incl all Taxes";   //Pradeep@BEG--01/05/2020---End
                        Name := recStaging.PAXNAM;
                        //  recSapPerson.Reset;
                        //  recSapPerson.SetRange(Code,recStaging.SALESPERSON_CODE);
                        //  IF recSapPerson.FindSet THEN;
                        if Consultant = '' then
                            Consultant := recStaging.SALESPERSON_CODE;
                        if Max < recStaging.NO_OF_ADULT then begin
                            adult := recStaging.NO_OF_ADULT;
                            Max := recStaging.NO_OF_ADULT;
                        end;
                        if Max1 < recStaging.NO_OF_CHILD then begin
                            child := recStaging.NO_OF_CHILD + recStaging.NO_OF_INFANT;
                            Max1 := recStaging.NO_OF_CHILD;
                        end;
                    until recStaging.Next() = 0;
                //BEGSuba
                gdectotalbookingAmt := BookInv - BookCR;                                  //Pradeep@BEG--01/05/2020

                SalCRAMount := 0;
                recSalCR.Reset();
                recSalCR.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recSalCR.FindSet() then
                    repeat
                        recSalCR.CalcFields(recSalCR."Amount Including VAT", recSalCR.Amount);
                        SalCRAMount += Abs(recSalCR."Amount Including VAT");
                    //   SalCRTax += recSalCR."Amount Including VAT" - recSalCR.Amount;

                    until recSalCR.Next() = 0;
                Clear(SalesTax);
                Clear(g_decTotSalesAmt);
                recSalesHR.Reset();
                //recSalesLine.SetRange("Document No.","Sales Invoice Header"."No.");
                recSalesHR.SetRange(recSalesHR."Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if recSalesHR.FindSet() then
                    repeat
                        recSalesHR.CalcFields(recSalesHR."Amount Including VAT", recSalesHR.Amount);
                        SalesTax += (recSalesHR."Amount Including VAT" - recSalesHR.Amount);
                        g_decTotSalesAmt += recSalesHR."Amount Including VAT";
                    until recSalesHR.Next() = 0;

                g_recSalesReceivablesSetup.Get();
                Clear(g_txtBookingRefValue);
                Clear(g_recDimensionSetEntry);
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", "Sales Invoice Header"."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Booking Reference");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_txtBookingRefValue := g_recDimensionSetEntry."Dimension Value Name";
                end;

                /*Clear(SalesTax);
                recSalesLine.Reset;
                //recSalesLine.SetRange("Document No.","Sales Invoice Header"."No.");
                recSalesLine.SetRange(BookingRef_ID,"Sales Invoice Header"."Booking ID Filter");
                IF recSalesLine.FindSet THEN
                  BEGIN
                    REPEAT
                
                      SalesTax += (recSalesLine."Amount Including VAT" - recSalesLine."Line Amount");
                      g_decTotSalesAmt += recSalesLine."Amount Including VAT";
                    UNTIL recSalesLine.NEXT = 0;
                  END;
                */ //Commented 01302020


                //Branch Code
                Clear(g_recDimensionSetEntry);
                Clear(g_cdeBranchCode);
                Clear(g_txtBranchName);
                g_recGLSetup.Get();
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", "Sales Invoice Header"."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recGLSetup."Shortcut Dimension 1 Code");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_cdeBranchCode := g_recDimensionSetEntry."Dimension Value Code";
                    g_txtBranchName := g_recDimensionSetEntry."Dimension Value Name";
                end;

                //Department
                Clear(g_recDimensionSetEntry);
                Clear(g_cdeDepartmentCode);
                Clear(g_cdeDepartmentName);
                g_recGLSetup.Get();
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", "Sales Invoice Header"."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recGLSetup."Shortcut Dimension 2 Code");
                IF g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_cdeDepartmentCode := g_recDimensionSetEntry."Dimension Value Code";
                    g_cdeDepartmentName := g_recDimensionSetEntry."Dimension Value Name";
                end;


                //>>
                Clear(g_decTotOpenPurchAmt);
                Clear(VATLink);
                Clear(g_recDimensionSetEntry);
                Clear(g_decTotPurchAmt);
                Clear(PurCRAMount);
                //g_recDimensionSetEntry.Reset;
                //g_recDimensionSetEntry.SetRange("Dimension Value Code","Sales Invoice Header"."Booking ID Filter");
                //IF g_recDimensionSetEntry.FindSet THEN
                //REPEAT
                Clear(g_recPurchInvLine);
                g_recPurchInvLine.Reset();
                g_recPurchInvLine.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recPurchInvLine.FindFirst() then
                    repeat
                        //  g_decTotPurchAmt +=  g_recPurchInvLine.Amount; //Commented on 01302020
                        //VATLink += (g_recPurchInvLine."Amount Including VAT" - g_recPurchInvLine."Line Amount");  //Commented by Pradeep@BEG--01/05/2020
                        VATLink += (g_recPurchInvLine."Amount Including VAT" - g_recPurchInvLine.Amount);
                    until g_recPurchInvLine.Next() = 0;
                //UNTIL g_recDimensionSetEntry.NEXT = 0;

                recPurStaging.Reset();
                Clear(g_decTotPurchAmt);
                recPurStaging.SetRange(BookingRef_ID, "Sales Invoice Header"."Booking ID Filter");
                recPurStaging.SetRange("Document Type", recPurStaging."Document Type"::Order);
                if recPurStaging.FindSet() then
                    repeat
                        g_decTotPurchAmt += recPurStaging."Line Amount" + recPurStaging."Total Tax Deferred";
                    until recPurStaging.Next() = 0;
                recPurStaging.Reset();
                Clear(PurCRAMount);
                recPurStaging.SetRange(BookingRef_ID, "Sales Invoice Header"."Booking ID Filter");
                recPurStaging.SetRange("Document Type", recPurStaging."Document Type"::"Credit Memo");
                if recPurStaging.FindSet() then
                    repeat
                        PurCRAMount += Abs(recPurStaging."Line Amount" + recPurStaging."Total Tax Deferred");
                    until recPurStaging.Next() = 0;

                Clear(TotalCost);
                TotalCost := g_decTotPurchAmt - PurCRAMount;    //Pradeep@BEG--01/05/2020




                Clear(gdectotbookpurchAmt);
                recStaging.Reset();
                recStaging.SetFilter(DATA_SOURCE, '=%1|=%2', 'TBOXDA_UAE_AP_INV', 'TBOXDA_UAE_AP_CR');
                //recStaging.SetRange("Branch Code","Sales Invoice Header"."Shortcut Dimension 1 Code");
                //recStaging.SetRange("Department Code","Sales Invoice Header"."Shortcut Dimension 2 Code");
                recStaging.SetRange(BOOKING_ID, "Sales Invoice Header"."Booking ID Filter");
                //recStaging.SetRange("Voucher Number","Sales Invoice Header"."Voucher No Filter");
                if recStaging.FindSet() then
                    repeat
                        gdectotbookpurchAmt += recStaging."Purchase Cost incl all Taxes";
                        if Consultant = '' then
                            Consultant := recStaging.SALESPERSON_CODE;
                    until recStaging.Next() = 0;

                //Clear(g_decTotPurchAmt);
                Clear(g_recDimensionSetEntry);
                Clear(g_decTotOpenPurchAmt);
                //g_recDimensionSetEntry.Reset;
                //g_recDimensionSetEntry.SetRange("Dimension Value Code",g_txtBookingRefValue);
                //IF g_recDimensionSetEntry.FindSet THEN
                //REPEAT
                Clear(g_recPurchaseLine);
                g_recPurchaseLine.Reset();
                g_recPurchaseLine.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recPurchaseLine.FindFirst() then
                    repeat
                        g_decTotOpenPurchAmt += g_recPurchaseLine.Amount;
                    until g_recPurchaseLine.Next() = 0;
                // UNTIL g_recDimensionSetEntry.NEXT = 0;

                Clear(decVocucherd);
                //Clear(decActual);
                Clear(VATCost);
                recPurchLinestaging.Reset();
                recPurchLinestaging.SetRange(BookingRef_ID, "Sales Invoice Header"."Booking ID Filter");
                if recPurchLinestaging.FindSet() then
                    repeat
                        decVocucherd += ((recPurchLinestaging."Line Amount" + recPurchLinestaging."Total Tax Deferred") - (recPurchLinestaging."Invoiced Amount" - recPurchLinestaging."Invoice Tax Deferred"));
                        //decActual += recPurchLinestaging."Invoiced Amount" + recPurchLinestaging."Invoice Tax Deferred";  //Commented by Pradeep@BEG--01/05/2020
                        VATCost += recPurchLinestaging."Total Tax Deferred";
                    until recPurchLinestaging.Next() = 0;


                /*
                Clear(g_recPurchInvLine);
                Clear(g_txtPaymentTermsDesc);
                Clear(g_decTotDirectUnitCost);
                g_recPurchInvLine.Reset;
                g_recPurchInvLine.SetRange(g_recPurchInvLine."Document No.",g_cdePurchDocNo);
                IF g_recPurchInvLine.FindSet THEN
                  REPEAT
                    g_decTotDirectUnitCost += g_recPurchInvLine.Amount;
                  UNTIL g_recPurchInvLine.NEXT = 0;
                */




                if g_recPurchInvHeader.Get(g_cdePurchDocNo) then
                    g_txtVendorName := g_recPurchInvHeader."Buy-from Vendor Name";
                if g_recPaymentTerms.Get(g_recPurchInvHeader."Payment Terms Code") then
                    g_txtPaymentTermsDesc := g_recPaymentTerms.Description;


                //Purch Pmt. rcvd
                Clear(g_recVendorLedgerEntry1);
                Clear(g_decPurchPmtRcvd);
                /*g_recPurchInvLine.Reset;
                g_recPurchInvLine.SetRange("Booking ID Filter","Sales Invoice Header"."Booking ID Filter");
                IF g_recPurchInvLine.FindSet THEN
                BEGIN
                  REPEAT
                    g_recVendorLedgerEntry1.Reset;
                    g_recVendorLedgerEntry1.SetRange("Document No.",g_recPurchInvLine."Document No.");
                    IF g_recVendorLedgerEntry1.FindSet THEN BEGIN
                      g_decPurchPmtRcvd += ABS(g_recVendorLedgerEntry1."Closed by Amount (LCY)");
                    END;
                  UNTIL g_recPurchInvLine.NEXT = 0;
                END; */  //Commented on 01302020

                g_recVendorLedgerEntry1.Reset();
                g_recVendorLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recVendorLedgerEntry1.FindSet() then
                    repeat
                    //  g_decPurchPmtRcvd += ABS(g_recVendorLedgerEntry1."Closed by Amount (LCY)");
                    until g_recVendorLedgerEntry1.Next() = 0;
                Clear(g_decPurchPmtRcvd);
                g_recVendorLedgerEntry1.Reset();
                g_recVendorLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recVendorLedgerEntry1.FindSet() then
                    repeat
                        //   AppAmt := 0;
                        RecDVLE.Reset();
                        RecDVLE.SetRange("Entry Type", RecDVLE."Entry Type"::Application);
                        RecDVLE.SetFilter("Document Type", '<>%1', RecDVLE."Document Type"::"Credit Memo");
                        // RecDCLE.SetRange("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
                        RecDVLE.SetRange("Vendor Ledger Entry No.", g_recVendorLedgerEntry1."Entry No.");
                        if RecDVLE.FindSet() then
                            repeat
                                g_decPurchPmtRcvd += Abs(RecDVLE.Amount);
                            until RecDVLE.Next() = 0;
                    until g_recVendorLedgerEntry1.Next() = 0;

                /*
                Clear(g_decPurchPmtRcvd);
                Clear(g_recDetailedVendorLedgEntry);
                Clear(g_recVendorLedgerEntry2);
                g_recDetailedVendorLedgEntry.Reset;
                g_recDetailedVendorLedgEntry.SetRange("Vendor Ledger Entry No.",g_recVendorLedgerEntry1."Entry No.");
                g_recDetailedVendorLedgEntry.SetRange("Entry Type",g_recDetailedVendorLedgEntry."Entry Type"::Application);
                //g_recDetailedVendorLedgEntry.SETFILTER("Amount (LCY)",'>0');
                //g_recDetailedVendorLedgEntry.SetRange(Unapplied,FALSE);
                IF g_recDetailedVendorLedgEntry.FindFirst THEN REPEAT
                 //  g_recVendorLedgerEntry2.Reset;
                  // g_recVendorLedgerEntry2.SetRange("Document No.",g_recDetailedVendorLedgEntry."Document No.");
                  // IF g_recVendorLedgerEntry2.FindFirst THEN
                       g_decPurchPmtRcvd += ABS(g_decPurchPmtRcvd+g_recDetailedVendorLedgEntry."Amount (LCY)");
                UNTIL g_recDetailedVendorLedgEntry.NEXT=0;
                //<<
                */


                //>> Cust. Pmt. rcvd
                Clear(g_recCustLedgerEntry1);

                g_recCustLedgerEntry1.Reset();
                //g_recCustLedgerEntry1.SetRange("Document No.","Sales Invoice Header"."No.");
                g_recCustLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recCustLedgerEntry1.FindSet() then
                    repeat
                    // g_decSalesPmtRcvd += ABS(g_recCustLedgerEntry1."Closed by Amount (LCY)"); //ABS(g_decSalesPmtRcvd+g_recDetailedCustLedgEntry."Amount (LCY)");
                    until g_recCustLedgerEntry1.Next() = 0;

                g_recCustLedgerEntry1.Reset();
                g_recCustLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header"."Booking ID Filter");
                if g_recCustLedgerEntry1.FindSet() then
                    repeat
                        //  AppAmt := 0;
                        RecDCLE.Reset();
                        RecDCLE.SetRange("Entry Type", RecDCLE."Entry Type"::Application);
                        RecDCLE.SetFilter("Document Type", '<>%1', RecDCLE."Document Type"::"Credit Memo");
                        // RecDCLE.SetRange("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
                        RecDCLE.SetRange("Cust. Ledger Entry No.", g_recCustLedgerEntry1."Entry No.");
                        if RecDCLE.FindSet() then
                            repeat
                                g_decSalesPmtRcvd += Abs(RecDCLE.Amount);
                            until RecDCLE.Next() = 0;
                    until g_recCustLedgerEntry1.Next() = 0;


                /*   //Commented by Pradeep@BEG---01/05/2020---Start
                IF (g_decTotSalesAmt - SalCRAMount) > 0 THEN
                 MarginPC := ((g_decTotSalesAmt - SalCRAMount) - (g_decTotPurchAmt - PurCRAMount)) /(g_decTotSalesAmt - SalCRAMount);
                IF (g_decTotSalesAmt - SalCRAMount) > 0 THEN
                 CurrMarginPC := ((g_decTotSalesAmt - SalCRAMount) - (decVocucherd + decActual) /(g_decTotSalesAmt - SalCRAMount));
                */  //Commented by Pradeep@BEG---01/05/2020---End
                Clear(CurrMarginPC);
                Clear(MarginPC);
                if TotalSales <> 0 then begin
                    MarginPC := ((TotalSales - TotalCost) / TotalSales) * 100;
                    CurrMarginPC := ((TotalSales - decActual) / TotalSales) * 100;
                end;


                /*
                Clear(g_decSalesPmtRcvd);
                Clear(g_recDetailedCustLedgEntry);
                Clear(g_recCustLedgerEntry2);
                g_recDetailedCustLedgEntry.Reset;
                g_recDetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.",g_recCustLedgerEntry1."Entry No.");
                g_recDetailedCustLedgEntry.SetRange("Entry Type",g_recDetailedCustLedgEntry."Entry Type"::Application);
                //g_recDetailedCustLedgEntry.SETFILTER("Amount (LCY)",'>0');
                //g_recDetailedCustLedgEntry.SetRange(Unapplied,FALSE);
                IF g_recDetailedCustLedgEntry.FindFirst THEN BEGIN REPEAT
                  // g_recCustLedgerEntry2.Reset;
                  // g_recCustLedgerEntry2.SetRange("Document No.",g_recDetailedCustLedgEntry."Document No.");
                   //IF g_recCustLedgerEntry2.FindFirst THEN
                       g_decSalesPmtRcvd += ABS(g_decSalesPmtRcvd+g_recDetailedCustLedgEntry."Amount (LCY)");
                UNTIL g_recDetailedCustLedgEntry.NEXT=0;
                END;
                */
                //<<

            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        ReportTitleLbl = 'Tour Financial Summary Parameters';
        TravelDateLbl = 'Travel Date';
        NameLbl = 'Name';
        BranchCodeLbl = 'Branch Code';
        DepartmentLbl = 'Department';
        RefLbl = 'Ref';
        AgentCodeLbl = 'Agent Code';
        ConsultantLbl = 'Consultant';
        StatusLbl = 'Status';
        DescriptionLbl = 'Description';
        BranchNameLbl = 'Branch Name';
        DeptNameLbl = 'Dept Name';
        AgentNameLbl = 'Agent Name';
        BookingValueLbl = 'Booking Value';
        TotalSalesLbl = 'Total Sales';
        BookingCostsLbl = 'Booking Costs';
        BookingMarginLbl = 'Booking Margin';
        BookingMarginPCLbl = 'Booking Margin PC';
        VoucheredLbl = 'Vouchered';
        ActualLbl = 'Actual';
        TotalCurrentCostLbl = 'Total Current Cost';
        CurentMarginLbl = 'Current Margin';
        CurrentMarginPCLbl = 'Current Margin PC';
        AdultPaxLbl = 'Adult Pax';
        CH_INLbl = 'CH + IN';
        TotalPaxLbl = 'Total Lbl';
        ProfitPPLbl = 'Profit PP';
        ReceivedLbl = 'Received';
        PaidLbl = 'Paid';
        BalanceCashLbl = 'Balance Cash';
        PeriodLbl = 'Period';
        Base_Div_RateLbl = 'base_div_rate';
        base_mut_rateLbl = 'base_mut_rate';
        agent_taxLbl = 'Agent_tax';
        Cost_taxLbl = 'Cost_tax';
        Vouchered_taxLbl = 'Vouchered_tax';
    }

    var
        g_recSalesReceivablesSetup: Record "Sales & Receivables Setup";
        g_recDimensionSetEntry: Record "Dimension Set Entry";
        g_recPurchInvLine: Record "Purch. Inv. Line";
        g_recVendor: Record Vendor;
        g_recPurchInvHeader: Record "Purch. Inv. Header";
        g_recPaymentTerms: Record "Payment Terms";
        g_recVendorLedgerEntry1: Record "Vendor Ledger Entry";
        g_recVendorLedgerEntry2: Record "Vendor Ledger Entry";
        g_recDetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
        RecDCLE: Record "Detailed Cust. Ledg. Entry";
        RecDVLE: Record "Detailed Vendor Ledg. Entry";
        g_recCustLedgerEntry1: Record "Cust. Ledger Entry";
        g_recCustLedgerEntry2: Record "Cust. Ledger Entry";
        g_recDetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        g_recGLSetup: Record "General Ledger Setup";
        g_recPurchaseHeader: Record "Purchase Header";
        g_recPurchaseLine: Record "Purchase Line";
        recStaging: Record "Staging Table";
        recdim: Record "Dimension Value";
        recPurchLinestaging: Record "Purchase Line - Staging";
        recSalesLine: Record "Sales Invoice Line";
        CLE1: Record "Cust. Ledger Entry";
        CLE2: Record "Cust. Ledger Entry";
        CLE3: Record "Cust. Ledger Entry";
        recSapPerson: Record "Salesperson/Purchaser";
        recSalCR: Record "Sales Cr.Memo Header";
        recPurStaging: Record "Purchase Line - Staging";
        recSalesHR: Record "Sales Invoice Header";
        recSTG: Record "Staging Table";
        recDef: Record "Purchase Line - Staging";
        recSIH: Record "Sales Invoice Header";
        recSCMH: Record "Sales Cr.Memo Header";
        recPIH: Record "Purch. Inv. Header";
        recPCMH: Record "Purch. Cr. Memo Hdr.";
        recCLE: Record "Cust. Ledger Entry";
        recCLErcpt: Record "Cust. Ledger Entry";
        recVLE: Record "Vendor Ledger Entry";
        recVLEpaid: Record "Vendor Ledger Entry";
        AppAmt: Decimal;
        g_txtBookingRefValue: Text;
        g_cdeBranchCode: Code[40];
        g_cdeDepartmentCode: Code[40];
        g_txtBranchName: Text[100];
        g_cdeDepartmentName: Text[100];
        Text001Lbl: Label 'IN';
        Text002Lbl: Label 'Invoiced';
        PAGENOCaptionLbl: Label 'Page';
        "===========": Integer;
        g_decPurchDirectUnitCost: Decimal;
        g_cdePurchDocNo: Code[40];
        g_decTotDirectUnitCost: Decimal;
        g_decPurchVatAmount: Decimal;
        g_txtVendorName: Text[100];
        g_txtPaymentTermsDesc: Text;
        g_decPurchPmtRcvd: Decimal;
        "=========": Integer;
        g_decSalesPmtRcvd: Decimal;
        g_decTotSalesAmt: Decimal;
        g_decTotPurchAmt: Decimal;
        g_decTotOpenPurchAmt: Decimal;
        g_decTotClosePurchAmt: Decimal;
        gdectotalbookingAmt: Decimal;
        gdectotbookpurchAmt: Decimal;
        decVocucherd: Decimal;
        decActual: Decimal;
        adult: Integer;
        child: Integer;
        SalesTax: Decimal;
        VATCost: Decimal;
        VATLink: Decimal;
        "Max": Integer;
        Max1: Integer;
        Name: Text[100];
        Consultant: Text[100];
        SalCRAMount: Decimal;
        PurCRAMount: Decimal;
        SalCRTax: Decimal;
        PurCRTax: Decimal;
        MarginPC: Decimal;
        CurrMarginPC: Decimal;
        "------Pradeep@BEG--01052020--------": Integer;
        TravelDate: Date;
        BookInv: Decimal;
        BookCR: Decimal;
        TotalSales: Decimal;
        TotSaleInv: Decimal;
        TotSaleCR: Decimal;
        BookCostInv: Decimal;
        BookCostCR: Decimal;
        BookingCost: Decimal;
        TotalCost: Decimal;
        AppliedRcpt: Decimal;
        ActualInv: Decimal;
        ActualCR: Decimal;
        AppliedPaid: Decimal;
}