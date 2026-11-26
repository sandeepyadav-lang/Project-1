report 50103 "AP Aging"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/APAging.rdl';

    dataset
    {
        dataitem("Purch. Inv. Header"; "Purch. Inv. Header")
        {
            DataItemTableView = SORTING("No.");
            column(InvoiceNo; "No.")
            {
            }
            column(BuyfromVendorNo; "Buy-from Vendor No.")
            {
            }
            column(PostingDate; "Posting Date")
            {
            }
            column(BuyfromVendorName; "Buy-from Vendor Name")
            {
            }
            column(VendorInvNo; "Vendor Invoice No.")
            {
            }
            column(CurrCode; CurrCode)
            {
            }
            column(DueMonYear; DueMonYear)
            {
            }
            column(AgeBucket1; AgeBucket1)
            {
            }
            column(AgeBucket2; AgeBucket2)
            {
            }
            column(AgeBucket3; AgeBucket3)
            {
            }
            column(AgeBucket4; AgeBucket4)
            {
            }
            column(NotDue; NotDue)
            {
            }
            column(TotalInvoice; TotalInvoice)
            {
            }
            column(AgeBucket1_CU; AgeBucket1_CU)
            {
            }
            column(AgeBucket2_CU; AgeBucket2_CU)
            {
            }
            column(AgeBucket3_CU; AgeBucket3_CU)
            {
            }
            column(AgeBucket4_CU; AgeBucket4_CU)
            {
            }
            column(TotalCUPO; TotalCUPO)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(CurrCode);
                if "Purch. Inv. Header"."Currency Code" = '' then
                    CurrCode := 'AED'
                else
                    CurrCode := "Purch. Inv. Header"."Currency Code";

                Clear(DueMonYear);
                Month := Format(Date2DMY("Due Date", 2));
                Year := Format(Date2DMY("Due Date", 3));
                if StrLen(Month) = 1 then
                    DueMonYear := Year + '0' + Month
                else
                    DueMonYear := Year + Month;


                "Purch. Inv. Header".CalcFields(Amount);

                Clear(AgeBucket1);
                Clear(AgeBucket2);
                Clear(AgeBucket3);
                Clear(AgeBucket4);
                Clear(NotDue);

                if "Purch. Inv. Header"."Due Date" in [PeriodStartDate[1] .. PeriodEndDate[1]] then
                    AgeBucket1 := "Purch. Inv. Header".Amount
                else
                    if "Purch. Inv. Header"."Due Date" in [PeriodStartDate[2] .. PeriodEndDate[2]] then
                        AgeBucket2 := "Purch. Inv. Header".Amount
                    else
                        if "Purch. Inv. Header"."Due Date" in [PeriodStartDate[3] .. PeriodEndDate[3]] then
                            AgeBucket3 := "Purch. Inv. Header".Amount
                        else
                            if "Purch. Inv. Header"."Due Date" in [PeriodStartDate[4] .. PeriodEndDate[4]] then
                                AgeBucket4 := "Purch. Inv. Header".Amount
                            else
                                if "Purch. Inv. Header"."Due Date" < PeriodStartDate[4] then
                                    NotDue := "Purch. Inv. Header".Amount;

                TotalInvoice := AgeBucket1 + AgeBucket2 + AgeBucket3 + AgeBucket4 + NotDue;

                CLEAR(AgeBucket1_CU);
                CLEAR(AgeBucket2_CU);
                CLEAR(AgeBucket3_CU);
                CLEAR(AgeBucket4_CU);

                PurchInvLine.Reset();
                PurchInvLine.SetCurrentKey("Document No.", "Line No.");
                PurchInvLine.SetRange("Document No.", "No.");
                if PurchInvLine.FindSet() then
                    repeat
                        if PurchaseHeaderStaging.Get(PurchaseHeaderStaging."Document Type"::Order, PurchInvLine."Customised PO No.") then begin
                            PurchaseHeaderStaging.CalcFields(Amount);
                            if PurchaseHeaderStaging."Due Date" in [PeriodStartDate[1] .. PeriodEndDate[1]] then
                                AgeBucket1_CU := PurchaseHeaderStaging.Amount
                            else
                                if PurchaseHeaderStaging."Due Date" in [PeriodStartDate[2] .. PeriodEndDate[2]] then
                                    AgeBucket2_CU := PurchaseHeaderStaging.Amount
                                else
                                    if PurchaseHeaderStaging."Due Date" in [PeriodStartDate[3] .. PeriodEndDate[3]] then
                                        AgeBucket3_CU := PurchaseHeaderStaging.Amount
                                    else
                                        if PurchaseHeaderStaging."Due Date" in [PeriodStartDate[4] .. PeriodEndDate[4]] then
                                            AgeBucket4_CU := PurchaseHeaderStaging.Amount;

                            TotalCUPO := AgeBucket1_CU + AgeBucket2_CU + AgeBucket3_CU + AgeBucket4_CU;
                        end;
                    until PurchInvLine.Next() = 0;
            end;

            trigger OnPreDataItem()
            begin
                Evaluate(PeriodLength2, '-30D');
                CalcDates();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Age of"; EndingDate)
                {
                    Caption = 'Age of';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the EndingDate field.';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        RepName = 'AP Aged Trial Balance';
        CodeCap = 'Code';
        NameCap = 'Name';
        CurrCap = 'Currency';
        TranDateCap = 'Transaction Date';
        ReferenceCap = 'Reference';
        TypeCap = 'Type';
        TravelDateCap = 'Travel Date';
        AgeCap = 'Age';
        AB1Cap = 'Age Bucket 1';
        AB2Cap = 'Age Bucket 2';
        AB3Cap = 'Age Bucket 3';
        AB4Cap = 'Age Bucket 4';
        NotDueCap = 'NotDue';
        Inv = 'Inv';
        Fut1 = 'Future 1';
        Fut2 = 'Future 2';
        Fut3 = 'Future 3';
        Fut4 = 'Future 4';
        Total = 'Total';
        GTotal = 'Grand Total';
    }

    var
        PurchInvLine: Record "Purch. Inv. Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PeriodLength2: DateFormula;
        Month: Text;
        Year: Text;
        DueMonYear: Text;
        PeriodStartDate: array[5] of Date;
        PeriodEndDate: array[5] of Date;
        HeaderText: array[5] of Text[30];
        EndingDate: Date;
        AgeBucket1: Decimal;
        AgeBucket2: Decimal;
        AgeBucket3: Decimal;
        AgeBucket4: Decimal;
        NotDue: Decimal;
        AgeBucket1_CU: Decimal;
        AgeBucket2_CU: Decimal;
        AgeBucket3_CU: Decimal;
        AgeBucket4_CU: Decimal;
        TotalInvoice: Decimal;
        TotalCUPO: Decimal;
        CurrCode: Code[10];

    local procedure CalcDates()
    var
        i: Integer;
    begin
        PeriodEndDate[1] := 99991231D;
        PeriodStartDate[1] := EndingDate + 1;


        for i := 2 to 4 do begin
            PeriodEndDate[i] := PeriodStartDate[i - 1] - 1;
            PeriodStartDate[i] := CALCDATE(PeriodLength2, PeriodEndDate[i] + 1);
        end;
    end;
}