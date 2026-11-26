report 50118 "Delete Purchase in Lines"
{
    ProcessingOnly = true;
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    UseRequestPage = false;

    dataset
    {
        dataitem(Integer; Integer)
        {

            trigger OnAfterGetRecord()
            begin
                // CLEAR(PurchaseLine);
                // PurchaseLine.RESET();
                // PurchaseLine.SETRANGE("Document Type",PurchaseLine."Document Type"::Invoice);
                // IF PurchaseLine.FINDSET THEN BEGIN
                //  REPEAT
                //    CLEAR(PurchaseHeader);
                //    PurchaseHeader.RESET();
                //    PurchaseHeader.SETRANGE("Document Type",PurchaseLine."Document Type");
                //    PurchaseHeader.SETRANGE("No.",PurchaseLine."Document No.");
                //    IF NOT PurchaseHeader.FINDFIRST THEN BEGIN
                //      IF PurchaseLine."Document Type" = PurchaseLine."Document Type"::Invoice THEN
                //        PurchaseLine.DELETE();
                //    END;
                //  UNTIL PurchaseLine.NEXT = 0;
                // END;

                // CLEAR(PurchaseHeader);
                // PurchaseHeader.RESET();
                // PurchaseHeader.SETRANGE("Document Type",PurchaseHeader."Document Type"::Invoice);
                // IF PurchaseHeader.FINDSET THEN BEGIN
                //  REPEAT
                //    PurchaseHeader.DELETE();
                //  UNTIL PurchaseHeader.NEXT = 0;
                // END;

                Clear(PurchaseHeader);
                PurchaseHeader.Reset();
                PurchaseHeader.SetRange("Document Type", PurchaseHeader."Document Type"::Invoice);
                if PurchaseHeader.FindSet() then
                    Message('count - %1', PurchaseHeader.Count);
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        PurchaseHeader: Record "Purchase Header";
}