pageextension 50105 "VendorCard_DAT" extends "Vendor Card"
{
    layout
    {
        moveafter("Responsibility Center"; "Tax Area Code")
        modify("Tax Area Code")
        {
            ShowMandatory = true;
            ApplicationArea = all;
        }
        modify("VAT Bus. Posting Group")
        {
            ShowMandatory = true;
        }
        modify("Currency Code")
        {
            ShowMandatory = true;
        }
        modify("Purchaser Code")
        {
            Caption = 'Purchaser Name';
        }
    }
}