pageextension 50102 "CustomerCard_DAT" extends "Customer Card"
{
    layout
    {
        moveafter("VAT Registration No."; "Currency Code")
        moveafter("Currency Code"; "Payment Terms Code")
        moveafter("Payment Terms Code"; "Location Code")
        modify(PricesandDiscounts)
        {
            Visible = false;
        }
        modify(Payments)
        {
            Visible = false;
        }
        modify(Shipping)
        {
            Visible = false;
        }
        modify("Shipment Method")
        {
            Visible = false;
        }
        modify("Tax Area Code")
        {
            ShowMandatory = true;
        }
        modify("VAT Bus. Posting Group")
        {
            ShowMandatory = true;
        }
        modify("Currency Code")
        {
            ShowMandatory = true;
        }
        addlast(General)
        {
            field(CalcAvailableCreditUI; Rec.CalcAvailableCreditUI())
            {
                ApplicationArea = Suite;
                Caption = 'Available Credit (LCY)';
                ToolTip = 'Specifies a customer''s available credit. If the available credit is 0 and the customer''s credit limit is also 0, then the customer has unlimited credit because no credit limit has been defined.';
            }
        }
    }
    actions
    {
        addafter("Report Statement")
        {
            action("Statement DAT - PDF")
            {
                Caption = 'Statement - PDF';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Report;
                Image = SalesTaxStatement;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = report "Statement_DAT - PDF";
            }
            action("Statement DAT - Excel")
            {
                Caption = 'Statement - Excel';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Report;
                Image = SalesTaxStatement;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = report "Statement_DAT - Excel";
            }
        }
    }
}