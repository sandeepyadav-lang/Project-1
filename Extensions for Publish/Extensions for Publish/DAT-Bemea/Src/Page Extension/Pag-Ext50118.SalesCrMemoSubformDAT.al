pageextension 50118 "SalesCrMemoSubform_DAT" extends "Sales Cr. Memo Subform"
{
    layout
    {
        addafter(Description)
        {
            //VG [Customer want same as chestertons]
            field("DAT Description"; Rec."DAT Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the DAT Description field.';
            }
            //VG [Customer want same as chestertons]
        }
        addafter(ShortcutDimCode8)
        {
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field(BookingRef_ID; Rec.BookingRef_ID)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the BookingRef_ID field.';
            }
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
        }
        addafter("Line Amount")
        {
            field(VAR_VATDifference; VAR_VATDifference)
            {
                Caption = 'VAT Difference';
                ApplicationArea = all;
                Editable = true;
                ToolTip = 'Specifies the value of the VAT Difference field.';

                trigger OnValidate()
                begin
                    if Rec.VAT_Difference <> VAR_VATDifference then begin
                        Rec.VAT_Difference := VAR_VATDifference;
                        Rec."VAT Difference" := VAR_VATDifference;
                        Rec.Modify();
                    end;
                end;
            }
            field(VAR_VAT_Amount; VAR_VAT_Amount)
            {
                Caption = 'VAT Amount';
                ApplicationArea = all;
                Editable = true;
                ToolTip = 'Specifies the value of the VAT Amount field.';
                trigger OnValidate()
                begin
                    if Rec."VAT Amount" <> VAR_VAT_Amount then
                        Rec."VAT Amount" := VAR_VAT_Amount;

                    if Rec."VAT Amount" <> 0 then
                        Rec.VAT_Difference := Rec."VAT Amount" - (Rec."VAT Base Amount" * (Rec."VAT %" / 100))
                    else
                        Rec.VAT_Difference := 0;

                    Rec.Modify();
                    CurrPage.Update();
                end;
            }
            // field(VAT_Difference; Rec.VAT_Difference)
            // {
            //     Caption = 'VAT Difference';
            //     ApplicationArea = all;
            //     Editable = true;
            //     ToolTip = 'Specifies the value of the VAT Difference field.';
            // }
            // field("VAT Amount"; Rec."VAT Amount")
            // {
            //     ApplicationArea = all;
            //     Editable = true;
            //     ToolTip = 'Specifies the value of the VAT Amount field.';
            //     trigger OnValidate()
            //     begin
            //         if Rec."VAT Amount" <> 0 then
            //             Rec.VAT_Difference := Rec."VAT Amount" - (Rec."VAT Base Amount" * (Rec."VAT %" / 100))
            //         else
            //             Rec.VAT_Difference := 0;

            //         Rec.Modify();
            //         CurrPage.Update();
            //     end;
            // }
            field(Amount_Including_VAT; Rec.Amount_Including_VAT)
            {
                Caption = 'Amount Including VAT';
                ApplicationArea = all;
                Editable = false;
                ToolTip = 'Specifies the value of the Amount Including VAT field.';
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

    procedure UpdateAmounts(SalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesLine."Document Type");
        SalesHeader.SetRange("No.", SalesLine."Document No.");
        if SalesHeader.FindFirst() then
            if SalesHeader."Manual - Credit Memo" then begin
                // VAR_VAT_Amount := ((SalesLine."Line Amount" * SalesLine."VAT %") / 100) + SalesLine."VAT Difference";
                // VAR_VATDifference := SalesLine."VAT Difference";

                VAR_VATDifference := GetVATDifference(SalesLine);
                VAR_VAT_Amount := ((SalesLine."Line Amount" * SalesLine."VAT %") / 100) + VAR_VATDifference;
            end else begin
                VAR_VAT_Amount := SalesLine."VAT Amount";
                VAR_VATDifference := SalesLine.VAT_Difference;
            end;
    end;


    local procedure GetVATDifference(Rec_SalesLine: Record "Sales Line"): Decimal
    var
        SalesLine: Record "Sales Line";
        TotalLineAmount: Decimal;
        TotalVATDifference: Decimal;
    begin
        TotalLineAmount := 0;
        TotalVATDifference := 0;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", Rec_SalesLine."Document Type");
        SalesLine.SetRange("Document No.", Rec_SalesLine."Document No.");
        SalesLine.SetRange("VAT Prod. Posting Group", Rec_SalesLine."VAT Prod. Posting Group");
        if SalesLine.FindSet() then
            repeat
                TotalLineAmount += SalesLine."Line Amount";
                TotalVATDifference += SalesLine."VAT Difference";
            until SalesLine.Next() = 0;

        if Rec_SalesLine."Line Amount" <> 0 then
            exit(((Rec_SalesLine."Line Amount" / TotalLineAmount) * TotalVATDifference))
        else
            exit(0);
    end;
}