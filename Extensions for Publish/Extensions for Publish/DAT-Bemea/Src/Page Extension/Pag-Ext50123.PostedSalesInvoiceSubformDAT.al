pageextension 50123 "PostedSalesInvoiceSubform_DAT" extends "Posted Sales Invoice Subform"
{
    layout
    {
        addafter(Description)
        {
            //VG [Customer want same as chestertons]
            field("DAT Description"; Rec."DAT Description")
            {
                ApplicationArea = All;
            }
            //VG [Customer want same as chestertons]
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field(PAXCNT; Rec.PAXCNT)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the PAXCNT field.';
            }
            field(NO_OF_NIGHTS; Rec.NO_OF_NIGHTS)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the NO_OF_NIGHTS field.';
            }
            field(NO_OF_ADULT; Rec.NO_OF_ADULT)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the NO_OF_ADULT field.';
            }
            field(NO_OF_CHILD; Rec.NO_OF_CHILD)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the NO_OF_CHILD field.';
            }
            field(NO_OF_INFANT; Rec.NO_OF_INFANT)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the NO_OF_INFANT field.';
            }
            field(NO_OF_ROOMS; Rec.NO_OF_ROOMS)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the NO_OF_ROOMS field.';
            }
        }
        modify("VAT %")
        {
            Visible = true;
        }
        moveafter("Line Amount"; "VAT %")
        addafter("VAT %")
        {

            field(VAR_VAT_Amount; VAR_VAT_Amount)
            {
                ApplicationArea = all;
                Caption = 'VAT Amount';
            }
            field(VAR_VATDifference; VAR_VATDifference)
            {
                Caption = 'VAT Difference';
                ApplicationArea = All;
            }
            // field("VAT Amount"; Rec."VAT Amount")
            // {
            //     ApplicationArea = all;
            //     Caption = 'VAT Amount';
            // }
            // field("VAT Difference"; Rec."VAT Difference")
            // {
            //     Caption = 'VAT Difference';
            //     ApplicationArea = All;
            // }
            field(Amount_Including_VAT; Rec.Amount_Including_VAT)
            {
                Caption = 'Amount Including VAT';
                ApplicationArea = all;
            }
        }
    }
    // trigger OnAfterGetRecord()
    // var
    //     MyCodeunit: Codeunit MyCodeunit;
    // begin
    //     MyCodeunit.Modifyamount(Rec);
    // if Rec."VAT Amount" <> (Rec."Line Amount" * (Rec."VAT %" / 100)) + Rec."VAT Difference" then begin
    // Rec."VAT Amount" := (Rec."Line Amount" * (Rec."VAT %" / 100)) + Rec."VAT Difference";
    // Rec.Modify();
    // end;
    // end;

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