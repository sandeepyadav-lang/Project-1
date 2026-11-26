page 50132 "Voucher Details"
{
    UsageCategory = Lists;
    Editable = false;
    ApplicationArea = All;
    PageType = CardPart;
    SourceTable = "Tour window Transaction";
    SourceTableView = where("Document Type" = filter(Voucher));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Supplier; Rec.Supplier)
                {
                    Caption = 'Supplier';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Supplier field.';
                }
                field("Document Type"; Rec.Tran_Type)
                {
                    Caption = 'Tran_Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tran_Type field.';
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
                field(Voucher; Rec.Voucher)
                {
                    Caption = 'Voucher';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher field.';
                }
                field(Cost; Rec.Cost)
                {
                    Caption = 'Cost';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost field.';
                }
                field(Outstanding; Rec.Outstanding)
                {
                    Caption = 'Outstanding';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outstanding field.';
                }
                field(Vouchered; Rec.Vouchered)
                {
                    Caption = 'Vouchered';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vouchered field.';
                }
                field("Under/Over"; Rec."Under/Over")
                {
                    Caption = 'Under/Over';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Under/Over field.';
                }
                field(Invoice; Rec.Invoice)
                {
                    Caption = 'Invoice';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Invoice field.';
                }
                field("Customize PO No."; Rec."Customize PO No.")
                {
                    Caption = 'Customize PO No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customize PO No. field.';
                }
                field("Customize PO Line No."; Rec."Customize PO Line No.")
                {
                    Caption = 'Customize PO Line No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customize PO Line No. field.';
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Amount field.';
                }
                field("Cost Amoun Incl.VAT"; Rec."Cost Amoun Incl.VAT")
                {
                    Caption = 'Cost Amoun Incl.VAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost Amoun Incl.VAT field.';
                }
                field("Voucher Status"; Rec."Voucher Status")
                {
                    Caption = 'Voucher Status';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher Status field.';
                }
                field("VAT Amount Linked"; Rec."VAT Amount Linked")
                {
                    Caption = 'VAT Amount Linked';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Amount Linked field.';
                }
                field("Remaining Amount not Invoiced"; Rec."Remaining Amount not Invoiced")
                {
                    Caption = 'Remaining Amount not Invoiced';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remaining Amount not Invoiced field.';
                }
                field("Total Voucher"; Rec."Total Voucher")
                {
                    Caption = 'Total Voucher';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Voucher field.';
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
                        PurchCrMemoHdr.Reset();
                        PurchCrMemoHdr.SetRange("Voucher No Filter", Rec.Voucher);
                        if PurchCrMemoHdr.FindSet() then
                            Page.RunModal(Page::"Posted Purchase Invoices", PurchCrMemoHdr);

                        PurchaseLineStaging.Reset();
                        PurchaseLineStaging.SetRange("Voucher No Filter", Rec.Voucher);
                        PurchaseLineStaging.SetRange("Document Type", Rec.DocType);
                        if PurchaseLineStaging.FindSet() then
                            Page.RunModal(50012, PurchaseLineStaging);
                    end;
                }
            }
        }
    }
    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
}