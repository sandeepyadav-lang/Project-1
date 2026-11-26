page 50131 "AP Details"
{
    UsageCategory = Lists;
    ApplicationArea = All;
    Editable = false;
    // To Resolve Warring - DD
    // PageType = List;
    PageType = CardPart;
    SourceTable = "Tour window Transaction";
    SourceTableView = where("Document Type" = filter(Purchase));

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
                field(Date; Rec.Date)
                {
                    Caption = 'Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Date field.';
                }
                field(Voucher; Rec.Voucher)
                {
                    Caption = 'Voucher';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher field.';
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
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    Caption = 'Payment Method Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payment Method Code field.';
                }
                field(Tran_Type; Rec.Tran_Type)
                {
                    Caption = 'Tran_Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tran_Type field.';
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
                field("VAT Amount Linked"; Rec."VAT Amount Linked")
                {
                    Caption = 'VAT Amount Linked';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Amount Linked field.';
                }
                field("Trans Amount Incl VAT"; Rec."Trans Amount Incl VAT")
                {
                    Caption = 'Trans Amount Incl VAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trans Amount Incl VAT field.';
                }
                field("Voucher Status"; Rec."Voucher Status")
                {
                    Caption = 'Voucher Status';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher Status field.';
                }
                field("Total AP"; Rec."Total AP")
                {
                    Caption = 'Total AP';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total AP field.';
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
                        PurchInvHeader.Reset();
                        PurchInvHeader.SetRange("No.", Rec.Reference);
                        if PurchInvHeader.FindSet() then
                            Page.RunModal(Page::"Posted Purchase Invoice", PurchInvHeader);

                        DetailedVendorLedgEntry.Reset();
                        DetailedVendorLedgEntry.SetRange("Entry No.", Rec."Entry No.");
                        if DetailedVendorLedgEntry.FindSet() then
                            Page.RunModal(Page::"Detailed Vend. Entries Preview", DetailedVendorLedgEntry);

                        PurchCrMemoHdr.Reset();
                        PurchCrMemoHdr.SetRange("No.", Rec.Reference);
                        if PurchCrMemoHdr.FindSet() then
                            Page.RunModal(Page::"Posted Purchase Credit Memo", PurchCrMemoHdr);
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
        PurchInvHeader: Record "Purch. Inv. Header";
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
}