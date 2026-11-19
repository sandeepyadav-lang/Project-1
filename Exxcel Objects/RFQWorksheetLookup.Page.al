page 50256 "Exxel RFQ Worksheet Lookup"
{
    Caption = 'Comparison Worksheets';
    PageType = List;
    SourceTable = RFQComparisionWorksheetHeader;
    SourceTableView = sorting("RFQ No.", "Option Code");
    ApplicationArea = All;
    UsageCategory = None;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Worksheets)
            {
                field(RFQNo; Rec."RFQ No.")
                {
                    ApplicationArea = All;
                }
                field(OptionCode; Rec."Option Code")
                {
                    ApplicationArea = All;
                }
                field(OptionDescription; Rec."Option Description")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(ContractPeriod; Rec."Contract Period")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    procedure GetSelectedWorksheets(var SelectedWorksheets: Record RFQComparisionWorksheetHeader)
    begin
        CurrPage.SetSelectionFilter(SelectedWorksheets);
    end;
}
