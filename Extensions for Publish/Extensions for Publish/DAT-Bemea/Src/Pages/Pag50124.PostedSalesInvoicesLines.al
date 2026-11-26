page 50124 "Posted Sales Invoices - Lines"
{
    Caption = 'Posted Sales Invoices - Lines';
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Editable = false;
    LinksAllowed = false;
    PageType = List;
    SourceTable = "Sales Invoice Line";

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
                    Visible = IsFoundation;
                    ToolTip = 'Specifies the type of transaction that was posted with the line.';
                }
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Cross-Reference No."; Rec."Item Reference No.")
                {
                    Caption = 'Cross-Reference No.';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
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
                    Visible = false;
                    ToolTip = 'Specifies the code explaining why the item was returned.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the number of units of the item specified on the line.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies how each unit of the item or resource is measured, such as in pieces or hours. By default, the value in the Base Unit of Measure field on the item or resource card is inserted.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = Advanced;
                    ToolTip = 'Specifies the name of the item or resource''s unit of measure, such as piece or hour.';
                    Visible = false;
                    Caption = 'Unit of Measure';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Caption = 'Unit Cost (LCY)';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the cost, in LCY, of one unit of the item or resource on the line.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the price of one unit of the item or resource. You can enter a price manually or have it entered according to the Price/Profit Calculation field on the related card.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    Caption = 'Line Discount %';
                    ApplicationArea = Basic, Suite;
                    BlankZero = true;
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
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
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Prod. Posting Group field.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    Caption = 'VAT %';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT % field.';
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
                // field("VAT Difference"; Rec."VAT Difference")
                // {
                //     Caption = 'VAT Difference';
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the VAT Difference field.';
                // }
                // field("VAT Amount"; Rec."VAT Amount")
                // {
                //     Caption = 'VAT Amount';
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies the value of the VAT Amount field.';
                // }
                field(Amount_Including_VAT; Rec.Amount_Including_VAT)
                {
                    Caption = 'Amount Including VAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount Including VAT field.';
                }

                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    Caption = 'Line Discount Amount';
                    ApplicationArea = Basic, Suite;
                    Visible = false;
                    ToolTip = 'Specifies the discount amount that is granted for the item on the line.';
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    Caption = 'Allow Invoice Disc.';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies whether the invoice line could have been included in a possible invoice discount calculation.';
                }
                field("Job No."; Rec."Job No.")
                {
                    Caption = 'Project No.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    ToolTip = 'Specifies the number of the related job.';
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    Caption = 'Project Task No.';
                    ApplicationArea = Jobs;
                    Visible = false;
                    ToolTip = 'Specifies the number of the related job task.';
                }
                field("Job Contract Entry No."; Rec."Job Contract Entry No.")
                {
                    Caption = 'Project Contract Entry No.';
                    ApplicationArea = Advanced;
                    Visible = false;
                    ToolTip = 'Specifies the entry number of the job planning line that the sales line is linked to.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the value of the Posting Date field.';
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
                field(PAXCNT; Rec.PAXCNT)
                {
                    Caption = 'PAXCNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PAXCNT field.';
                }
                field(NO_OF_NIGHTS; Rec.NO_OF_NIGHTS)
                {
                    Caption = 'NO_OF_NIGHTS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_NIGHTS field.';
                }
                field(NO_OF_ADULT; Rec.NO_OF_ADULT)
                {
                    Caption = 'NO_OF_ADULT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_ADULT field.';
                }
                field(NO_OF_CHILD; Rec.NO_OF_CHILD)
                {
                    Caption = 'NO_OF_CHILD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_CHILD field.';
                }
                field(NO_OF_INFANT; Rec.NO_OF_INFANT)
                {
                    Caption = 'NO_OF_INFANT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_INFANT field.';
                }
                field(NO_OF_ROOMS; Rec.NO_OF_ROOMS)
                {
                    Caption = 'NO_OF_ROOMS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_ROOMS field.';
                }
                field("Tax Area Code"; Rec."Tax Area Code")
                {
                    Caption = 'Tax Area Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tax Area Code field.';
                }
                field("Tax Group Code"; Rec."Tax Group Code")
                {
                    Caption = 'Tax Group Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tax Group Code field.';
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VAT Bus. Posting Group field.';
                }


                field(BookingRef_ID; Rec.BookingRef_ID)
                {
                    Caption = 'BookingRef_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BookingRef_ID field.';
                }
                field(TRX_Date; Rec.TRX_Date)
                {
                    Caption = 'TRX_Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TRX_Date field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    Caption = 'Voucher No Filter';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field("Agent Reference"; Rec."Agent Reference")
                {
                    Caption = 'Agent Reference';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Agent Reference field.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Caption = 'Sell-to Customer No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
            }
            group(group1)
            {
                group(Invoice_Discount_Amount_Group)
                {
                    field("Invoice Discount Amount"; TotalSalesInvoiceHeader."Invoice Discount Amount")
                    {
                        ApplicationArea = Basic, Suite;
                        AutoFormatExpression = TotalSalesInvoiceHeader."Currency Code";
                        AutoFormatType = 1;
                        CaptionClass = DocumentTotals.GetInvoiceDiscAmountWithVATCaption(TotalSalesInvoiceHeader."Prices Including VAT");
                        Caption = 'Invoice Discount Amount';
                        Editable = false;
                        ToolTip = 'Specifies a discount amount that is deducted from the value in the Total Incl. VAT field. You can enter or change the amount manually.';
                    }
                }
                group(Total_Amount_Excl_VAT)
                {
                    field("Total Amount Excl. VAT"; TotalSalesInvoiceHeader.Amount)
                    {
                        Caption = 'Total Amount Excl. VAT';
                        ApplicationArea = Basic, Suite;
                        AutoFormatExpression = TotalSalesInvoiceHeader."Currency Code";
                        AutoFormatType = 1;
                        CaptionClass = DocumentTotals.GetTotalExclVATCaption(TotalSalesInvoiceHeader."Currency Code");
                        DrillDown = false;
                        Editable = false;
                        ToolTip = 'Specifies the sum of the value in the Line Amount Excl. VAT field on all lines in the document minus any discount amount in the Invoice Discount Amount field.';
                    }
                    field("Total VAT Amount"; VATAmount)
                    {
                        Caption = 'Total VAT';
                        ApplicationArea = Basic, Suite;
                        AutoFormatExpression = TotalSalesInvoiceHeader."Currency Code";
                        AutoFormatType = 1;
                        CaptionClass = DocumentTotals.GetTotalVATCaption(TotalSalesInvoiceHeader."Currency Code");
                        Editable = false;
                        ToolTip = 'Specifies the sum of VAT amounts on all lines in the document.';
                    }
                    field("Total Amount Incl. VAT"; TotalSalesInvoiceHeader."Amount Including VAT")
                    {
                        Caption = 'Total Amount Incl. VAT';
                        ApplicationArea = Basic, Suite;
                        AutoFormatExpression = TotalSalesInvoiceHeader."Currency Code";
                        AutoFormatType = 1;
                        CaptionClass = DocumentTotals.GetTotalInclVATCaption(TotalSalesInvoiceHeader."Currency Code");
                        Editable = false;
                        Style = Strong;
                        StyleExpr = true;
                        ToolTip = 'Specifies the sum of the value in the Line Amount Incl. VAT field on all lines in the document minus any discount amount in the Invoice Discount Amount field.';
                    }
                    field("<Agent Reference>"; Rec."Agent Reference")
                    {
                        Caption = 'Agent Reference';
                        ToolTip = 'Specifies the value of the Agent Reference field.';
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    ApplicationArea = Dimensions;
                    AccessByPermission = TableData Dimension = R;
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';
                    ToolTip = 'View or edit dimensions, such as area, project, or department, that you can assign to sales and purchase documents to distribute costs and analyze transaction history.';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action(Comments)
                {
                    Caption = 'Co&mments';
                    ApplicationArea = Advanced;
                    Image = ViewComments;
                    ToolTip = 'View or add comments for the record.';

                    trigger OnAction()
                    begin
                        Rec.ShowLineComments();
                    end;
                }
                action(ItemTrackingEntries)
                {
                    Caption = 'Item &Tracking Entries';
                    ApplicationArea = ItemTracking;
                    Image = ItemTrackingLedger;
                    ToolTip = 'View serial or lot numbers that are assigned to items.';

                    trigger OnAction()
                    begin
                        Rec.ShowItemTrackingLines();
                    end;
                }
                action(ItemShipmentLines)
                {
                    Caption = 'Item Shipment &Lines';
                    ApplicationArea = Advanced;
                    Image = ShipmentLines;
                    ToolTip = 'View posted sales shipments for the item.';

                    trigger OnAction()
                    begin
                        if not (Rec.Type in [Rec.Type::Item, Rec.Type::"Charge (Item)"]) then
                            Rec.TestField(Type);
                        Rec.ShowItemShipmentLines();
                    end;
                }
                action(DeferralSchedule)
                {
                    Caption = 'Deferral Schedule';
                    ApplicationArea = Suite;
                    Enabled = Rec."Deferral Code" <> '';
                    Image = PaymentPeriod;
                    ToolTip = 'View the deferral schedule that governs how revenue made with this sales document was deferred to different accounting periods when the document was posted.';

                    trigger OnAction()
                    begin
                        Rec.ShowDeferrals();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        DocumentTotals.CalculatePostedSalesInvoiceTotals(TotalSalesInvoiceHeader, VATAmount, Rec);
    end;

    trigger OnInit()
    var
        CustomCodeManagement: Codeunit "Custom Code Management";
    begin
        IsFoundation := CustomCodeManagement.IsFoundationEnabled();
    end;

    var
        TotalSalesInvoiceHeader: Record "Sales Invoice Header";
        DocumentTotals: Codeunit 57;
        VATAmount: Decimal;
        IsFoundation: Boolean;

    trigger OnAfterGetRecord()
    begin
        UpdateAmounts(Rec);
    end;

    var
        VAR_VATDifference: Decimal;
        VAR_VAT_Amount: Decimal;

    procedure UpdateAmounts(SalesInvoiceLine: Record "Sales Invoice Line")
    var
        SalesInvoiceHeader: Record "Sales Invoice Header";
    begin
        SalesInvoiceHeader.Reset();
        SalesInvoiceHeader.SetRange("No.", SalesInvoiceLine."Document No.");
        if SalesInvoiceHeader.FindFirst() then
            if SalesInvoiceHeader."Manual - Invoice" then begin
                // VAR_VAT_Amount := ((SalesInvoiceLine."Line Amount" * SalesInvoiceLine."VAT %") / 100) + SalesInvoiceLine."VAT Difference";
                // VAR_VATDifference := SalesInvoiceLine."VAT Difference";

                VAR_VATDifference := GetVATDifference(SalesInvoiceLine);
                VAR_VAT_Amount := ((SalesInvoiceLine."Line Amount" * SalesInvoiceLine."VAT %") / 100) + VAR_VATDifference;
            end else begin
                VAR_VAT_Amount := SalesInvoiceLine."VAT Amount";
                VAR_VATDifference := SalesInvoiceLine."VAT Difference";
            end;
    end;

    local procedure GetVATDifference(Rec_SalesInvoiceLine: Record "Sales Invoice Line"): Decimal
    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        TotalLineAmount: Decimal;
        TotalVATDifference: Decimal;
    begin
        TotalLineAmount := 0;
        TotalVATDifference := 0;

        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", Rec_SalesInvoiceLine."Document No.");
        SalesInvoiceLine.SetRange("VAT Prod. Posting Group", Rec_SalesInvoiceLine."VAT Prod. Posting Group");
        if SalesInvoiceLine.FindSet() then
            repeat
                TotalLineAmount += SalesInvoiceLine."Line Amount";
                TotalVATDifference += SalesInvoiceLine."VAT Difference";
            until SalesInvoiceLine.Next() = 0;

        if Rec_SalesInvoiceLine."Line Amount" <> 0 then
            exit(((Rec_SalesInvoiceLine."Line Amount" / TotalLineAmount) * TotalVATDifference))
        else
            exit(0);
    end;
}