pageextension 50114 "SalesInvoiceSubform_DAT" extends "Sales Invoice Subform"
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
        addafter(Quantity)
        {
            field("Check In Date"; Rec."Check In Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Check In Date field.';
            }
            field("Check Out Date"; Rec."Check Out Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Check In Date field.';
            }
        }
        addafter("Job Contract Entry No.")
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
            // field("VAT Difference"; Rec."VAT Difference")
            // {
            //     ApplicationArea = all;
            //     Editable = true;
            //     ToolTip = 'Specifies the value of the VAT Difference field.';
            // }
            field("VAT %"; Rec."VAT %")
            {
                ApplicationArea = all;
                Editable = true;
                ToolTip = 'Specifies the value of the VAT % field.';
            }
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
            Caption = 'VAT Prod. Posting Group';
        }
        moveafter("VAT %"; "VAT Prod. Posting Group")
        addafter("Line No.")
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
            field("Requested Delivery Date"; Rec."Requested Delivery Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the date that the customer has asked for the order to be delivered.';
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
            field(BookingRef_ID; Rec.BookingRef_ID)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the BookingRef_ID field.';
            }
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
        }
        modify("Tax Area Code")
        {
            ApplicationArea = all;
        }
        modify("Tax Group Code")
        {
            ApplicationArea = all;
        }
        modify("Tax Liable")
        {
            ApplicationArea = all;
        }
        moveafter("Agent Reference"; "Tax Area Code")
        moveafter("Tax Area Code"; "Tax Group Code")
        moveafter("Tax Group Code"; "Tax Liable")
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
            if SalesHeader."Manual - Invoice" then begin
                // VAR_VAT_Amount := ((SalesLine."Line Amount" * SalesLine."VAT %") / 100) + SalesLine."VAT Difference";
                // VAR_VATDifference := SalesLine."VAT Difference";

                VAR_VATDifference := GetVATDifference(SalesLine);
                VAR_VAT_Amount := ((SalesLine."Line Amount" * SalesLine."VAT %") / 100) + VAR_VATDifference;
            end else begin
                VAR_VATDifference := SalesLine.VAT_Difference;
                VAR_VAT_Amount := SalesLine."VAT Amount";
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