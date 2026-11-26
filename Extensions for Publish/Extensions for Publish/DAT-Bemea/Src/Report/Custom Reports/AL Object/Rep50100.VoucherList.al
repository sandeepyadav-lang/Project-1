report 50100 "Voucher List"
{
    // DAT001 Created Report for Voucher List
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/VoucherList.rdl';

    dataset
    {
        dataitem("Purchase Line - Staging"; "Purchase Line - Staging")
        {
            DataItemTableView = sorting("Voucher No Filter")
                                order(Ascending);
            RequestFilterFields = "Voucher No Filter", Invoiced, SRVDTFRM, "Buy-from Vendor No.", BookingRef_ID;
            column(COMPANYNAME; CompanyName)
            {
            }
            // column(CurrReport_PAGENO; CurrReport.PageNo())
            // {
            // }
            column(DocType; "Purchase Line - Staging"."Document Type")
            {
            }
            column(DocNo; "Purchase Line - Staging"."Document No.")
            {
            }
            column(LineNo; "Purchase Line - Staging"."Line No.")
            {
            }
            column(ServiceDate; Format(recpurch."Posting Date", 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(ServiceType; "Purchase Line - Staging"."No.")
            {
            }
            column(ServiceStatus; ServiceStatusLbl)
            {
            }
            column(BookingStatus; BookingStatus)
            {
            }
            column(TravelDate; Format(TravelDate, 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(BookingRef; BookingRef)
            {
            }
            column(VoucherDim; VoucherDim)
            {
            }
            column(CheckInDate; Format("Purchase Line - Staging"."Check In Date", 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(CheckOutDate; Format("Purchase Line - Staging"."Check Out Date", 0, '<Day,2>/<Month,2>/<Year4>'))
            {
            }
            column(Cost; deccost)
            {
            }
            column(VatCost; decTax)
            {
            }
            column(Selling; Selling)
            {
            }
            column(cnt3; cnt3)
            {
            }
            column(VatAgent; VatAgent)
            {
            }
            column(CostLinked; Abs(CostLinked))
            {
            }
            column(CostPaid; CostPaid)
            {
            }
            column(Supplier; recpurch."Buy-from Vendor No." + ' - ' + recpurch."Buy-from Vendor Name")
            {
            }
            column(SupplierTerms; recpurch."Payment Terms Code")
            {
            }
            column(VATLinked; VATLinked)
            {
            }
            column(VoucherNo; "Purchase Line - Staging"."Voucher No Filter")
            {
            }
            column(SRVDTFRM; Format("Purchase Line - Staging".SRVDTFRM))
            {
            }
            column(BookingID; "Purchase Line - Staging".BookingRef_ID)
            {
            }
            column(TRXDATE; Format("Purchase Line - Staging".TRX_Date))
            {
            }
            column(CostLinkedPICR; Abs(CostLinked))
            {
            }
            column(InvoicedAmount_PurchaseLineStaging; "Purchase Line - Staging"."Invoiced Amount")
            {
            }

            trigger OnAfterGetRecord()
            begin

                CostVATLinkedCrMemo := 0;
                /*decCost_Order := 0;
                decCost_CR := 0;
                deccost := 0;
                decTax :=0;
                decTax_CR := 0;
                decTax_Order := 0;*/

                if (Doc3 <> "Purchase Line - Staging"."Voucher No Filter") then begin
                    decCost_Order := 0;
                    decCost_CR := 0;
                    deccost := 0;
                    decTax := 0;
                    decTax_CR := 0;
                    decTax_Order := 0;
                    cnt := 0;
                    cnt1 := 0;
                    cnt2 := 0;
                end else
                    if BID <> "Purchase Line - Staging".BookingRef_ID then begin
                        decCost_Order := 0;
                        decCost_CR := 0;
                        deccost := 0;
                        decTax := 0;
                        decTax_CR := 0;
                        decTax_Order := 0;
                        cnt := 0;
                        cnt1 := 0;
                        cnt2 := 0;
                    end;

                recpurch.SetRange("Document Type", "Purchase Line - Staging"."Document Type");
                recpurch.SetRange("No.", "Purchase Line - Staging"."Document No.");
                if recpurch.FindSet() then;

                Clear(TravelDate);
                Clear(BookingRef);
                StagingTable.Reset();
                StagingTable.SetRange(ENTRY_ID, "Purchase Line - Staging"."Stag Entry_ID");
                StagingTable.SetRange(Sucess, true);
                if StagingTable.FindFirst() then;
                //  TravelDate:=StagingTable.SRVDTFRM;
                // BookingRef:=StagingTable.BOOKING_ID;
                TravelDate := "Purchase Line - Staging".SRVDTFRM;
                BookingRef := "Purchase Line - Staging".BookingRef_ID;

                Clear(VatCost);
                VatCost := "Purchase Line - Staging"."Amount Including VAT" - "Purchase Line - Staging".Amount - "Purchase Line - Staging"."VAT Difference";

                Clear(CostPaid);
                Clear(CostLinked);
                Clear(VATLinked);


                /*PInv := '';
                PurchInvLine1.Reset;
                PurchInvLine1.SetRange(BookingRef_ID,"Purchase Line - Staging".BookingRef_ID);
                PurchInvLine1.SetRange("Voucher No Filter","Purchase Line - Staging"."Voucher No Filter");
                //PurchInvLine1.SetRange("Document Type",PurchInvLine1."Document Type"::Order);
                PurchInvLine1.SetRange(SRVDTFRM,"Purchase Line - Staging".SRVDTFRM);
                IF InvFlag <> '' THEN
                PurchInvLine1.SetRange(Invoiced,InvFlag1);
                PurchInvLine1.SETCURRENTKEY("Document No.");
                IF PurchInvLine1.FindSet then begin REPEAT
                IF PInv <> PurchInvLine1."Document No." then begin
                  cnt += 1;
                  PInv := PurchInvLine1."Document No.";
                  END;
                UNTIL PurchInvLine1.NEXT = 0;
                END;
                */


                // PurchInvLine.Reset();
                // PurchInvLine.SetRange("Customised PO No.", "Purchase Line - Staging"."Document No.");
                // PurchInvLine.SetRange("Customised PO Line No.", "Purchase Line - Staging"."Line No.");
                // //PurchInvLine.SETFILTER(SRVDTFRM,'%1..%2',StartDate,EndDate);
                // if PurchInvLine.FindSet() then
                //     repeat
                //         CostLinked += PurchInvLine.Amount;
                //         VATLinked += PurchInvLine."Amount Including VAT" - PurchInvLine.Amount;

                //         VendorLedgerEntry.SetRange("Document No.", PurchInvLine."Document No.");
                //         if VendorLedgerEntry.FindFirst() then
                //             VendorLedgerEntry.CalcFields("Remaining Amt. (LCY)", "Amount (LCY)");
                //     //CostLinked:=VendorLedgerEntry."Amount (LCY)";// added above
                //     //CostPaid:=VendorLedgerEntry."Amount (LCY)"-VendorLedgerEntry."Remaining Amt. (LCY)";    //Cost paid is commented bcs its showing summerized value from Vend Led. client need amnt line wise.
                //     until PurchInvLine.Next() = 0
                // else begin
                RecPurchLineStage2.Reset();
                RecPurchLineStage2.SetRange(Posted, true);
                RecPurchLineStage2.SetRange("Document No.", "Purchase Line - Staging"."Document No.");
                RecPurchLineStage2.SetRange("Line No.", "Purchase Line - Staging"."Line No.");
                if RecPurchLineStage2.FindSet() then
                    repeat
                        CostLinked += RecPurchLineStage2."Invoiced Amount";
                        VATLinked += RecPurchLineStage2."Invoice Tax Deferred";
                    until RecPurchLineStage2.Next() = 0;
                // end;

                // recPurCredLine.Reset();
                // recPurCredLine.SetRange("Customised PO No.", "Purchase Line - Staging"."Document No.");
                // recPurCredLine.SetRange("Customised PO Line No.", "Purchase Line - Staging"."Line No.");
                // //PurchInvLine.SETFILTER(SRVDTFRM,'%1..%2',StartDate,EndDate);
                // if recPurCredLine.FindSet() then
                //     repeat
                //         VendorLedgerEntry.Reset();
                //         VendorLedgerEntry.SetRange("Document No.", recPurCredLine."Document No.");
                //         if VendorLedgerEntry.FindFirst() then
                //             VendorLedgerEntry.CalcFields("Remaining Amt. (LCY)", "Amount (LCY)");
                //         // CostLinkedCrMemo:=VendorLedgerEntry."Amount (LCY)";
                //         CostLinkedCrMemo := recPurCredLine.Amount;
                //         CostVATLinkedCrMemo := recPurCredLine."Amount Including VAT" - recPurCredLine.Amount;

                //         CostLinked := CostLinked - CostLinkedCrMemo;
                //         VATLinked := VATLinked - CostVATLinkedCrMemo;
                //     until recPurCredLine.Next() = 0
                // else begin
                RecPurchLineStage2.Reset();
                RecPurchLineStage2.SetRange(Posted, true);
                RecPurchLineStage2.SetRange("Document No.", "Purchase Line - Staging"."Document No.");
                RecPurchLineStage2.SetRange("Line No.", "Purchase Line - Staging"."Line No.");
                if RecPurchLineStage2.FindSet() then
                    repeat
                        CostLinkedCrMemo := RecPurchLineStage2."Invoiced Amount";
                        CostVATLinkedCrMemo := RecPurchLineStage2."Invoice Tax Deferred";

                    // CostLinked := CostLinked - CostLinkedCrMemo;
                    // VATLinked := VATLinked - CostVATLinkedCrMemo;
                    until RecPurchLineStage2.Next() = 0;
                // end;

                Clear(VoucherDim);
                if DimensionSetEntry.Get("Purchase Line - Staging"."Dimension Set ID", 'VOUCHER') then
                    VoucherDim := DimensionSetEntry."Dimension Value Code";

                Clear(Selling);
                Clear(VatAgent);
                if "Purchase Line - Staging".BookingRef_ID <> '' then
                    if "Purchase Line - Staging"."Document Type" <> "Purchase Line - Staging"."Document Type"::"Credit Memo" then
                        if (prevbookId <> "Purchase Line - Staging".BookingRef_ID) AND (PrevVoucherNo <> "Purchase Line - Staging"."Voucher No Filter") then begin//AND (PrevNo <> "Purchase Line - Staging"."No.") then begin

                            prevbookId := "Purchase Line - Staging".BookingRef_ID;
                            PrevVoucherNo := "Purchase Line - Staging"."Voucher No Filter";
                            PrevNo := "Purchase Line - Staging"."No.";

                            SalesInvoiceLine.Reset();
                            SalesInvoiceLine.SetRange(BookingRef_ID, BookingRef_ID);
                            SalesInvoiceLine.SetRange("Voucher No Filter", "Voucher No Filter");
                            //SalesInvoiceLine.SetRange("Line No.","Purchase Line - Staging"."Line No.");
                            //SalesInvoiceLine.SetRange("No.","Purchase Line - Staging"."No.");
                            if SalesInvoiceLine.FindSet() then
                                repeat
                                    Selling += SalesInvoiceLine."Line Amount";
                                    //VatAgent:=SalesInvoiceLine."Amount Including VAT"-SalesInvoiceLine.Amount+SalesInvoiceLine."VAT Difference";
                                    VatAgent += SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                until SalesInvoiceLine.Next() = 0;
                        end else
                            if (prevbookId = "Purchase Line - Staging".BookingRef_ID) and
                           //   (PrevVoucherNo<>"Purchase Line - Staging"."Voucher No Filter") AND (PrevNo <> "Purchase Line - Staging"."No.") THEN
                           (PrevVoucherNo <> "Purchase Line - Staging"."Voucher No Filter") then begin

                                prevbookId := "Purchase Line - Staging".BookingRef_ID;
                                PrevVoucherNo := "Purchase Line - Staging"."Voucher No Filter";
                                PrevNo := "Purchase Line - Staging"."No.";

                                SalesInvoiceLine.Reset();
                                SalesInvoiceLine.SetRange(BookingRef_ID, BookingRef_ID);
                                SalesInvoiceLine.SetRange("Voucher No Filter", "Voucher No Filter");
                                //SalesInvoiceLine.SetRange("Line No.","Purchase Line - Staging"."Line No.");
                                //SalesInvoiceLine.SetRange("No.","Purchase Line - Staging"."No.");
                                if SalesInvoiceLine.FindSet() then
                                    repeat
                                        Selling += SalesInvoiceLine."Line Amount";
                                        //VatAgent:=SalesInvoiceLine."Amount Including VAT"-SalesInvoiceLine.Amount+SalesInvoiceLine."VAT Difference";
                                        VatAgent += SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                    until SalesInvoiceLine.Next() = 0;
                            end else
                                if (prevbookId = "Purchase Line - Staging".BookingRef_ID) and
                           (PrevVoucherNo <> "Purchase Line - Staging"."Voucher No Filter") then begin //AND (PrevNo = "Purchase Line - Staging"."No.") then begin
                                    prevbookId := "Purchase Line - Staging".BookingRef_ID;
                                    PrevVoucherNo := "Purchase Line - Staging"."Voucher No Filter";
                                    PrevNo := "Purchase Line - Staging"."No.";

                                    SalesInvoiceLine.Reset();
                                    SalesInvoiceLine.SetRange(BookingRef_ID, BookingRef_ID);
                                    SalesInvoiceLine.SetRange("Voucher No Filter", "Voucher No Filter");
                                    //SalesInvoiceLine.SetRange("Line No.","Purchase Line - Staging"."Line No.");
                                    //SalesInvoiceLine.SetRange("No.","Purchase Line - Staging"."No.");
                                    if SalesInvoiceLine.FindSet() then
                                        repeat
                                            Selling += SalesInvoiceLine."Line Amount";
                                            //VatAgent:=SalesInvoiceLine."Amount Including VAT"-SalesInvoiceLine.Amount+SalesInvoiceLine."VAT Difference";
                                            VatAgent += SalesInvoiceLine."Amount Including VAT" - SalesInvoiceLine.Amount;
                                        until SalesInvoiceLine.Next() = 0;
                                end;
                //BEGSuba 05052019

                //IF (PDate <> "Purchase Line - Staging".SRVDTFRM)then begin
                if (decCost_Order = 0) or (PDate <> "Purchase Line - Staging".SRVDTFRM) then begin
                    RecPurchLineStage.Reset();
                    RecPurchLineStage.SetRange(BookingRef_ID, "Purchase Line - Staging".BookingRef_ID);
                    RecPurchLineStage.SetRange("Voucher No Filter", "Purchase Line - Staging"."Voucher No Filter");
                    //RecPurchLineStage.SetRange("Document No.","Purchase Line - Staging"."Document No.");
                    //RecPurchLineStage.SETFILTER("Document Type",'=%1|=%2|=%3|=%4',RecPurchLineStage."Document Type"::"Blanket Order",RecPurchLineStage."Document Type"::Invoice,
                    //RecPurchLineStage."Document Type"::Order,RecPurchLineStage."Document Type"::Quote );
                    //RecPurchLineStage.SETFILTER(SRVDTFRM,'%1..%2',StartDate,EndDate);
                    RecPurchLineStage.SetRange(SRVDTFRM, "Purchase Line - Staging".SRVDTFRM);
                    RecPurchLineStage.SetRange("Document Type", "Purchase Line - Staging"."Document Type");
                    RecPurchLineStage.SetRange(Reversed, false);//DSY- added
                    if InvFlag <> '' then
                        RecPurchLineStage.SetRange(Invoiced, InvFlag1);
                    //sRecPurchLineStage.SETCURRENTKEY(BookingRef_ID,"Voucher No Filter");
                    if RecPurchLineStage.FindSet() then
                        if (RecPurchLineStage."Document Type" = "Purchase Line - Staging"."Document Type"::Order)
                          or (RecPurchLineStage."Document Type" = "Purchase Line - Staging"."Document Type"::Quote)
                          or (RecPurchLineStage."Document Type" = "Purchase Line - Staging"."Document Type"::"Blanket Order")
                          or (RecPurchLineStage."Document Type" = "Purchase Line - Staging"."Document Type"::Invoice) then
                            repeat
                                decCost_Order += RecPurchLineStage."Line Amount";
                                decTax_Order += RecPurchLineStage."Total Tax Deferred";  //"Customised Tax Amount";
                                Doc3 := "Purchase Line - Staging"."Voucher No Filter";
                                PDate := "Purchase Line - Staging".SRVDTFRM;
                                BID := "Purchase Line - Staging".BookingRef_ID;
                                cnt1 := RecPurchLineStage.Count();
                            //  cnt1 += 1;
                            until RecPurchLineStage.NEXT() = 0;
                end;
                //IF (PDate <> "Purchase Line - Staging".SRVDTFRM)then begin

                if (decCost_CR = 0) or (PDate <> "Purchase Line - Staging".SRVDTFRM) then begin
                    RecPurchLineStage1.Reset();
                    RecPurchLineStage1.SetRange("Voucher No Filter", "Purchase Line - Staging"."Voucher No Filter");
                    RecPurchLineStage1.SetRange(BookingRef_ID, "Purchase Line - Staging".BookingRef_ID);
                    RecPurchLineStage1.SetRange("Document Type", "Purchase Line - Staging"."Document Type");
                    //RecPurchLineStage1.SETFILTER("Document Type",'=%1|=%2',RecPurchLineStage1."Document Type"::"Credit Memo",RecPurchLineStage1."Document Type"::"Return Order");
                    RecPurchLineStage1.SetRange(SRVDTFRM, "Purchase Line - Staging".SRVDTFRM);
                    RecPurchLineStage.SetRange(Reversed, false);//DSY- added
                    if InvFlag <> '' then
                        RecPurchLineStage.SetRange(Invoiced, InvFlag1);
                    if RecPurchLineStage1.FindSet() then
                        IF (RecPurchLineStage1."Document Type" = "Purchase Line - Staging"."Document Type"::"Credit Memo")
                           or (RecPurchLineStage1."Document Type" = "Purchase Line - Staging"."Document Type"::"Return Order") then
                            repeat
                                decCost_CR += Abs(RecPurchLineStage1."Line Amount");
                                decTax_CR += Abs(RecPurchLineStage1."Total Tax Deferred"); //"Customised Tax Amount";
                                Doc3 := "Purchase Line - Staging"."Voucher No Filter";
                                PDate := "Purchase Line - Staging".SRVDTFRM;
                                BID := "Purchase Line - Staging".BookingRef_ID;
                                cnt2 := RecPurchLineStage1.Count;
                            until RecPurchLineStage1.Next() = 0;
                end;


                deccost := decCost_Order - decCost_CR;
                decTax := decTax_Order - decTax_CR;
                cnt3 := Abs(cnt1) + Abs(cnt2);
                //BEGSuba 05052019

            end;

            trigger OnPreDataItem()
            begin
                if (StartDate <> 0D) or (EndDate <> 0D) then
                    // "Purchase Header - Staging".SETFILTER("Posting Date",'%1..%2',StartDate,EndDate);
                    "Purchase Line - Staging".SetFilter("Purchase Line - Staging".SRVDTFRM, '%1..%2', StartDate, EndDate);
                //"Purchase Header - Staging".SETCURRENTKEY("Purchase Header - Staging"."Voucher No Filter");
                if "Purchase Line - Staging".FindSet() then;
                PDate := "Purchase Line - Staging".SRVDTFRM;
                decCost_Order := 0;
                decCost_CR := 0;
                deccost := 0;
                decTax := 0;
                decTax_CR := 0;
                decTax_Order := 0;



                decCost_Order := 0;
                decCost_CR := 0;
                deccost := 0;
                decTax := 0;
                decTax_CR := 0;
                decTax_Order := 0;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Start Date"; StartDate)
                {
                    Caption = 'Start Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the StartDate field.';
                }
                field("End Date"; EndDate)
                {
                    Caption = 'End Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the EndDate field.';
                }
            }
        }
    }

    labels
    {
        ReportName = 'Voucher List';
        ServiceDateLbl = 'Service Date';
        ServiceTypeLbl = 'Service Type';
        ServiceStatusLbl = 'Service Status';
        BookingStatusLbl = 'Booking Status';
        TravelDateLbl = 'Travel Date';
        BookingRefLbl = 'Booking Ref';
        VoucherNoLbl = 'Voucher No';
        CheckInDateLbl = 'Check-In Date';
        CheckOutDateLbl = 'Check-Out Date';
        CostLbl = 'Cost';
        Vat_CostLbl = 'Vat(Cost)';
        SellingPriceLbl = 'Selling Price';
        Vat_AgentLbl = 'Vat(Agent)';
        Cost_LinkedLbl = 'Cost Linked';
        CostPaidLbl = 'Cost Paid';
        SupplierLbl = 'Supplier';
        SupplierTermsLbl = 'Supplier Terms';
        VatLinkCap = 'VAT Linked';
    }

    trigger OnPreReport()
    begin
        prevbookId := '';
        PrevNo := '';
        PrevVoucherNo := '';
        InvFlag := "Purchase Line - Staging".GetFilter("Purchase Line - Staging".Invoiced);
        if InvFlag <> '' then
            Evaluate(InvFlag1, InvFlag);
    end;

    var
        recpurch: Record "Purchase Header - Staging";
        PurchInvLine1: Record "Purchase Line - Staging";
        StagingTable: Record "Staging Table";
        DimensionSetEntry: Record "Dimension Set Entry";
        SalesInvoiceLine: Record "Sales Invoice Line";
        PurchInvHeader: Record "Purch. Inv. Header";
        PurchInvLine: Record "Purch. Inv. Line";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        recPurCredLine: Record "Purch. Cr. Memo Line";
        RecPurchLineStage: Record "Purchase Line - Staging";
        RecPurchLineStage1: Record "Purchase Line - Staging";
        RecPurchLineStage2: Record "Purchase Line - Staging";
        PAGENOCaptionLbl: Label 'Page';
        Text001: Label 'IN - Invoiced';
        ServiceStatusLbl: Label 'CF-Confirmed';
        BookingStatus: Label 'IN - Invoiced';
        TravelDate: Date;
        BookingRef: Code[20];
        VoucherDim: Text;
        Selling: Decimal;
        VatAgent: Decimal;
        CostLinked: Decimal;
        CostPaid: Decimal;
        StartDate: Date;
        EndDate: Date;
        VatCost: Decimal;
        VATLinked: Decimal;
        CostLinkedCrMemo: Decimal;
        prevbookId: Code[20];
        PrevVoucherNo: Code[20];
        PrevNo: Code[20];
        decCost_Order: Decimal;
        decCost_CR: Decimal;
        deccost: Decimal;
        Doc: Code[30];
        decTax_Order: Decimal;
        decTax_CR: Decimal;
        decTax: Decimal;
        Doc1: Code[30];
        CostVATLinkedCrMemo: Decimal;
        cnt: Integer;
        Doc3: Code[30];
        PInv: Code[30];
        PDate: Date;
        BID: Code[30];
        InvFlag: Text;
        InvFlag1: Boolean;
        cnt1: Integer;
        cnt2: Integer;
        cnt3: Integer;
}