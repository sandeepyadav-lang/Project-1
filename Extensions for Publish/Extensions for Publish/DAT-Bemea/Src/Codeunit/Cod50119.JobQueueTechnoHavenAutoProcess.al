codeunit 50119 "JobQueueTechnoHavenAutoProcess"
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