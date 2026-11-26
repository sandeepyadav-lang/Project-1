report 50113 "Tour Financial Summary Staging"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/TourFinancialSummaryStaging.rdl';
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Tour Financial Summary - Staging';

    dataset
    {
        dataitem("Sales Invoice Header"; "Staging Table")
        {
            RequestFilterFields = SRVDTFRM, BOOKING_ID;
            column(COMPANYNAME; CompanyName)
            {
            }
            // column(CurrReport_PAGENO; CurrReport.PageNo())
            // {
            // }
            column(PAGENOCaption; PAGENOCaptionLbl)
            {
            }
            column(BilltoCustomerNo_SalesInvoiceHeader; CustNo)
            {
            }
            column(BilltoName_SalesInvoiceHeader; CustName)
            {
            }
            column(PostingDate_SalesInvoiceHeader; TravelDate)
            {
            }
            column(g_txtBookingRefValue; "Sales Invoice Header".BOOKING_ID)
            {
            }
            column(g_cdeBranchCode; BranchCode)
            {
            }
            column(g_txtBranchName; BranchName)
            {
            }
            column(g_cdeDepartmentCode; DeptCode)
            {
            }
            column(g_cdeDepartmentName; DeptName)
            {
            }
            column(g_decPurchPmtRcvd; Abs(AppliedPaid))
            {
            }
            column(g_decTotDirectUnitCost; g_decTotDirectUnitCost)
            {
            }
            column(g_decSalesPmtRcvd; Abs(AppliedRcpt))
            {
            }
            column(Text001; Text001Txt)
            {
            }
            column(Text002; Text002Txt)
            {
            }
            column(DescValue; DescValue)
            {
            }
            column(StatusValue; StatusValue)
            {
            }
            column(Period; Date2DMY(TravelDate, 2))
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
            column(vatlink; (VATLink))
            {
            }
            column(CurrentMargin; TotalSales - decActual)
            {
            }
            column(MarginPC; (MarginPC))
            {
            }
            column(CurrMarginPC; (CurrMarginPC))
            {
            }

            trigger OnAfterGetRecord()
            begin
                CustNo := '';
                CustName := '';
                BranchCode := '';
                DeptCode := '';
                BranchName := '';
                DeptName := '';
                Name := '';
                DescValue := '';
                StatusValue := '';

                if BookingID = "Sales Invoice Header".BOOKING_ID then
                    CurrReport.Skip();
                if BookingID <> "Sales Invoice Header".BOOKING_ID then begin
                    BranchCode := "Sales Invoice Header"."Branch Code";
                    DeptCode := "Sales Invoice Header"."Department Code";
                    Name := "Sales Invoice Header".PAXNAM;

                    g_recGLSetup.Get();
                    recDV.Reset();
                    recDV.SetRange("Dimension Code", g_recGLSetup."Shortcut Dimension 1 Code");
                    recDV.SetRange(Code, BranchCode);
                    if recDV.FindFirst() then
                        BranchName := recDV.Name;

                    recDV.Reset();
                    recDV.SetRange("Dimension Code", g_recGLSetup."Shortcut Dimension 2 Code");
                    recDV.SetRange(Code, DeptCode);
                    if recDV.FindFirst() then
                        DeptName := recDV.Name;

                    recSTG.Reset();
                    recSTG.SetRange(BOOKING_ID, "Sales Invoice Header".BOOKING_ID);
                    recSTG.SetFilter(CUSTOMER_NO, '<>%1', '');
                    if recSTG.FindFirst() then begin
                        recCust.Reset();
                        if recCust.Get(recSTG.CUSTOMER_NO) then begin
                            CustNo := recCust."No.";
                            CustName := recCust.Name;
                        end;
                    end;
                    //Pradeep@BEG---30/04/2020---Start
                    Clear(TravelDate);
                    recSTG.Reset();
                    recSTG.SetRange(BOOKING_ID, "Sales Invoice Header".BOOKING_ID);
                    recStaging.SetRange(DATA_SOURCE, 'TBOXDA_UAE_AR_INV');
                    if recSTG.FindFirst() then
                        TravelDate := recSTG.SRVDTFRM;

                    recSIH.Reset();
                    Clear(TotSaleInv);
                    recSIH.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if recSIH.FindSet() then
                        repeat
                            recSIH.CalcFields("Amount Including VAT");
                            TotSaleInv += recSIH."Amount Including VAT";
                        until recSIH.Next() = 0;

                    recSCMH.Reset();
                    Clear(TotSaleCR);
                    recSCMH.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    IF recSCMH.FindSet() then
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
                    recSTG.SetRange(BOOKING_ID, "Sales Invoice Header".BOOKING_ID);
                    recSTG.SetFilter(DATA_SOURCE, '%1|%2', 'TBOXDA_UAE_AP_INV', 'TBOXDA_UAE_AP_CR');
                    if recSTG.FindSet() then
                        repeat
                            IF recSTG.DATA_SOURCE = 'TBOXDA_UAE_AP_INV' THEN
                                BookCostInv += Abs(recSTG."Purchase Cost incl all Taxes");
                            IF recSTG.DATA_SOURCE = 'TBOXDA_UAE_AP_CR' THEN
                                BookCostCR += Abs(recSTG."Purchase Cost incl all Taxes");
                        until recSTG.Next() = 0;

                    BookingCost := BookCostInv - BookCostCR;
                    /*
                    Clear(AppliedRcpt);
                    recCLE.Reset;
                    recCLE.SETRANGE("Booking ID Filter","Sales Invoice Header".BOOKING_ID);
                    IF recCLE.FindSet THEN
                      repeat
                      recCLErcpt.Reset;
                      recCLErcpt.SETRANGE("Closed by Entry No.",recCLE."Entry No.");
                      recCLErcpt.SETRANGE("Document Type",recCLErcpt."Document Type"::Payment);
                      IF recCLErcpt.FindSet THEN
                      repeat
                       AppliedRcpt += Abs(recCLErcpt."Closed by Amount");
                       until recCLErcpt.Next=0;
                       until recCLE.Next = 0;
                    */
                    Clear(AppliedRcpt);      //26.11.2020
                    recCLE.Reset();
                    recCLE.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    //recCLE.SetFilter("Document Type",'<>%1',recCLE."Document Type"::"Credit Memo");
                    IF recCLE.FindSet() then
                        repeat
                            recCLEinsert.Reset();
                            recCLEinsert.SetRange("Cust. Ledger Entry No.", recCLE."Entry No.");
                            recCLEinsert.SetRange("Entry Type", recCLEinsert."Entry Type"::Application);
                            IF recCLEinsert.FindSet() then
                                repeat
                                    AppliedRcpt += recCLEinsert.Amount;
                                until recCLEinsert.Next() = 0;
                        until recCLE.Next() = 0;
                    /*
                    Clear(AppliedPaid);
                    recVLE.Reset;
                    recVLE.SETRANGE("Booking ID Filter","Sales Invoice Header".BOOKING_ID);
                    IF recVLE.FindSet THEN
                      repeat
                        recVLEpaid.Reset;
                        recVLEpaid.SETRANGE("Closed by Entry No.",recVLE."Entry No.");
                        //recVLEpaid.SETRANGE("Document Type",recVLEpaid."Document Type"::Payment);   //26.11.2020
                        IF recVLEpaid.FindSet THEN
                          repeat
                            AppliedPaid+=Abs(recVLEpaid."Closed by Amount");
                            until recVLEpaid.Next=0;
                        until recVLE.Next=0;
                    */

                    Clear(AppliedPaid);
                    Clear(DupLine);
                    recPIL.Reset();
                    recPIL.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    IF recPIL.FindSet() then
                        repeat
                            IF DupLine <> recPIL."Document No." then begin

                                recVLE.Reset();
                                recVLE.SetRange("Document No.", recPIL."Document No.");
                                IF recVLE.FindSet() then
                                    repeat
                                        recVLEpaidD.Reset();
                                        recVLEpaidD.SetRange("Vendor Ledger Entry No.", recVLE."Entry No.");
                                        recVLEpaidD.SetRange("Entry Type", recVLEpaidD."Entry Type"::Application);
                                        IF recVLEpaidD.FindSet() then
                                            repeat
                                                AppliedPaid += recVLEpaidD.Amount;
                                            until recVLEpaidD.Next() = 0;
                                    until recVLE.Next() = 0;

                                Clear(DupLine);
                                DupLine := recPIL."Document No.";
                            end;
                        until recPIL.Next() = 0;

                    recPIH.Reset();
                    Clear(ActualInv);
                    recPIH.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    IF recPIH.FindSet() then
                        repeat
                            //recPIH.CalcFields("Amount Including VAT");
                            ActualInv += recPIH."Amount Including VAT";
                        until recPIH.Next() = 0;

                    recPCMH.Reset();
                    Clear(ActualCR);
                    recPCMH.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if recPCMH.FindSet() then
                        repeat
                            //recPCMH.CalcFields("Amount Including VAT");
                            ActualCR += Abs(recPCMH."Amount Including VAT");
                        until recPCMH.Next() = 0;

                    Clear(decActual);
                    decActual := ActualInv - ActualCR;
                    //Pradeep@BEG---01/05/2020---End

                    //"Sales Invoice Header".CalcFields(Amount);
                    //g_decTotSalesAmt := "Sales Invoice Header".Amount;
                    adult := 0;
                    child := 0;
                    Max := 0;
                    Max1 := 0;
                    //Name := '';
                    MarginPC := 0;
                    Clear(Consultant);
                    Clear(gdectotalbookingAmt);
                    Clear(BookInv);
                    Clear(BookCR);
                    //BEGSuba
                    recStaging.Reset();
                    recStaging.SetRange(BOOKING_ID, "Sales Invoice Header".BOOKING_ID);
                    recStaging.SetFilter(DATA_SOURCE, '=%1|=%2', 'TBOXDA_UAE_AR_INV', 'TBOXDA_UAE_AR_CR');
                    //recStaging.SETRANGE("Branch Code","Sales Invoice Header"."Shortcut Dimension 1 Code");
                    //recStaging.SETRANGE("Department Code","Sales Invoice Header"."Shortcut Dimension 2 Code");
                    //recStaging.SETRANGE("Voucher Number","Sales Invoice Header"."Voucher No Filter");
                    recStaging.SetCurrentKey(NO_OF_ADULT);
                    if recStaging.FindSet() then
                        repeat                                                               //Pradeep@BEG--01/05/2020---Start
                            if recStaging.DATA_SOURCE = 'TBOXDA_UAE_AR_INV' then
                                BookInv += recStaging."Sales Price incl all Taxes";
                            if recStaging.DATA_SOURCE = 'TBOXDA_UAE_AR_CR' then
                                BookCR += Abs(recStaging."Sales Price incl all Taxes");
                            //gdectotalbookingAmt += recStaging."Sales Price incl all Taxes";   //Pradeep@BEG--01/05/2020---End
                            //Name := recStaging.PAXNAM;
                            //  recSapPerson.Reset;
                            //  recSapPerson.SETRANGE(Code,recStaging.SALESPERSON_CODE);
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
                    recSalCR.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if recSalCR.FindSet() then
                        repeat
                            recSalCR.CalcFields(recSalCR."Amount Including VAT", recSalCR.Amount);
                            SalCRAMount += Abs(recSalCR."Amount Including VAT");
                        //   SalCRTax += recSalCR."Amount Including VAT" - recSalCR.Amount;

                        until recSalCR.Next() = 0;
                    Clear(SalesTax);
                    Clear(g_decTotSalesAmt);
                    recSalesHR.Reset();
                    //recSalesLine.SETRANGE("Document No.","Sales Invoice Header"."No.");
                    recSalesHR.SetRange(recSalesHR."Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if recSalesHR.FindSet() then
                        repeat
                            recSalesHR.CalcFields(recSalesHR."Amount Including VAT", recSalesHR.Amount);
                            SalesTax += (recSalesHR."Amount Including VAT" - recSalesHR.Amount);
                            g_decTotSalesAmt += recSalesHR."Amount Including VAT";
                        until recSalesHR.Next() = 0;





                    g_recSalesReceivablesSetup.Get();
                    Clear(g_txtBookingRefValue);
                    Clear(g_recDimensionSetEntry);
                    recSIH.Reset();
                    recSIH.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if recSIH.FindFirst() then begin
                        g_recDimensionSetEntry.Reset();
                        g_recDimensionSetEntry.SetRange("Dimension Set ID", recSIH."Dimension Set ID");
                        g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Booking Reference");
                        if g_recDimensionSetEntry.FindFirst() then begin
                            g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                            g_txtBookingRefValue := g_recDimensionSetEntry."Dimension Value Name";
                        end;
                    end;

                    /*Clear(SalesTax);
                    recSalesLine.Reset;
                    //recSalesLine.SETRANGE("Document No.","Sales Invoice Header"."No.");
                    recSalesLine.SETRANGE(BookingRef_ID,"Sales Invoice Header"."Booking ID Filter");
                    IF recSalesLine.FindSet THEN
                      begin
                        repeat

                          SalesTax += (recSalesLine."Amount Including VAT" - recSalesLine."Line Amount");
                          g_decTotSalesAmt += recSalesLine."Amount Including VAT";
                        until recSalesLine.Next = 0;
                      END;
                    */ //Commented 01302020

                    /*
                    //Branch Code
                    recSIH.Reset;
                    recSIH.SETRANGE("Booking ID Filter","Sales Invoice Header".BOOKING_ID);
                    IF recSIH.FindFirst THEN
                    begin
                    Clear(g_recDimensionSetEntry);
                    Clear(g_cdeBranchCode);
                    Clear(g_txtBranchName);
                    g_recGLSetup.Get;
                    g_recDimensionSetEntry.Reset;
                    g_recDimensionSetEntry.SETRANGE("Dimension Set ID",recSIH."Dimension Set ID");
                    g_recDimensionSetEntry.SETRANGE("Dimension Code",g_recGLSetup."Shortcut Dimension 1 Code");
                    IF g_recDimensionSetEntry.FindFirst THEN begin
                      g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                      g_cdeBranchCode := g_recDimensionSetEntry."Dimension Value Code";
                      g_txtBranchName := g_recDimensionSetEntry."Dimension Value Name";
                    END;

                    //Department
                    Clear(g_recDimensionSetEntry);
                    Clear(g_cdeDepartmentCode);
                    Clear(g_cdeDepartmentName);
                    g_recGLSetup.Get;
                    g_recDimensionSetEntry.Reset;
                    g_recDimensionSetEntry.SETRANGE("Dimension Set ID",recSIH."Dimension Set ID");
                    g_recDimensionSetEntry.SETRANGE("Dimension Code",g_recGLSetup."Shortcut Dimension 2 Code");
                    IF g_recDimensionSetEntry.FindFirst THEN begin
                      g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                      g_cdeDepartmentCode := g_recDimensionSetEntry."Dimension Value Code";
                      g_cdeDepartmentName := g_recDimensionSetEntry."Dimension Value Name";
                    END;
                    END;
                    */
                    //>>
                    Clear(g_decTotOpenPurchAmt);
                    Clear(VATLink);
                    Clear(g_recDimensionSetEntry);
                    Clear(g_decTotPurchAmt);
                    Clear(PurCRAMount);
                    //g_recDimensionSetEntry.Reset;
                    //g_recDimensionSetEntry.SETRANGE("Dimension Value Code","Sales Invoice Header"."Booking ID Filter");
                    //IF g_recDimensionSetEntry.FindSet THEN
                    //repeat
                    Clear(g_recPurchInvLine);
                    g_recPurchInvLine.Reset();
                    g_recPurchInvLine.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recPurchInvLine.FindFirst() then
                        repeat
                            //  g_decTotPurchAmt +=  g_recPurchInvLine.Amount; //Commented on 01302020
                            //VATLink += (g_recPurchInvLine."Amount Including VAT" - g_recPurchInvLine."Line Amount");  //Commented by Pradeep@BEG--01/05/2020
                            VATLink += (g_recPurchInvLine."Amount Including VAT" - g_recPurchInvLine.Amount);
                        until g_recPurchInvLine.Next() = 0;
                    //until g_recDimensionSetEntry.Next = 0;

                    recPurStaging.Reset();
                    Clear(g_decTotPurchAmt);
                    recPurStaging.SetRange(BookingRef_ID, "Sales Invoice Header".BOOKING_ID);
                    recPurStaging.SetRange("Document Type", recPurStaging."Document Type"::Order);
                    if recPurStaging.FindSet() then
                        repeat
                            g_decTotPurchAmt += recPurStaging."Line Amount" + recPurStaging."Total Tax Deferred";
                        until recPurStaging.Next() = 0;
                    recPurStaging.Reset();
                    Clear(PurCRAMount);
                    recPurStaging.SetRange(BookingRef_ID, "Sales Invoice Header".BOOKING_ID);
                    recPurStaging.SetRange("Document Type", recPurStaging."Document Type"::"Credit Memo");
                    IF recPurStaging.FindSet() then
                        repeat
                            PurCRAMount += Abs(recPurStaging."Line Amount" + recPurStaging."Total Tax Deferred");
                        until recPurStaging.Next() = 0;

                    Clear(TotalCost);
                    TotalCost := g_decTotPurchAmt - PurCRAMount;    //Pradeep@BEG--01/05/2020




                    Clear(gdectotbookpurchAmt);
                    recStaging.Reset();
                    recStaging.SetFilter(DATA_SOURCE, '=%1|=%2', 'TBOXDA_UAE_AP_INV', 'TBOXDA_UAE_AP_CR');
                    //recStaging.SETRANGE("Branch Code","Sales Invoice Header"."Shortcut Dimension 1 Code");
                    //recStaging.SETRANGE("Department Code","Sales Invoice Header"."Shortcut Dimension 2 Code");
                    recStaging.SetRange(BOOKING_ID, "Sales Invoice Header".BOOKING_ID);
                    //recStaging.SETRANGE("Voucher Number","Sales Invoice Header"."Voucher No Filter");
                    if recStaging.FindSet() then
                        repeat
                            gdectotbookpurchAmt += recStaging."Purchase Cost incl all Taxes";
                            IF Consultant = '' then
                                Consultant := recStaging.SALESPERSON_CODE;
                        until recStaging.Next() = 0;

                    //Clear(g_decTotPurchAmt);
                    Clear(g_recDimensionSetEntry);
                    Clear(g_decTotOpenPurchAmt);
                    //g_recDimensionSetEntry.Reset;
                    //g_recDimensionSetEntry.SETRANGE("Dimension Value Code",g_txtBookingRefValue);
                    //IF g_recDimensionSetEntry.FindSet THEN
                    //repeat
                    Clear(g_recPurchaseLine);
                    g_recPurchaseLine.Reset();
                    g_recPurchaseLine.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recPurchaseLine.FindFirst() then
                        repeat
                            g_decTotOpenPurchAmt += g_recPurchaseLine.Amount;
                        until g_recPurchaseLine.Next() = 0;
                    // until g_recDimensionSetEntry.Next = 0;

                    Clear(decVocucherd);
                    //Clear(decActual);
                    Clear(VATCost);
                    recPurchLinestaging.Reset();
                    recPurchLinestaging.SetRange(BookingRef_ID, "Sales Invoice Header".BOOKING_ID);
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
                    g_recPurchInvLine.SETRANGE(g_recPurchInvLine."Document No.",g_cdePurchDocNo);
                    IF g_recPurchInvLine.FindSet THEN
                      repeat
                        g_decTotDirectUnitCost += g_recPurchInvLine.Amount;
                      until g_recPurchInvLine.Next = 0;
                    */

                    if g_recPurchInvHeader.Get(g_cdePurchDocNo) then
                        g_txtVendorName := g_recPurchInvHeader."Buy-from Vendor Name";
                    if g_recPaymentTerms.Get(g_recPurchInvHeader."Payment Terms Code") then
                        g_txtPaymentTermsDesc := g_recPaymentTerms.Description;


                    //Purch Pmt. rcvd
                    Clear(g_recVendorLedgerEntry1);
                    Clear(g_decPurchPmtRcvd);
                    /*g_recPurchInvLine.Reset;
                    g_recPurchInvLine.SETRANGE("Booking ID Filter","Sales Invoice Header"."Booking ID Filter");
                    IF g_recPurchInvLine.FindSet THEN
                    begin
                      repeat
                        g_recVendorLedgerEntry1.Reset;
                        g_recVendorLedgerEntry1.SETRANGE("Document No.",g_recPurchInvLine."Document No.");
                        IF g_recVendorLedgerEntry1.FindSet THEN begin
                          g_decPurchPmtRcvd += Abs(g_recVendorLedgerEntry1."Closed by Amount (LCY)");
                        END;
                      until g_recPurchInvLine.Next = 0;
                    END; */  //Commented on 01302020

                    g_recVendorLedgerEntry1.Reset();
                    g_recVendorLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recVendorLedgerEntry1.FindSet() then
                        repeat
                        //  g_decPurchPmtRcvd += Abs(g_recVendorLedgerEntry1."Closed by Amount (LCY)");
                        until g_recVendorLedgerEntry1.Next() = 0;
                    Clear(g_decPurchPmtRcvd);
                    g_recVendorLedgerEntry1.Reset();
                    g_recVendorLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recVendorLedgerEntry1.FindSet() then
                        repeat
                            //   AppAmt := 0;
                            RecDVLE.Reset();
                            RecDVLE.SetRange("Entry Type", RecDVLE."Entry Type"::Application);
                            RecDVLE.SetFilter("Document Type", '<>%1', RecDVLE."Document Type"::"Credit Memo");
                            // RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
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
                    g_recDetailedVendorLedgEntry.SETRANGE("Vendor Ledger Entry No.",g_recVendorLedgerEntry1."Entry No.");
                    g_recDetailedVendorLedgEntry.SETRANGE("Entry Type",g_recDetailedVendorLedgEntry."Entry Type"::Application);
                    //g_recDetailedVendorLedgEntry.SetFilter("Amount (LCY)",'>0');
                    //g_recDetailedVendorLedgEntry.SETRANGE(Unapplied,FALSE);
                    IF g_recDetailedVendorLedgEntry.FindFirst THEN repeat
                     //  g_recVendorLedgerEntry2.Reset;
                      // g_recVendorLedgerEntry2.SETRANGE("Document No.",g_recDetailedVendorLedgEntry."Document No.");
                      // IF g_recVendorLedgerEntry2.FindFirst THEN
                           g_decPurchPmtRcvd += Abs(g_decPurchPmtRcvd+g_recDetailedVendorLedgEntry."Amount (LCY)");
                    until g_recDetailedVendorLedgEntry.Next=0;
                    //<<
                    */


                    //>> Cust. Pmt. rcvd
                    Clear(g_recCustLedgerEntry1);

                    g_recCustLedgerEntry1.Reset();
                    //g_recCustLedgerEntry1.SETRANGE("Document No.","Sales Invoice Header"."No.");
                    g_recCustLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recCustLedgerEntry1.FindSet() then
                        repeat
                        // g_decSalesPmtRcvd += Abs(g_recCustLedgerEntry1."Closed by Amount (LCY)"); //Abs(g_decSalesPmtRcvd+g_recDetailedCustLedgEntry."Amount (LCY)");
                        until g_recCustLedgerEntry1.Next() = 0;

                    g_recCustLedgerEntry1.Reset();
                    g_recCustLedgerEntry1.SetRange("Booking ID Filter", "Sales Invoice Header".BOOKING_ID);
                    if g_recCustLedgerEntry1.FindSet() then
                        repeat
                            //  AppAmt := 0;
                            RecDCLE.Reset();
                            RecDCLE.SetRange("Entry Type", RecDCLE."Entry Type"::Application);
                            RecDCLE.SetFilter("Document Type", '<>%1', RecDCLE."Document Type"::"Credit Memo");
                            // RecDCLE.SETRANGE("Applied Cust. Ledger Entry No.",RecCLE."Closed by Entry No.");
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
                    g_recDetailedCustLedgEntry.SETRANGE("Cust. Ledger Entry No.",g_recCustLedgerEntry1."Entry No.");
                    g_recDetailedCustLedgEntry.SETRANGE("Entry Type",g_recDetailedCustLedgEntry."Entry Type"::Application);
                    //g_recDetailedCustLedgEntry.SetFilter("Amount (LCY)",'>0');
                    //g_recDetailedCustLedgEntry.SETRANGE(Unapplied,FALSE);
                    IF g_recDetailedCustLedgEntry.FindFirst THEN begin repeat
                      // g_recCustLedgerEntry2.Reset;
                      // g_recCustLedgerEntry2.SETRANGE("Document No.",g_recDetailedCustLedgEntry."Document No.");
                       //IF g_recCustLedgerEntry2.FindFirst THEN
                           g_decSalesPmtRcvd += Abs(g_decSalesPmtRcvd+g_recDetailedCustLedgEntry."Amount (LCY)");
                    until g_recDetailedCustLedgEntry.Next=0;
                    END;
                    */
                    //<<
                    if Abs(AppliedPaid) > Abs(decActual) then   //Pradeep@BEG---30/11/2020
                        AppliedPaid := Abs(decActual);

                    BookingID := "Sales Invoice Header".BOOKING_ID;
                    IntPartTotal := 0;
                    IntPartBooking := 0;
                    DecPartBooking := 0;
                    DecPartTotal := 0;

                    IntPartTotal := gdectotalbookingAmt DIV 1;
                    DecPartTotal := gdectotalbookingAmt MOD 1;
                    IntPartBooking := TotalSales DIV 1;
                    DecPartBooking := TotalSales MOD 1;

                    if (IntPartBooking <> 0) or (IntPartTotal <> 0) then
                        if IntPartTotal = IntPartBooking then begin
                            DescValue := 'Invoiced';
                            StatusValue := 'IN';
                        end;
                    if (IntPartBooking = 0) OR (IntPartTotal = 0) then
                        if (DecPartBooking <> 0) AND (DecPartTotal <> 0) then begin
                            DescValue := 'Invoiced';
                            StatusValue := 'IN';
                        end;
                end;

            end;

            trigger OnPreDataItem()
            begin
                BookingID := '';
                "Sales Invoice Header".SetFilter("Booked Under Company", '%1|%2', CompanyName, '');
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
        recCLEinsert: Record "Detailed Cust. Ledg. Entry";
        recVLEpaidD: Record "Detailed Vendor Ledg. Entry";
        g_recDimensionSetEntry: Record "Dimension Set Entry";
        g_recSalesReceivablesSetup: Record "Sales & Receivables Setup";
        g_recGLSetup: Record "General Ledger Setup";
        g_recPurchInvLine: Record "Purch. Inv. Line";
        g_recVendor: Record Vendor;
        g_recPurchInvHeader: Record "Purch. Inv. Header";
        g_recPaymentTerms: Record "Payment Terms";
        g_recVendorLedgerEntry1: Record "Vendor Ledger Entry";
        g_recVendorLedgerEntry2: Record "Vendor Ledger Entry";
        g_recDetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
        g_recCustLedgerEntry1: Record "Cust. Ledger Entry";
        g_recCustLedgerEntry2: Record "Cust. Ledger Entry";
        g_recDetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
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
        RecDCLE: Record "Detailed Cust. Ledg. Entry";
        RecDVLE: Record "Detailed Vendor Ledg. Entry";
        recDef: Record "Purchase Line - Staging";
        recSIH: Record "Sales Invoice Header";
        recSCMH: Record "Sales Cr.Memo Header";
        recPIH: Record "Purch. Inv. Line";
        recPCMH: Record "Purch. Cr. Memo Line";
        recCLE: Record "Cust. Ledger Entry";
        recCLErcpt: Record "Cust. Ledger Entry";
        recVLE: Record "Vendor Ledger Entry";
        recVLEpaid: Record "Vendor Ledger Entry";
        recCust: Record Customer;
        recPIL: Record "Purch. Inv. Line";
        recDV: Record "Dimension Value";
        DupLine: Code[30];
        BookingID: Code[50];
        CustNo: Code[50];
        CustName: Text[150];
        BkngID: Code[50];
        BranchCode: Code[30];
        DeptCode: Code[30];
        BranchName: Text[30];
        DeptName: Text[30];
        DescValue: Text[10];
        StatusValue: Text[10];
        IntPartTotal: Integer;
        IntPartBooking: Integer;
        DecPartTotal: Decimal;
        DecPartBooking: Decimal;
        "===========17/11/2020===Pradeep@BEG": Integer;
        AppAmt: Decimal;
        g_txtBookingRefValue: Text;
        g_cdeBranchCode: Code[40];
        g_cdeDepartmentCode: Code[40];
        g_txtBranchName: Text[100];
        g_cdeDepartmentName: Text[100];
        Text001Txt: Label 'IN';
        PAGENOCaptionLbl: Label 'Page';
        Text002Txt: Label 'Invoiced';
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