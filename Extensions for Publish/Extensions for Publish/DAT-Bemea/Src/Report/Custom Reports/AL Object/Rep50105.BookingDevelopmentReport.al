report 50105 "Booking Development Report"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/BookingDevelopmentReport.rdl';

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number)
                                order(Ascending)
                                where(Number = const(1));
            MaxIteration = 1;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Selection)
                {
                    field("Start Date"; StartDate)
                    {
                        Caption = 'Start Date';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the StartDate field.';

                        trigger OnValidate()
                        begin
                            if EndDate <> 0D then
                                if StartDate > EndDate then
                                    Error(DateErr);
                        end;
                    }
                    field("End Date"; EndDate)
                    {
                        Caption = 'End Date';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the EndDate field.';

                        trigger OnValidate()
                        begin
                            if StartDate <> 0D then
                                if EndDate < StartDate then
                                    Error(DateErr);
                        end;
                    }
                    field(Dimension; DimensionFilter)
                    {
                        Caption = 'Dimension';
                        ApplicationArea = all;
                        TableRelation = "Dimension Value".Code where("Dimension Code" = const('BOOKING'));
                        ToolTip = 'Specifies the value of the DimensionFilter field.';
                    }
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
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoHeader: Record "Sales Cr.Memo Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        StartDate: Date;
        EndDate: Date;
        DimensionFilter: Code[20];
        DateErr: Label 'Entered Date is invalid. Please Enter Proper Date.';
}