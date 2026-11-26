report 50106 "Tour Summary"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/TourSummary.rdl';

    dataset
    {
        dataitem("Item Ledger Entry"; "Item Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.")
                                order(Ascending)
                                where("Entry Type" = const(Sale),
                                      "Document Type" = filter('Sales Shipment|Sales Credit Memo'));
            column(DocumentNo_ItemLedgerEntry; "Document No.")
            {
            }
            column(PostingDate_ItemLedgerEntry; "Posting Date")
            {
            }
            column(GlobalDimension1Code_ItemLedgerEntry; "Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_ItemLedgerEntry; "Global Dimension 2 Code")
            {
            }
            column(RefDimension; RefDimension)
            {
            }
            column(SellToCustomer_SalesShipmentHeader; SalesShipmentHeader."Sell-to Customer No.")
            {
            }
            column(Name_SalespersonPurchaser; SalespersonPurchaser.Name)
            {
            }
            column(DocumentType_ItemLedgerEntry; "Document Type")
            {
            }
            column(BranchName; BranchName)
            {
            }
            column(DeptName; DeptName)
            {
            }
            dataitem("Item Application Entry"; "Item Application Entry")
            {
                DataItemLink = "Item Ledger Entry No." = field("Entry No.");
                DataItemTableView = sorting("Entry No.")
                                    order(Ascending);
                dataitem("Item Ledger Entry1"; "Item Ledger Entry")
                {
                    DataItemLink = "Entry No." = field("Inbound Item Entry No.");
                    DataItemTableView = sorting("Entry No.")
                                        order(Ascending);
                }
            }

            trigger OnAfterGetRecord()
            begin
                if "Item Ledger Entry"."Document Type" = "Item Ledger Entry"."Document Type"::"Sales Shipment" then begin
                    if SalesShipmentHeader.Get("Item Ledger Entry"."Document No.") then begin
                        CustomerNo := SalesShipmentHeader."Sell-to Customer No.";
                        CustomerNAme := SalesShipmentHeader."Sell-to Customer Name";
                        if SalespersonPurchaser.Get(SalesShipmentHeader."Salesperson Code") then
                            SalesPersonName := SalespersonPurchaser.Name;
                    end;
                end else
                    if SalesCrMemoHeader.Get("Item Ledger Entry"."Document No.") then;
                DimensionSetEntry.Reset();
                DimensionSetEntry.SetRange("Dimension Code", GeneralLedgerSetup."Booking ID");
                if DimensionSetEntry.FindFirst() then
                    if DimensionValue.Get(DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code") then
                        RefDimension := DimensionValue.Name;

                DimensionSetEntry.Reset();
                DimensionSetEntry.SetRange("Dimension Code", GeneralLedgerSetup."Branch Code");
                if DimensionSetEntry.FindFirst() then
                    if DimensionValue.Get(DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code") then
                        BranchName := DimensionValue.Name;

                DimensionSetEntry.Reset();
                DimensionSetEntry.SetRange("Dimension Code", GeneralLedgerSetup."Department Code");
                if DimensionSetEntry.FindFirst() then
                    if DimensionValue.Get(DimensionSetEntry."Dimension Code", DimensionSetEntry."Dimension Value Code") then
                        DeptName := DimensionValue.Name;
            end;

            trigger OnPreDataItem()
            begin
                GeneralLedgerSetup.Get();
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
        TravelDate_Lbl = 'Travel Date';
        Name_Lbl = 'Name';
        BranchCode_Lbl = 'Branch Code';
        Department_Lbl = 'Department';
        Ref_Lbl = 'Ref';
        AgentCode_Lbl = 'Agent Code';
        Consultant_Lbl = 'Consultant';
        Status_Lbl = 'Status';
        Description_Lbl = 'Description';
        BranchName_Lbl = 'Branch Name';
        DeptName_Lbl = 'Department Name';
        AgentName_Lbl = 'Agent Name';
        BookingValue_Lbl = 'Booking Value';
        TotalSales_Lbl = 'Total Sales';
        BookingCosts_Lbl = 'Booking Costs';
        BookingMargin_Lbl = 'Booking Margin';
        BookingMarginPC_Lbl = 'Booking Margin PC';
        Vouchered_Lbl = 'Vouchered';
        Actual_Lbl = 'Actual';
        TotalCurrentCost_Lbl = 'Total Current Cost';
        CurrentMargin_Lbl = 'Current Margin';
        CurrentMarginPC_Lbl = 'Current Margin PC';
        AdultPAX_Lbl = 'Adult PAX';
        CHIN_Lbl = 'CH+IN';
        TotalPAX_Lbl = 'Total PAX';
        ProfitPP_Lbl = 'Profit PP';
        Received_Lbl = 'Received';
        Paid_Lbl = 'Paid';
        BalanceCash_Lbl = 'Balance Cash';
        Period_Lbl = 'Period';
        BaseDivRate_Lbl = 'Base Div. Rate';
        BaseMutRate_Lbl = 'Base Mut. Rate';
        AgentTax_Lbl = 'Agent Tax';
        CostTax_Lbl = 'Cost Tax';
        VoucheredTax_Lbl = 'Vouchered Tax';
    }

    var
        DimensionSetEntry: Record "Dimension Set Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        DimensionValue: Record "Dimension Value";
        SalesShipmentHeader: Record "Sales Shipment Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        ReportHeader_Lbl: Label 'Tour Financial Summary';
        TravelDate_Lbl: Label 'Travel Date';
        Name_Lbl: Label 'Name';
        BranchCode_Lbl: Label 'Branch Code';
        Department_Lbl: Label 'Department';
        Ref_Lbl: Label 'Ref';
        AgentCode_Lbl: Label 'Agent Code';
        Consultant_Lbl: Label 'Consultant';
        Status_Lbl: Label 'Status';
        Description_Lbl: Label 'Description';
        BranchName_Lbl: Label 'Branch Name';
        DeptName_Lbl: Label 'Dept Name';
        AgentName_Lbl: Label 'Agent Name';
        BookingValue_Lbl: Label 'Booking Value';
        TotalSales_Lbl: Label 'Total Sales';
        BookingCosts_Lbl: Label 'Booking Costs';
        BookingMargin_Lbl: Label 'Booking Margin';
        BookingMarginPC_Lbl: Label 'Booking Margin PC';
        Vouchered_Lbl: Label 'Vouchered';
        Actual_Lbl: Label 'Actual';
        TotalCurrentCost_Lbl: Label 'Total Current Cost';
        CurrentMargin_Lbl: Label 'Current Margin';
        CurrentMarginPC_Lbl: Label 'Current Margin PC';
        AdultPAX_Lbl: Label 'Adult PAX';
        Chn_Lbl: Label 'CH + IN';
        TotalPAX_Lbl: Label 'Total PAX';
        ProfitPP_Lbl: Label 'Profit PP';
        Received_Lbl: Label 'Received';
        Paid_Lbl: Label 'Paid';
        BalanceCash_Lbl: Label 'Balance Cash';
        Period_Lbl: Label 'Period';
        BaseDivRate_Lbl: Label 'Base Div Rate';
        BaseMutRate_Lbl: Label 'Base Mut Rate';
        AgentTax_Lbl: Label 'Agent Tax';
        CostTax_Lbl: Label 'Cost Tax';
        VoucheredTax_Lbl: Label 'Vouchered Tax';
        CustomerNo: Text;
        CustomerNAme: Text;
        RefDimension: Text;
        BranchName: Text;
        DeptName: Text;
        SalesPersonName: Text;
        DocumentType: Text;
}