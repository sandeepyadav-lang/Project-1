page 50130 "AR Details"
{
    UsageCategory = Lists;
    Editable = false;
    // To Resolve Warring - DD
    // PageType = List;
    PageType = CardPart;
    ApplicationArea = All;
    SourceTable = "Tour window Transaction";
    SourceTableView = where("Document Type" = filter('Sales|Applied Credit Memo-AR'));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Agent; Rec.Agent)
                {
                    Caption = 'Agent';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent field.';
                }
                field(Date; Rec.Date)
                {
                    Caption = 'Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.';
                }
                field(Reference; Rec.Reference)
                {
                    Caption = 'Reference';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reference field.';
                }
                field(Apply; Rec.Apply)
                {
                    Caption = 'Apply';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Apply field.';
                }
                field(Tran_Type; Rec.Tran_Type)
                {
                    Caption = 'Tran_Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tran_Type field.';
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    Caption = 'Payment Method Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Method Code field.';
                }
                field(Currency; Rec.Currency)
                {
                    Caption = 'Currency';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency field.';
                }
                field(Trans_Amount; Rec.Trans_Amount)
                {
                    Caption = 'Trans_Amount';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trans_Amount field.';
                }
                field("Trans Amount Incl VAT"; Rec."Trans Amount Incl VAT")
                {
                    Caption = 'Trans Amount Incl VAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trans Amount Incl VAT field.';
                }
                field("Total AR"; Rec."Total AR")
                {
                    Caption = 'Total AR';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total AR field.';
                }
                field(Audit; Rec.Audit)
                {
                    Caption = 'Audit';
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                    ToolTip = 'Specifies the value of the Audit field.';

                    trigger OnDrillDown()
                    begin
                        SalesInvoiceHeader.Reset();
                        SalesInvoiceHeader.SetRange("No.", Rec.Reference);
                        if SalesInvoiceHeader.FindSet() then
                            Page.RunModal(Page::"Posted Sales Invoice", SalesInvoiceHeader);

                        DetailedCustLedgEntry.Reset();
                        DetailedCustLedgEntry.SetRange("Entry No.", Rec."Entry No.");
                        if DetailedCustLedgEntry.FindSet() then
                            Page.RunModal(Page::"Detailed Cust. Ledg. Entries", DetailedCustLedgEntry);

                        SalesCrMemoHeader.Reset();
                        SalesCrMemoHeader.SetRange("No.", Rec.Reference);
                        if SalesCrMemoHeader.FindSet() then
                            Page.RunModal(Page::"Posted Sales Credit Memo", SalesCrMemoHeader);
                    end;
                }
                field("User Name"; Rec."User Name")
                {
                    Caption = 'User Name';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Name field.';
                }
            }
        }
    }
    var
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SalesInvoiceHeader: Record "Sales Invoice Header";
}