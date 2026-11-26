report 50108 "Sales Analysis"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/SalesAnalysis.rdl';

    dataset
    {
        dataitem("Dimension Value"; "Dimension Value")
        {
            DataItemTableView = sorting("Dimension Code", Code)
                                order(Ascending)
                                where("Dimension Code" = filter('DEPARTMENT'));
            column(Pic_CompInfo; CompanyInformation.Picture)
            {
            }
            column(DimValueCode; "Dimension Value".Code)
            {
            }
            column(DimName; "Dimension Value".Name)
            {
            }
            column(StartDate; StartDate)
            {
            }
            column(EndDate; EndDate)
            {
            }
            dataitem(SalesInvLineCurrYear; "Sales Invoice Line")
            {
                DataItemLink = "Shortcut Dimension 2 Code" = field(Code);
                DataItemTableView = sorting("Document No.", "Line No.")
                                    order(Ascending);

                trigger OnAfterGetRecord()
                var
                    SalesInvoiceLine: Record "Sales Invoice Line";
                    Qty: Decimal;
                    MaxQty: Decimal;
                begin
                    TotalNight1 += NO_OF_NIGHTS;
                    TotalRooms1 += NO_OF_ROOMS;

                    /*
                    CLEAR(Cost);
                    StagingTable.RESET;
                    StagingTable.SETRANGE(ENTRY_ID,SalesInvLineCurrYear."Stag Entry_ID");
                    IF StagingTable.FINDFIRST THEN
                      Cost:=StagingTable."Purchase Cost incl all Taxes";
                    */

                    Clear(Cost);


                    if LastDocumentNo <> SalesInvLineCurrYear."Document No." then begin
                        SalesInvoiceLine.SetRange("Document No.", SalesInvLineCurrYear."Document No.");
                        if SalesInvoiceLine.FindSet() then
                            repeat
                                Qty := SalesInvoiceLine.Quantity;
                                if Qty > MaxQty then
                                    MaxQty := Qty
                            until SalesInvoiceLine.Next() = 0;
                        TotalQty1 += MaxQty;
                        GrandTotalQty1 += MaxQty;

                        PurchaseLineStaging.Reset();
                        PurchaseLineStaging.SetRange(BookingRef_ID, SalesInvLineCurrYear.BookingRef_ID);
                        PurchaseLineStaging.SetRange("No.", SalesInvLineCurrYear."No.");
                        PurchaseLineStaging.SetRange("Line No.", SalesInvLineCurrYear."Line No.");
                        PurchaseLineStaging.SetRange("Voucher No Filter", SalesInvLineCurrYear."Voucher No Filter");
                        if PurchaseLineStaging.FindSet() then
                            repeat
                                Cost += PurchaseLineStaging."Line Amount";
                            until PurchaseLineStaging.Next() = 0;

                        LastDocumentNo := SalesInvLineCurrYear."Document No.";
                    end;

                    TotalCost1 += Cost;
                    GrandTotalCost1 += Cost;
                    TotalSell1 += (Quantity * "Unit Price");
                    GrandTotalSell1 += (Quantity * "Unit Price");

                end;

                trigger OnPreDataItem()
                begin
                    SetFilter(SRVDTFRM, DateFilter1);
                    Clear(LastDocumentNo);
                    if CustomerFilter <> '' then
                        SalesInvLineCurrYear.SetFilter("Sell-to Customer No.", CustomerFilter);
                end;
            }
            dataitem(SalesInvLinePrevYear; "Sales Invoice Line")
            {
                DataItemLink = "Shortcut Dimension 2 Code" = field(Code);
                DataItemTableView = sorting("Document No.", "Line No.")
                                    order(Ascending);

                trigger OnAfterGetRecord()
                var
                    SalesInvoiceLine: Record "Sales Invoice Line";
                    Qty: Decimal;
                    MaxQty: Decimal;
                begin
                    TotalNight2 += NO_OF_NIGHTS;
                    TotalRooms2 += NO_OF_ROOMS;
                    //TotalQty2+=Quantity;
                    /*
                    CLEAR(Cost);
                    StagingTable.RESET;
                    StagingTable.SETRANGE(ENTRY_ID,SalesInvLinePrevYear."Stag Entry_ID");
                    IF StagingTable.FINDFIRST THEN
                      Cost:=StagingTable."Purchase Cost incl all Taxes";
                    */
                    Clear(Cost);
                    /*
                    PurchaseLineStaging.RESET;
                    PurchaseLineStaging.SETRANGE(BookingRef_ID,SalesInvLinePrevYear.BookingRef_ID);
                    PurchaseLineStaging.SETRANGE("No.",SalesInvLinePrevYear."No.");
                    IF PurchaseLineStaging.FINDFIRST THEN
                      Cost:=PurchaseLineStaging."Line Amount";
                    
                    */
                    if LastDocumentNo <> SalesInvLinePrevYear."Document No." then begin
                        SalesInvoiceLine.SetRange("Document No.", SalesInvLinePrevYear."Document No.");
                        if SalesInvoiceLine.FindSet() then
                            repeat
                                Qty := SalesInvoiceLine.Quantity;
                                if Qty > MaxQty then
                                    MaxQty := Qty
                            until SalesInvoiceLine.Next() = 0;
                        TotalQty2 += MaxQty;
                        GrandTotalQty2 += MaxQty;
                        PurchaseLineStaging.Reset();
                        PurchaseLineStaging.SetRange(BookingRef_ID, SalesInvLinePrevYear.BookingRef_ID);
                        PurchaseLineStaging.SetRange("No.", SalesInvLinePrevYear."No.");
                        if PurchaseLineStaging.FindSet() then
                            repeat
                                Cost := PurchaseLineStaging."Line Amount";
                            until PurchaseLineStaging.Next() = 0;
                        LastDocumentNo := SalesInvLinePrevYear."Document No.";
                    end;

                    TotalCost2 += Cost;
                    TotalSell2 += (Quantity * "Unit Price");
                    //GrandTotalQty2+=Quantity;
                    GrandTotalSell2 += (Quantity * "Unit Price");
                    GrandTotalCost2 += Cost;

                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Posting Date", DateFilter2);
                    Clear(LastDocumentNo);
                    if CustomerFilter <> '' then
                        SalesInvLinePrevYear.SetFilter("Sell-to Customer No.", CustomerFilter);
                end;
            }
            dataitem(SalesCrMemoLineCurrYear; "Sales Cr.Memo Line")
            {
                DataItemLink = "Shortcut Dimension 2 Code" = field(Code);
                DataItemTableView = sorting("Document No.", "Line No.")
                                    order(Ascending);

                trigger OnAfterGetRecord()
                var
                    SalesCrMemoLine: Record "Sales Cr.Memo Line";
                    Qty: Decimal;
                    MaxQty: Decimal;
                begin
                    TotalNight1 += NO_OF_NIGHTS;
                    TotalRooms1 += NO_OF_ROOMS;
                    //TotalQty1-=Quantity;
                    /*
                    CLEAR(Cost);
                    StagingTable.RESET;
                    StagingTable.SETRANGE(ENTRY_ID,SalesCrMemoLineCurrYear."Stag Entry_ID");
                    IF StagingTable.FINDFIRST THEN
                      Cost:=StagingTable."Purchase Cost incl all Taxes";
                    */
                    Clear(Cost);
                    PurchaseLineStaging.Reset();
                    PurchaseLineStaging.SetRange(BookingRef_ID, SalesCrMemoLineCurrYear.BookingRef_ID);
                    PurchaseLineStaging.SetRange("No.", SalesInvLineCurrYear."No.");
                    if PurchaseLineStaging.FindFirst() then
                        Cost := PurchaseLineStaging."Line Amount";

                    if LastDocumentNo <> SalesCrMemoLineCurrYear."Document No." then begin
                        SalesCrMemoLine.SetRange("Document No.", SalesCrMemoLineCurrYear."Document No.");
                        if SalesCrMemoLine.FindSet() then
                            repeat
                                Qty := SalesCrMemoLine.Quantity;
                                if Qty > MaxQty then
                                    MaxQty := Qty
                            until SalesCrMemoLine.Next() = 0;
                        TotalQty1 -= MaxQty;
                        GrandTotalQty1 -= MaxQty;
                        LastDocumentNo := SalesCrMemoLineCurrYear."Document No.";
                    end;

                    TotalCost1 -= Cost;
                    TotalSell1 -= (Quantity * "Unit Price");
                    //GrandTotalQty1-=Quantity;
                    GrandTotalSell1 -= (Quantity * "Unit Price");
                    GrandTotalCost1 -= Cost;

                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Posting Date", DateFilter1);
                    Clear(LastDocumentNo);
                    if CustomerFilter <> '' then
                        SalesCrMemoLineCurrYear.SetFilter("Sell-to Customer No.", CustomerFilter);
                end;
            }
            dataitem(SalesCrMemoLinePrevYear; "Sales Cr.Memo Line")
            {
                DataItemLink = "Shortcut Dimension 2 Code" = field(Code);
                DataItemTableView = sorting("Document No.", "Line No.")
                                    order(Ascending);

                trigger OnAfterGetRecord()
                var
                    SalesCrMemoLine: Record "Sales Cr.Memo Line";
                    Qty: Decimal;
                    MaxQty: Decimal;
                begin
                    TotalNight2 += NO_OF_NIGHTS;
                    TotalRooms2 += NO_OF_ROOMS;
                    //TotalQty2-=Quantity;
                    /*
                    CLEAR(Cost);
                    StagingTable.RESET;
                    StagingTable.SETRANGE(ENTRY_ID,SalesCrMemoLinePrevYear."Stag Entry_ID");
                    IF StagingTable.FINDFIRST THEN
                      Cost:=StagingTable."Purchase Cost incl all Taxes";
                    */

                    Clear(Cost);
                    PurchaseLineStaging.Reset();
                    PurchaseLineStaging.SetRange(BookingRef_ID, SalesCrMemoLinePrevYear.BookingRef_ID);
                    PurchaseLineStaging.SetRange("No.", SalesInvLineCurrYear."No.");
                    if PurchaseLineStaging.FindFirst() then
                        Cost := PurchaseLineStaging."Line Amount";

                    if LastDocumentNo <> SalesCrMemoLinePrevYear."Document No." then begin
                        SalesCrMemoLine.SetRange("Document No.", SalesCrMemoLinePrevYear."Document No.");
                        if SalesCrMemoLine.FindSet() then
                            repeat
                                Qty := SalesCrMemoLine.Quantity;
                                if Qty > MaxQty then
                                    MaxQty := Qty
                            until SalesCrMemoLine.Next() = 0;
                        TotalQty2 -= MaxQty;
                        GrandTotalQty2 -= MaxQty;
                        LastDocumentNo := SalesCrMemoLinePrevYear."Document No.";
                    end;

                    TotalCost2 -= Cost;
                    TotalSell2 -= (Quantity * "Unit Price");
                    //GrandTotalQty2-=Quantity;
                    GrandTotalSell2 -= (Quantity * "Unit Price");
                    GrandTotalCost2 -= Cost;

                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Posting Date", DateFilter2);
                    Clear(LastDocumentNo);
                    if CustomerFilter <> '' then
                        SalesCrMemoLinePrevYear.SetFilter("Sell-to Customer No.", CustomerFilter);
                end;
            }
            dataitem(Integer; Integer)
            {
                DataItemTableView = sorting(Number)
                                    order(Ascending);
                column(TotalQty1; TotalQty1)
                {
                }
                column(TotalCost1; TotalCost1)
                {
                }
                column(TotalSell1; TotalSell1)
                {
                }
                column(TotalQty2; TotalQty2)
                {
                }
                column(TotalCost2; TotalCost2)
                {
                }
                column(TotalSell2; TotalSell2)
                {
                }
                column(TotalMargin1; TotalMargin1)
                {
                }
                column(TotalMargin2; TotalMargin2)
                {
                }
                column(TotalMarkup1; TotalMarkup1)
                {
                }
                column(TotalMarkup2; TotalMarkup2)
                {
                }
                column(GrandTotalQty1; GrandTotalQty1)
                {
                }
                column(GrandTotalQty2; GrandTotalQty2)
                {
                }
                column(GrandTotalSell1; GrandTotalSell1)
                {
                }
                column(GrandTotalSell2; GrandTotalSell2)
                {
                }
                column(GrandTotalCost1; GrandTotalCost1)
                {
                }
                column(GrandTotalCost2; GrandTotalCost2)
                {
                }
                column(TotalRooms1; TotalRooms1)
                {
                }
                column(TotalRooms2; TotalRooms2)
                {
                }
                column(TotalNight1; TotalNight1)
                {
                }
                column(TotalNight2; TotalNight2)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if TotalSell1 <> 0 then
                        TotalMargin1 := (TotalSell1 - TotalCost1) / TotalSell1 * 100;
                    if TotalSell2 <> 0 then
                        TotalMargin2 := (TotalSell2 - TotalCost2) / TotalSell2 * 100;
                    if TotalCost1 <> 0 then
                        TotalMarkup1 := (TotalSell1 - TotalCost1) / TotalCost1 * 100;
                    if TotalCost2 <> 0 then
                        TotalMarkup2 := (TotalSell2 - TotalCost2) / TotalCost2 * 100;
                end;

                trigger OnPreDataItem()
                begin
                    Integer.SetRange(Number, 1);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(TotalQty1);
                Clear(TotalQty2);
                Clear(TotalCost1);
                Clear(TotalCost2);
                Clear(TotalSell1);
                Clear(TotalSell2);
                Clear(TotalMargin1);
                Clear(TotalMargin2);
                Clear(TotalMarkup1);
                Clear(TotalMarkup2);
                Clear(TotalRooms1);
                Clear(TotalRooms2);
                Clear(TotalNight1);
                Clear(TotalNight2);
            end;

            trigger OnPreDataItem()
            begin
                DateFilter1 := Format(StartDate) + '..' + Format(EndDate);
                DateFilter2 := Format(CalcDate('<-1Y>', StartDate)) + '..' + Format(CalcDate('<-1Y>', EndDate));
                Clear(GrandTotalQty1);
                Clear(GrandTotalQty2);
                Clear(GrandTotalSell1);
                Clear(GrandTotalSell2);
                Clear(GrandTotalCost1);
                Clear(GrandTotalCost2);
                if DepartmentFilter <> '' then
                    "Dimension Value".SetFilter(Code, DepartmentFilter);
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

                    trigger OnValidate()
                    begin
                        if (CalcDate('<1Y>', StartDate)) < EndDate then
                            Error(GrtrThenYearErr);
                    end;
                }
                field("Customer No."; CustomerFilter)
                {
                    Caption = 'Customer No.';
                    TableRelation = Customer;
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CustomerFilter field.';
                }
                field("Department "; DepartmentFilter)
                {
                    Caption = 'Department';
                    ApplicationArea = all;
                    TableRelation = "Dimension Value".Code where("Dimension Code" = filter('DEPARTMENT'));
                    ToolTip = 'Specifies the value of the DepartmentFilter field.';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
        TitalCaption = 'Booking Development Report';
        DepCaption = 'Department';
        ThisYrCpation = 'This Year';
        LastYrCaption = 'Last Year';
        PaxCaption = 'Pax';
        CostCaption = 'Cost';
        SellCapton = 'Sell';
        RmntsCaption = 'rm/nts';
        MarginCaption = 'Margin %';
        MarkupCaption = 'Markup %';
        TotalCaption = 'Total';
        TravelDtCaption = 'Traveling Date Between :';
        CurrCaption = 'Currency = AED';
        AndCaption = 'AND';
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get();
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        StagingTable: Record "Staging Table";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        TotalCost1: Decimal;
        TotalSell1: Decimal;
        TotalQty1: Decimal;
        TotalCost2: Decimal;
        TotalSell2: Decimal;
        TotalQty2: Decimal;
        StartDate: Date;
        EndDate: Date;
        GrtrThenYearErr: Label 'Period between Start date and End date should not be greater then a year.';
        DateFilter1: Text;
        DateFilter2: Text;
        TotalMargin1: Decimal;
        TotalMargin2: Decimal;
        TotalMarkup1: Decimal;
        TotalMarkup2: Decimal;
        GrandTotalQty1: Decimal;
        GrandTotalQty2: Decimal;
        GrandTotalSell1: Decimal;
        GrandTotalSell2: Decimal;
        GrandTotalCost1: Decimal;
        GrandTotalCost2: Decimal;
        TotalRooms1: Decimal;
        TotalRooms2: Decimal;
        TotalNight1: Decimal;
        TotalNight2: Decimal;
        Cost: Decimal;
        CustomerFilter: Code[20];
        DepartmentFilter: Code[20];
        LastDocumentNo: Code[20];
        LastBookRef: Code[20];
}