codeunit 50100 "Job Queue - Auto Process"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        CompanyInformation: Record "Company Information";
        StageRec2: Record "Staging Table";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        ReceiptAllocationHeader: Record "Receipt Allocation Header";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        RunAutoProcess: Codeunit "Run Auto Process";
        StagingTechnoHavenAutoProcess: Codeunit "StagingTechnoHaven-AutoProcess";
        ReceiptAllocationManagement: Codeunit "Receipt Allocation Management";
        CustomisedPurchPost: Codeunit "Customised Purch. - Post";
        CustomisedPurchPostnew: Codeunit "Customised Purch. - Post-new";
        PurchOrdNo: Code[50];
    begin
        GblNo := '';
        case Rec."Parameter String" of
            'Run Auto Process':
                begin
                    // DD- Commented Code for resolve job queue releted error - START
                    //DAT002 >>
                    StagRec.Reset();
                    StagRec.SetRange(Sucess, false);
                    StagRec.SetRange("Booked Under Company", '');
                    //StagRec.SetRange(BOOKING_ID,'DA_UAE33319');
                    if StagRec.FindFirst() then
                        repeat
                            RunAutoProcess.CheckCorrectCompany(StagRec);
                        until StagRec.Next() = 0;
                    GPostCode.Reset();
                    GPostCode.SetRange("Branch Code", StagRec."Branch Code");
                    //GPostCode.SetRange(Code,StagRec.SRVDSTCIT);
                    IF GPostCode.FindFirst() then
                        GPostCode.TestField("Data Source");
                    //DAT002 <<
                    CompanyInformation.Get();
                    //CompanyInformation.TESTFIELD("Integration Company Code");
                    StagRec.Reset();
                    StagRec.SetRange(Sucess, false);
                    StagRec.SetRange("Booked Under Company", CompanyName);//DAT002
                                                                          // StagRec.SetRange(BOOKING_ID,'DA_UAE33319');
                                                                          //StagRec.SetRange("Branch Code",CompanyInformation."Integration Company Code");//DAT002
                    if StagRec.FindSet() then
                        repeat
                            //BEGSUba 02262020
                            GPostCode.Reset();
                            GPostCode.SetRange("Branch Code", StagRec."Branch Code");
                            //GPostCode.SetRange(Code,StagRec.SRVDSTCIT);
                            if GPostCode.FindFirst() then
                                GPostCode.TestField("Data Source");
                            //DAT002 <<
                            //BEGSuba 02262020

                            ClearLastError();
                            Commit();
                            if not RunAutoProcess.Run(StagRec) then begin
                                StageRec2.Reset();
                                if (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV') OR (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR') then begin
                                    StageRec2.SetRange(CUSTOMER_NO, StagRec.CUSTOMER_NO);
                                    StageRec2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
                                    StageRec2.SetRange(BOOKING_ID, StagRec.BOOKING_ID);//DAT002
                                end else
                                    if (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then begin
                                        StageRec2.SetRange(SUPCOD, StagRec.SUPCOD);
                                        StageRec2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
                                        StageRec2.SetRange("Voucher Number", StagRec."Voucher Number");//DAT002
                                    end;// ELSE
                                        //StageRec2.SetRange(sup
                                StageRec2.SetRange(TRX_DATE, StagRec.TRX_DATE);
                                //StageRec2.SetRange(BOOKING_ID,StagRec.BOOKING_ID);//DAT002
                                StageRec2.SetRange(DATA_SOURCE, StagRec.DATA_SOURCE);
                                StageRec2.SetRange(Sucess, false);
                                StageRec2.SetRange("Posted Document No.", '');
                                if StageRec2.FindFirst() then
                                    repeat
                                        StageRec2.ErrorDesc := CopyStr(GetLastErrorText, 1, 250);
                                        StageRec2.Sucess := false;
                                        StageRec2."Posted Document No." := '';
                                        //IF GblNo <>'' THEN
                                        //StageRec2.ORIG_SYSTEM_BATCH_NAME := GblNo;
                                        StageRec2.Modify();
                                        Commit();
                                    until StageRec2.Next() = 0;
                            end else begin
                                StageRec2.Reset();
                                if (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV') OR (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR') then begin
                                    StageRec2.SetRange(CUSTOMER_NO, StagRec.CUSTOMER_NO);
                                    StageRec2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
                                    StageRec2.SetRange(BOOKING_ID, StagRec.BOOKING_ID);//DAT002
                                end else
                                    if (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StagRec.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then begin
                                        StageRec2.SetRange(SUPCOD, StagRec.SUPCOD);
                                        StageRec2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
                                        StageRec2.SetRange("Voucher Number", StagRec."Voucher Number");//DAT002
                                    end;


                                StageRec2.SetRange(TRX_DATE, StagRec.TRX_DATE);
                                //StageRec2.SetRange(BOOKING_ID,StagRec.BOOKING_ID);//DAT002
                                //StageRec2.SETFILTER("Sales Price incl all Taxes",'<>%1',0);
                                StageRec2.SetRange(DATA_SOURCE, StagRec.DATA_SOURCE);
                                if StageRec2.FindFirst() then
                                    repeat
                                        StageRec2.ErrorDesc := '';
                                        StageRec2.Sucess := true;
                                        //ERROR('1-%1',GblNo);
                                        if StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
                                            SalesInvoiceLine.Reset();
                                            SalesInvoiceLine.SetCurrentKey("Document No.");
                                            SalesInvoiceLine.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                                            if SalesInvoiceLine.FindLast() then
                                                StageRec2."Posted Document No." := SalesInvoiceLine."Document No.";
                                        end;
                                        if StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then begin
                                            SalesCrMemoLine.Reset();
                                            SalesCrMemoLine.SetCurrentKey("Document No.");
                                            SalesCrMemoLine.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                                            if SalesCrMemoLine.FindLast() then
                                                StageRec2."Posted Document No." := SalesCrMemoLine."Document No.";
                                        end;
                                        if (StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AP_INV') OR (StageRec2.DATA_SOURCE = GPostCode."Data Source" + '_AP_CR') then begin
                                            PurchaseLineStaging.Reset();
                                            PurchaseLineStaging.SetCurrentKey("Document No.");
                                            PurchaseLineStaging.SetRange("Stag Entry_ID", StageRec2.ENTRY_ID);
                                            if PurchaseLineStaging.FindLast() then
                                                StageRec2."Posted Document No." := PurchaseLineStaging."Document No.";
                                        end;
                                        StageRec2.Modify();
                                        Commit();
                                    until StageRec2.Next() = 0;
                            end;
                        until StagRec.Next() = 0;
                    //DD- Commented Code for resolve job queue releted error - START
                end;
            'Receipt Allocation Management':
                begin
                    ReceiptAllocationHeader.Reset();
                    if ReceiptAllocationHeader.FindSet() then
                        repeat
                            ReceiptAllocationManagement.Run(ReceiptAllocationHeader)
                        until ReceiptAllocationHeader.Next() = 0;
                end;
            'Customised Purch. - Post':
                begin
                    PurchaseHeaderStaging.Reset();
                    if PurchaseHeaderStaging.FindSet() then
                        repeat
                            CustomisedPurchPost.Run(PurchaseHeaderStaging)
                        until PurchaseHeaderStaging.Next() = 0;
                end;
            'Customised Purch. - Post-new':
                begin
                    PurchaseHeaderStaging.Reset();
                    if PurchaseHeaderStaging.FindSet() then
                        repeat
                            CustomisedPurchPostnew.Run(PurchaseHeaderStaging)
                        until PurchaseHeaderStaging.Next() = 0;
                end;
            'Techno Haven Auto Process':
                begin
                    StagingTechnoHeaven.Reset();
                    StagingTechnoHeaven.SetRange(Sucess, false);
                    StagingTechnoHeaven.SetRange("Booked Under Company", '');
                    if StagingTechnoHeaven.FindFirst() then
                        repeat
                            StagingTechnoHavenAutoProcess.CheckCorrectCompany(StagingTechnoHeaven);
                        until StagingTechnoHeaven.Next() = 0;
                    GPostCode.Reset();
                    GPostCode.SetRange("Branch Code", StagingTechnoHeaven."Branch Code");
                    IF GPostCode.FindFirst() then
                        GPostCode.TestField("Data Source(Techno Haven)");

                    CompanyInformation.Get();

                    StagingTechnoHeaven.Reset();
                    StagingTechnoHeaven.SetRange(Sucess, false);
                    StagingTechnoHeaven.SetRange("Booked Under Company", CompanyName);
                    if StagingTechnoHeaven.FindSet() then
                        repeat
                            GPostCode.Reset();
                            GPostCode.SetRange("Branch Code", StagingTechnoHeaven."Branch Code");
                            if GPostCode.FindFirst() then
                                GPostCode.TestField("Data Source(Techno Haven)");

                            ClearLastError();
                            Commit();
                            if not StagingTechnoHavenAutoProcess.Run(StagingTechnoHeaven) then begin
                                StagingTechnoHeaven2.Reset();
                                if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV') OR (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR') then begin
                                    StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
                                    StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
                                    StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                                end else
                                    if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') OR (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then begin
                                        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
                                        StagingTechnoHeaven2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
                                        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");
                                    end;
                                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                                StagingTechnoHeaven2.SetRange(DATA_SOURCE, StagingTechnoHeaven.DATA_SOURCE);
                                StagingTechnoHeaven2.SetRange(Sucess, false);
                                StagingTechnoHeaven2.SetRange("Posted Document No.", '');
                                if StagingTechnoHeaven2.FindFirst() then
                                    repeat
                                        StagingTechnoHeaven2.ErrorDesc := CopyStr(GetLastErrorText, 1, 250);
                                        StagingTechnoHeaven2.Sucess := false;
                                        StagingTechnoHeaven2."Posted Document No." := '';
                                        StagingTechnoHeaven2.Modify();
                                        Commit();
                                    until StagingTechnoHeaven2.Next() = 0;
                            end else begin
                                StagingTechnoHeaven2.Reset();
                                if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV') OR (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR') then begin
                                    StagingTechnoHeaven2.SetRange(CUSTOMER_NO, StagingTechnoHeaven.CUSTOMER_NO);
                                    StagingTechnoHeaven2.SetFilter("Sales Price incl all Taxes", '<>%1', 0);
                                    StagingTechnoHeaven2.SetRange(BOOKING_ID, StagingTechnoHeaven.BOOKING_ID);
                                end else
                                    if (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') OR (StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then begin
                                        StagingTechnoHeaven2.SetRange(SUPCOD, StagingTechnoHeaven.SUPCOD);
                                        StagingTechnoHeaven2.SetFilter("Purchase Cost incl all Taxes", '<>%1', 0);
                                        StagingTechnoHeaven2.SetRange("Voucher Number", StagingTechnoHeaven."Voucher Number");
                                    end;


                                StagingTechnoHeaven2.SetRange(TRX_DATE, StagingTechnoHeaven.TRX_DATE);
                                StagingTechnoHeaven2.SetRange(DATA_SOURCE, StagingTechnoHeaven.DATA_SOURCE);
                                if StagingTechnoHeaven2.FindFirst() then
                                    repeat
                                        StagingTechnoHeaven2.ErrorDesc := '';
                                        StagingTechnoHeaven2.Sucess := true;
                                        if StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_INV' then begin
                                            SalesInvoiceLine.Reset();
                                            SalesInvoiceLine.SetCurrentKey("Document No.");
                                            SalesInvoiceLine.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                                            if SalesInvoiceLine.FindLast() then
                                                StagingTechnoHeaven2."Posted Document No." := SalesInvoiceLine."Document No.";
                                        end;
                                        if StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AR_CR' then begin
                                            SalesCrMemoLine.Reset();
                                            SalesCrMemoLine.SetCurrentKey("Document No.");
                                            SalesCrMemoLine.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                                            if SalesCrMemoLine.FindLast() then
                                                StagingTechnoHeaven2."Posted Document No." := SalesCrMemoLine."Document No.";
                                        end;
                                        if (StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_INV') OR (StagingTechnoHeaven2.DATA_SOURCE = GPostCode."Data Source(Techno Haven)" + '_AP_CR') then begin
                                            PurchaseLineStaging.Reset();
                                            PurchaseLineStaging.SetCurrentKey("Document No.");
                                            PurchaseLineStaging.SetRange("Stag Entry_ID", StagingTechnoHeaven2.ENTRY_ID);
                                            if PurchaseLineStaging.FindLast() then
                                                StagingTechnoHeaven2."Posted Document No." := PurchaseLineStaging."Document No.";
                                        end;
                                        StagingTechnoHeaven2.Modify();
                                        Commit();
                                    until StagingTechnoHeaven2.Next() = 0;
                            end;
                        until StagingTechnoHeaven.Next() = 0;
                end;
        end;
    end;

    var
        StagRec: Record "Staging Table";
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        GPostCode: Record "Post Code";
        GblNo: Code[50];

    // [Scope('Internal')]
    procedure SetGblDocNo(GblDocNo: Code[50])
    begin
        GblNo := GblDocNo;
    end;
}