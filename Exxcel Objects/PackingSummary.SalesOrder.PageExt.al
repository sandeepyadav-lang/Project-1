pageextension 50115 "Sales Order Packing Summary" extends "Sales Order"
{
    layout
    {
        addlast(Content)
        {
            group(PackingSummary)
            {
                Caption = 'Packing Summary';

                part(PackingLines; "Sales Order Packing Lines")
                {
                    ApplicationArea = All;
                    SubPageLink = "Sales Order No." = field("No.");
                    UpdatePropagation = Both;
                }
            }
        }
    }
}
