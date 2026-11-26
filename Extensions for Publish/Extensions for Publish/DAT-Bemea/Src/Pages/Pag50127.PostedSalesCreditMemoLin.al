page 50127 "Posted Sales Credit Memo - Lin"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "Sales Cr.Memo Line";

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(Type; Rec.Type)
                {
                    Caption = 'Type';
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies the line type.';
                }
                field(FilteredTypeField; Rec.FormatType())
                {
                    Caption = 'Type';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the type of transaction that was posted with the line.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Item Type"; Rec."No.")
                {
                    Caption = 'Item Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Cross-Reference No."; Rec."Item Reference No.")
                {
                    Caption = 'Cross-Reference No.';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the cross-referenced item number. If you enter a cross reference between yours and your vendor''s or customer''s item number, then this number will override the standard item number when you enter the cross-reference number on a sales or purchase document.';
                }
                field("IC Partner Code"; Rec."IC Partner Code")
                {
                    Caption = 'IC Partner Code';
                    ApplicationArea = Intercompany;
                    Visible = false;
                    ToolTip = 'Specifies the code of the intercompany partner that the transaction is related to if the entry was created from an intercompany transaction.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies the variant of the item on the line.';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the name of the item or general ledger account, or some descriptive text.';
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    Caption = 'Return Reason Code';
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies the code explaining why the item was returned.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the number of units of the item specified on the line.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies the name of the item or resource''s unit of measure, such as piece or hour.';
                }
                field("Tax Group Code"; Rec."Tax Group Code")
                {
                    Caption = 'Tax Group Code';
                    ToolTip = 'Specifies the value of the Tax Group Code field.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Caption = 'Unit Cost (LCY)';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the cost, in LCY, of one unit of the item or resource on the line.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the price of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    ToolTip = 'Specifies the value of the VAT Bus. Posting Group field.';
                }

                field("Line Amount"; Rec."Line Amount")
                {
                    Caption = 'Line Amount';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the net amount, excluding any invoice discount amount, that must be paid for products on the line.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                    ToolTip = 'Specifies the value of the VAT Prod. Posting Group field.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    Caption = 'VAT %';
                    ApplicationArea = all;
                }

                field(VAR_VATDifference; VAR_VATDifference)
                {
                    Caption = 'VAT Difference';
                    ToolTip = 'Specifies the value of the VAT Difference field.';
                }
                field(VAR_VAT_Amount; VAR_VAT_Amount)
                {
                    Caption = 'VAT Amount';
                    ApplicationArea = all;
                }
                // field(VAT_Difference; Rec.VAT_Difference)
                // {
                //     Caption = 'VAT Difference';
                //     ToolTip = 'Specifies the value of the VAT Difference field.';
                // }
                // field("VAT Amount"; Rec."VAT Amount")
                // {
                //     Caption = 'VAT Amount';
                //     ApplicationArea = all;
                // }
                field(Amount_Including_VAT; Rec.Amount_Including_VAT)
                {
                    Caption = 'Amount Including VAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount Including VAT field.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    Caption = 'Line Discount %';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                }
                field("Tax Area Code"; Rec."Tax Area Code")
                {
                    Caption = 'Tax Area Code';
                    ToolTip = 'Specifies the value of the Tax Area Code field.';
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    Caption = 'Line Discount Amount';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the discount amount that is granted for the item on the line.';
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    Caption = 'VAT Base Amount';
                    ToolTip = 'Specifies the value of the VAT Base Amount field.';
                }
                field("Stag Entry_ID"; Rec."Stag Entry_ID")
                {
                    Caption = 'Stag Entry_ID';
                    ToolTip = 'Specifies the value of the Stag Entry_ID field.';
                }
                field(BookingRef_ID; Rec.BookingRef_ID)
                {
                    Caption = 'BookingRef_ID';
                    ToolTip = 'Specifies the value of the BookingRef_ID field.';
                }
                field(TRX_Date; Rec.TRX_Date)
                {
                    Caption = 'TRX_Date';
                    ToolTip = 'Specifies the value of the TRX_Date field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    Caption = 'Voucher No Filter';
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field("Agent Reference"; Rec."Agent Reference")
                {
                    Caption = 'Agent Reference';
                    ToolTip = 'Specifies the value of the Agent Reference field.';
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    Caption = 'Allow Invoice Disc.';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies whether the credit memo line could have included a possible invoice discount calculation.';
                }
                field("Job No."; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies the number of the related job.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.';
                }
                field("Appl.-from Item Entry"; Rec."Appl.-from Item Entry")
                {
                    Caption = 'Appl.-from Item Entry';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the number of the item ledger entry that the document or journal line is applied from.';
                }
                field("Appl.-to Item Entry"; Rec."Appl.-to Item Entry")
                {
                    Caption = 'Appl.-to Item Entry';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the number of the item ledger entry that the document or journal line is applied to.';
                }
                field("Deferral Code"; Rec."Deferral Code")
                {
                    Caption = 'Deferral Code';
                    ApplicationArea = Suite;
                    ToolTip = 'Specifies the deferral template that governs how revenue earned with this sales document is deferred to the different accounting periods when the good or service was delivered.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ApplicationArea = Suite;
                    Visible = false;
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ApplicationArea = Suite;
                    Visible = false;
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        UpdateAmounts(Rec);
    end;

    var
        VAR_VATDifference: Decimal;
        VAR_VAT_Amount: Decimal;

    procedure UpdateAmounts(SalesCrMemoLine: Record "Sales Cr.Memo Line")
    var
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
    begin
        SalesCrMemoHeader.Reset();
        SalesCrMemoHeader.SetRange("No.", SalesCrMemoLine."Document No.");
        if SalesCrMemoHeader.FindFirst() then
            if SalesCrMemoHeader."Manual - Credit Memo" then begin
                // VAR_VAT_Amount := ((SalesCrMemoLine."Line Amount" * SalesCrMemoLine."VAT %") / 100) + SalesCrMemoLine."VAT Difference";
                // VAR_VATDifference := SalesCrMemoLine."VAT Difference";

                VAR_VATDifference := GetVATDifference(SalesCrMemoLine);
                VAR_VAT_Amount := ((SalesCrMemoLine."Line Amount" * SalesCrMemoLine."VAT %") / 100) + VAR_VATDifference;
            end else begin
                VAR_VAT_Amount := SalesCrMemoLine."VAT Amount";
                VAR_VATDifference := SalesCrMemoLine.VAT_Difference;
            end;
    end;

    local procedure GetVATDifference(Rec_SalesCrMemoLine: Record "Sales Cr.Memo Line"): Decimal
    var
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        TotalLineAmount: Decimal;
        TotalVATDifference: Decimal;
    begin
        TotalLineAmount := 0;
        TotalVATDifference := 0;

        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", Rec_SalesCrMemoLine."Document No.");
        SalesCrMemoLine.SetRange("VAT Prod. Posting Group", Rec_SalesCrMemoLine."VAT Prod. Posting Group");
        if SalesCrMemoLine.FindSet() then
            repeat
                TotalLineAmount += SalesCrMemoLine."Line Amount";
                TotalVATDifference += SalesCrMemoLine."VAT Difference";
            until SalesCrMemoLine.Next() = 0;

        if Rec_SalesCrMemoLine."Line Amount" <> 0 then
            exit(((Rec_SalesCrMemoLine."Line Amount" / TotalLineAmount) * TotalVATDifference))
        else
            exit(0);
    end;
}