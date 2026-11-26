pageextension 50153 PostedSalesCrMemoSubformExt extends "Posted Sales Cr. Memo Subform"
{
    layout
    {
        addafter("Line Amount")
        {
            field("VAT %"; Rec."VAT %")
            {
                ApplicationArea = all;
            }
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
            // field(VAT_Difference; Rec.VAT_Difference)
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