pageextension 50117 "PurchInvoiceSubform_DAT" extends "Purch. Invoice Subform"
{
    layout
    {
        modify(Quantity)
        {
            trigger OnAfterValidate()
            var
                PurchaseLineStaging: Record "Purchase Line - Staging";
            begin

                PurchaseLineStaging.Reset();
                PurchaseLineStaging.SetRange("Document No.", Rec."Customised PO No.");
                PurchaseLineStaging.SetRange("Line No.", Rec."Customised PO Line No.");
                if PurchaseLineStaging.FindFirst() then
                    if Rec."Line Amount" > PurchaseLineStaging."Amt. Deferred Not Invoiced" then
                        Error(Txt002Err, PurchaseLineStaging."Amt. Deferred Not Invoiced");
            end;

        }
        modify("Direct Unit Cost")
        {
            ShowMandatory = false;
            trigger OnAfterValidate()
            var
                PurchaseLineStaging: Record "Purchase Line - Staging";
            begin

                PurchaseLineStaging.Reset();
                PurchaseLineStaging.SetRange("Document No.", Rec."Customised PO No.");
                PurchaseLineStaging.SetRange("Line No.", Rec."Customised PO Line No.");
                if PurchaseLineStaging.FindFirst() then
                    if Rec."Line Amount" > PurchaseLineStaging."Amt. Deferred Not Invoiced" then
                        Error(Txt002Err, PurchaseLineStaging."Amt. Deferred Not Invoiced");

                // if Rec.CostAmt <> 0 then
                //     if Rec."Direct Unit Cost" > Rec.CostAmt then
                //         // if Rec."Direct Unit Cost" < Rec.CostAmt then
                //         Error(Txt001Err, xRec."Direct Unit Cost", Rec."Booking ID Filter", Rec."Voucher No Filter");
            end;
        }
        // modify("Line Amount")
        // {
        // Trigger OnAfterValidate()
        // var
        //     PurchaseLineStaging: Record "Purchase Line - Staging";
        // begin
        //     PurchaseLineStaging.Reset();
        //     PurchaseLineStaging.SetRange("Document No.", Rec."Customised PO No.");
        //     PurchaseLineStaging.SetRange("Line No.", Rec."Customised PO Line No.");
        //     if PurchaseLineStaging.FindFirst() then
        //         if Rec."Line Amount" > PurchaseLineStaging."Amt. Deferred Not Invoiced" then
        //             Error(Txt002Err, PurchaseLineStaging."Amt. Deferred Not Invoiced");
        // end;
        // }
        addafter("Line Discount %")
        {
            field("Tax Deferred Not Invoiced"; Rec."Tax Deferred Not Invoiced")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Deferred Not Invoiced field.';
            }
            field("Amount Including VAT"; Rec."Amount Including VAT")
            {
                ApplicationArea = all;
                Editable = true;
                ToolTip = 'Specifies the value of the Amount Including VAT field.';
            }
        }
        addafter("Qty. Assigned")
        {
            field("VAT Difference"; Rec."VAT Difference")
            {
                Editable = true;
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the VAT Difference field.';
            }
        }
        addafter("Line No.")
        {
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
            field(TRX_Date; Rec.TRX_Date)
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
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
    }
    actions
    {
        addafter(GetReceiptLines)
        {
            action(GetDeferredLines)
            {
                Caption = 'Get Deferred Lines';
                Image = Receipt;
                ApplicationArea = all;
                ToolTip = 'Executes the Get Deferred Lines action.';

                trigger OnAction()
                var
                    CustomisedPurchPost: Codeunit "Customised Purch. - Post";
                begin
                    CustomisedPurchPost.GetDefferalLines(Rec);
                    CurrPage.Update();   //Pradeep@BEG---24/12/2020
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec.Flag = true then
            boolFlag := false
        else
            boolFlag := true; //BEGSuba
    end;

    trigger OnModifyRecord(): Boolean
    var
    begin

        IF Rec."VAT Difference" < 0 THEN BEGIN
            Rec."Tax Deferred Not Invoiced" := (Rec."Amount Including VAT" - Rec."Line Amount");
            Rec."Tax Deferred Not Invoiced" -= ABS(Rec."VAT Difference");
        END
        ELSE
            Rec."Tax Deferred Not Invoiced" := (Rec."Amount Including VAT" - Rec."Line Amount") + Rec."VAT Difference";

        IF xRec."No." <> Rec."No." THEN
            Rec."Tax Deferred Not Invoiced" := xRec."Tax Deferred Not Invoiced";   //BEGSuba
    end;

    var
        boolFlag: Boolean;
        Txt002Err: Label 'You cannot give more then amount deffred not invoiced amount. then Amo. Deffred not invocied is %1.', Comment = '%1=PurchaseLineStaging."Amt. Deferred Not Invoiced"';
        Txt001Err: Label 'You cannot give less than this %1 booking cost for this Booking Ref.id %2 and Voucher %3', Comment = '%1=xRec."Direct Unit Cost"; %2=Rec."Booking ID Filter"; %3=Rec."Voucher No Filter"';
}