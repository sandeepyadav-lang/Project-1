report 50109 "Product Anaysis"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/ProductAnaysis.rdl';

    dataset
    {
        dataitem("Sales Invoice Line"; "Sales Invoice Line")
        {
            DataItemTableView = where(Type = filter(Item));
            column(ItemCategoryCode; Item."No.")
            {
            }
            column(LocationCode; "Sales Invoice Line"."Location Code")
            {
            }
            column(Description; "Sales Invoice Line".Description)
            {
            }
            column(PostingDate; Format("Sales Invoice Line"."Check In Date"))
            {
            }
            column(TravelDate; Format("Sales Invoice Line".SRVDTFRM))
            {
            }
            column(PaxName; SalesInvoiceHeader."Pax Name")
            {
            }
            column(BranchDim; BranchDim)
            {
            }
            column(DepDim; DepDim)
            {
            }
            column(AgentCode; SalesInvoiceHeader."Sell-to Customer No.")
            {
            }
            column(VoucherDim; "Sales Invoice Line"."Voucher No Filter")
            {
            }
            column(CurrCode; SalesInvoiceHeader."Currency Code")
            {
            }
            column(BookRefDim; BookRefDim)
            {
            }
            column(CustName; SalesInvoiceHeader."Sell-to Customer Name")
            {
            }
            column(VendorName; VendorName)
            {
            }
            column(PaxCnt; "Sales Invoice Line".PAXCNT)
            {
            }
            column(Child; "Sales Invoice Line".NO_OF_CHILD)
            {
            }
            column(Infants; "Sales Invoice Line".NO_OF_INFANT)
            {
            }
            column(ScuQty; "Sales Invoice Line".Quantity)
            {
            }
            column(TotalQty; "Sales Invoice Line".Quantity)
            {
            }
            column(Rooms; "Sales Invoice Line".NO_OF_ROOMS)
            {
            }
            column(Nights; "Sales Invoice Line".NO_OF_NIGHTS)
            {
            }
            column(VatAmtCost; VatAmtCost)
            {
            }
            column(Agent; "Sales Invoice Line"."Line Amount")
            {
            }
            column(VatAmount; "Sales Invoice Line"."Amount Including VAT" - "Sales Invoice Line".Amount)
            {
            }
            column(Retail; ("Line Amount" + ("Amount Including VAT" - Amount)))
            {
            }
            column(MinProfit; Item."Minimum Profit")
            {
            }
            column(MaxProfit; Item."Maximum Profit")
            {
            }
            column(CustPriceGrp; SalesInvoiceHeader."Customer Price Group")
            {
            }
            column(Profit; Profit)
            {
            }
            column(ProfitPer; ProfitPer)
            {
            }
            column(Remarks; Remarks)
            {
            }
            column(VendorNo; VendorNo)
            {
            }
            column(UnitCost; Cost)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Clear(BranchDim);
                Clear(DepDim);
                Clear(VoucherDim);
                Clear(BookRefDim);
                Clear(Profit);
                Clear(ProfitPer);


                if "Sales Invoice Line".Type = "Sales Invoice Line".Type::Item then
                    if Item.Get("Sales Invoice Line"."No.") then
                        if Vendor.Get(Item."Vendor No.") then;


                if SalesInvoiceHeader.Get("Sales Invoice Line"."Document No.") then;
                DimensionSetEntry.Reset();
                if DimensionSetEntry.Get(SalesInvoiceHeader."Dimension Set ID", 'BRANCH') then
                    BranchDim := DimensionSetEntry."Dimension Value Code";
                DimensionSetEntry.Reset();
                if DimensionSetEntry.Get(SalesInvoiceHeader."Dimension Set ID", 'DEPARTMENT') then
                    DepDim := DimensionSetEntry."Dimension Value Code";
                DimensionSetEntry.Reset();
                if DimensionSetEntry.Get(SalesInvoiceHeader."Dimension Set ID", 'VOUCHER') then
                    VoucherDim := DimensionSetEntry."Dimension Value Code";
                DimensionSetEntry.Reset();
                if DimensionSetEntry.Get(SalesInvoiceHeader."Dimension Set ID", 'BOOKINGREF') then
                    BookRefDim := DimensionSetEntry."Dimension Value Code";

                Clear(VendorNo);
                Clear(VendorName);
                Clear(Cost);
                Clear(VatAmtCost);
                PurchaseLineStaging.Reset();
                PurchaseLineStaging.SetRange(BookingRef_ID, BookingRef_ID);
                PurchaseLineStaging.SetRange("No.", "Sales Invoice Line"."No.");
                // PurchaseLineStaging.SETRANGE("Voucher No Filter","Sales Invoice Line"."Voucher No Filter");
                PurchaseLineStaging.SetRange("Line No.", "Sales Invoice Line"."Line No.");
                if PurchaseLineStaging.FindFirst() then begin
                    IF PurchaseHeaderStaging.GET(PurchaseLineStaging."Document Type", PurchaseLineStaging."Document No.") then begin
                        VendorNo := PurchaseHeaderStaging."Buy-from Vendor No.";
                        VendorName := PurchaseHeaderStaging."Buy-from Vendor Name";
                    end;
                    Cost := PurchaseLineStaging."Line Amount";
                    VatAmtCost := PurchaseLineStaging."Customised Tax Amount";
                end;

                Profit := "Sales Invoice Line"."Line Amount" - Cost;
                ProfitPer := 0;
                if "Sales Invoice Line"."Line Amount" <> 0 then
                    ProfitPer := (Profit / "Sales Invoice Line"."Line Amount") * 100;

                Clear(Remarks);
                if Profit > Item."Maximum Profit" then
                    Remarks := 'Above'
                ELSE
                    if Profit < Item."Minimum Profit" then
                        Remarks := 'Minimum'
                    else
                        if (Profit <= Item."Maximum Profit") and (Profit >= Item."Minimum Profit") then
                            Remarks := 'Equal';
            end;

            trigger OnPreDataItem()
            begin
                "Sales Invoice Line".SetFilter(SRVDTFRM, '%1..%2', StartDate, EndDate);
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

        actions
        {
        }
    }

    labels
    {
    }

    var
        Item: Record Item;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        DimensionSetEntry: Record "Dimension Set Entry";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        StagingTable: Record "Staging Table";
        Vendor: Record Vendor;
        BranchDim: Text;
        DepDim: Text;
        VoucherDim: Text;
        BookRefDim: Text;
        Profit: Decimal;
        ProfitPer: Decimal;
        StartDate: Date;
        EndDate: Date;
        Remarks: Text;
        VendorNo: Code[20];
        VendorName: Text;
        Cost: Decimal;
        VatAmtCost: Decimal;
}