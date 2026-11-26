pageextension 50115 "PurchaseInvoice_DAT" extends "Purchase Invoice"
{
    layout
    {
        addafter("Job Queue Status")
        {
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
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
            field("Techno Heaven"; Rec."Techno Heaven")
            {
                Caption = 'Techno Heaven';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Techno Heaven field.';
            }
            field("Travel Box"; Rec."Travel Box")
            {
                Caption = 'Travel Box';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Travel Box field.';
            }
        }
    }
    actions
    {
        modify(Post)
        {
            Visible = false;
        }
        addafter(PostAndNew)
        {
            action(Custom_Post)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'P&ost - DAT';
                Image = PostOrder;
                ShortCutKey = 'F9';
                ToolTip = 'Finalize the document or journal by posting the amounts and quantities to the related accounts in your company books.';

                trigger OnAction()
                begin
                    CurrPage.Update();//beg.viki  
                    VerifyTotal();
                    bool := FALSE;
                    recPurchLine.Reset(); //BEGSuba 08062019
                    recPurchLine.SETRANGE("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SETRANGE("Document No.", Rec."No.");
                    IF recPurchLine.FindSet() THEN
                        REPEAT
                            Amt := 0;
                            bool := FALSE;
                            recPurchLineStage.Reset();
                            recPurchLineStage.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                            recPurchLineStage.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                            IF recPurchLineStage.FindSet() THEN BEGIN
                                Amt := Round(recPurchLineStage."Direct Unit Cost", 0.01, '=');
                                // IF (Amt < recPurchLine."Direct Unit Cost") OR (recPurchLine."Line Amount" > recPurchLineStage."Line Amount") OR (recPurchLine."VAT Difference" > recPurchLineStage."VAT Difference") THEN BEGIN
                                // IF recPurchLine."Line Amount" <> recPurchLineStage."Line Amount" THEN BEGIN
                                IF recPurchLine."Line Amount" > recPurchLineStage."Line Amount" THEN BEGIN
                                    bool := TRUE;
                                    ERROR('You cannot give more than booking cost / VAT  for this Line No. %1, Booking Ref.id %2 and Voucher %3', recPurchLine."Line No.", recPurchLine."Booking ID Filter", recPurchLine."Voucher No Filter");
                                END
                                ELSE
                                    bool := FALSE;
                            END;
                        UNTIL recPurchLine.Next() = 0;
                    // IF bool = FALSE THEN  //BEGSuba 08062019
                    //     CallPostDocument(CODEUNIT::"Purch.-Post (Yes/No)", Enum::"Navigate After Posting"::"Posted Document");



                    bool := FALSE;
                    recPurchLine.Reset(); //BEGSuba 08062019
                    recPurchLine.SETRANGE("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SETRANGE("Document No.", Rec."No.");
                    IF recPurchLine.FindSet() THEN
                        REPEAT
                            Amt := 0;
                            bool := FALSE;
                            recPurchLineStage.Reset();
                            recPurchLineStage.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                            recPurchLineStage.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                            IF recPurchLineStage.FindSet() THEN BEGIN
                                Amt := ROUND(recPurchLineStage."Direct Unit Cost", 0.001, '=');
                                // IF (Amt < recPurchLine."Direct Unit Cost") OR (recPurchLine."Line Amount" > recPurchLineStage."Line Amount") THEN BEGIN
                                // IF recPurchLine."Line Amount" <> recPurchLineStage."Line Amount" THEN BEGIN
                                IF recPurchLine."Line Amount" > recPurchLineStage."Line Amount" THEN BEGIN
                                    bool := TRUE;
                                    ERROR('You cannot give more than booking cost / VAT  for this Line No. %1, Booking Ref.id %2 and Voucher %3', recPurchLine."Line No.", recPurchLine."Booking ID Filter", recPurchLine."Voucher No Filter");

                                END;
                            END
                            ELSE
                                IF recPurchLine."Customised PO No." = '' THEN
                                    bool := FALSE
                                ELSE begin
                                    recPurchLineStage.Reset();
                                    recPurchLineStage.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                                    IF recPurchLineStage.FindSet() THEN BEGIN
                                        recPurchLineStage.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                                        IF NOT recPurchLineStage.FindSet() THEN
                                            ERROR('Specified Line no. is not exist in the posted document');
                                    END ELSE IF recPurchLine."Customised PO No." <> '' THEN
                                            ERROR('Specified Customised PO No. is not exist in the posted document');
                                END;
                        UNTIL recPurchLine.Next() = 0;
                    IF bool = FALSE THEN;
                    //BEGSuba 08062019

                    //BEG.piyush - start
                    recPurchLine.Reset();
                    recPurchLine.SETRANGE("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SETRANGE("Document No.", Rec."No.");
                    IF recPurchLine.FindSet() THEN
                        REPEAT
                            PurchaseLineStaging.Reset();
                            PurchaseLineStaging.SETFILTER(BookingRef_ID, recPurchLine."Booking ID Filter");
                            IF PurchaseLineStaging.FindSet() THEN BEGIN
                                PurchaseLineStaging.SETFILTER("Voucher No Filter", recPurchLine."Voucher No Filter");
                                IF PurchaseLineStaging.FindSet() THEN BEGIN
                                    PurchaseLineStaging.SETFILTER("Document No.", recPurchLine."Customised PO No.");
                                    IF PurchaseLineStaging.FindSet() THEN BEGIN
                                        PurchaseLineStaging.SETFILTER("Line No.", '%1', recPurchLine."Customised PO Line No.");
                                        IF PurchaseLineStaging.FindSet() THEN BEGIN
                                            GeneralLedgerSetup.GET();
                                            Month := DATE2DMY(Rec."Posting Date", 2);
                                            Year := DATE2DMY(Rec."Posting Date", 3);
                                            Month_Staging := DATE2DMY(PurchaseLineStaging.SRVDTFRM, 2);
                                            Year_Staging := DATE2DMY(PurchaseLineStaging.SRVDTFRM, 3);
                                            Month_Setup_To := DATE2DMY(GeneralLedgerSetup."Allow Posting To", 2);
                                            Year_Setup_To := DATE2DMY(GeneralLedgerSetup."Allow Posting To", 3);
                                            Month_Setup_From := DATE2DMY(GeneralLedgerSetup."Allow Posting From", 2);
                                            Year_Setup_From := DATE2DMY(GeneralLedgerSetup."Allow Posting From", 3);
                                            IF (PurchaseLineStaging.SRVDTFRM >= GeneralLedgerSetup."Allow Posting From") AND (PurchaseLineStaging.SRVDTFRM <= GeneralLedgerSetup."Allow Posting To") THEN
                                                IF (Month <> Month_Staging) THEN
                                                    ERROR('Purchase Invoice %1 Posting Date is out of range.', Rec."No.");

                                            IF (PurchaseLineStaging.SRVDTFRM < GeneralLedgerSetup."Allow Posting From") THEN
                                                IF (Month <> Month_Setup_From) THEN
                                                    ERROR('Purchase Invoice %1 Posting Date is out of range.', Rec."No.");
                                        END ELSE
                                            ERROR('You can not post this purchase invoice %1 since Customised PO Line No. %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Customised PO Line No.");
                                    END ELSE
                                        ERROR('You can not post this purchase invoice %1 since Customised PO No. %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Customised PO No.");
                                END ELSE
                                    ERROR('You can not post this purchase invoice %1 since Voucher No Filter %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Voucher No Filter");
                            END ELSE
                                ERROR('You can not post this purchase invoice %1 since Booking ID Filter %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Booking ID Filter");
                        UNTIL recPurchLine.Next() = 0;
                    //BEG.piyush - end
                    CallPostDocument(CODEUNIT::"Purch.-Post (Yes/No)", Enum::"Navigate After Posting"::"Posted Document");
                END;
            }
        }
        modify(PostAndPrint)
        {
            Visible = false;
        }
        modify(PostBatch)
        {
            Visible = false;
        }
        addafter(Custom_Post)
        {
            action(Custom_PostAndPrint)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Post and &Print - DAT';
                Image = PostPrint;
                ShortCutKey = 'Shift+F9';
                ToolTip = 'Finalize and print the document or journal. The values and quantities are posted to the related accounts.';
                Visible = not IsOfficeAddin;

                trigger OnAction()
                begin
                    VerifyTotal();
                    bool := FALSE;
                    recPurchLine.Reset(); //BEGSuba 08062019
                    recPurchLine.SETRANGE("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SETRANGE("Document No.", Rec."No.");
                    IF recPurchLine.FindSet() THEN
                        REPEAT
                            Amt := 0;
                            bool := FALSE;
                            recPurchLineStage.Reset();
                            recPurchLineStage.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                            recPurchLineStage.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                            IF recPurchLineStage.FindSet() THEN BEGIN
                                Amt := ROUND(recPurchLineStage."Direct Unit Cost", 0.01, '=');
                                IF (Amt < recPurchLine."Direct Unit Cost") OR (recPurchLine."Line Amount" > recPurchLineStage."Line Amount") OR (recPurchLine."VAT Difference" > recPurchLineStage."VAT Difference") THEN BEGIN
                                    bool := TRUE;
                                    ERROR('You cannot give more than booking cost / VAT  for this Line No. %1, Booking Ref.id %2 and Voucher %3', recPurchLine."Line No.", recPurchLine."Booking ID Filter", recPurchLine."Voucher No Filter");

                                END
                                ELSE
                                    bool := FALSE;
                            END;
                        UNTIL recPurchLine.Next() = 0;
                    IF bool = FALSE THEN  //BEGSuba 08062019
                        CallPostDocument(CODEUNIT::"Purch.-Post + Print", Enum::"Navigate After Posting"::"Do Nothing");
                end;
            }
            action(Custom_PostBatch)
            {
                ApplicationArea = All;
                Caption = 'Post &Batch';
                Ellipsis = true;
                Visible = false;
                Image = PostBatch;
                ToolTip = 'Post several documents at once. A report request window opens where you can specify which documents to post.';

                trigger OnAction()
                begin
                    VerifyTotal();
                    Report.RunModal(Report::"Batch Post Purchase Invoices", false, true, Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        addafter(Vendor)
        {
            action(Update_VAT_Difference)
            {
                ApplicationArea = All;
                Caption = 'Update VAT Difference';
                Image = CalculateVAT;

                trigger OnAction()
                begin
                    UpdateVATDifference(Rec);
                end;
            }
        }
        addafter(Vendor_Promoted)
        {
            actionref(Update_VAT_DifferencePromoted; Update_VAT_Difference)
            {
            }
        }
        addafter(Post_Promoted)
        {
            actionref(Custom_Post_Promoted; Custom_Post)
            {
            }
        }
        addafter(PostAndPrint_Promoted)
        {
            actionref(Custom_PostAndPrint_Promoted; Custom_PostAndPrint)
            {
            }
            actionref(Custom_PostBatch_Promoted; Custom_PostBatch)
            {
            }
        }
    }
    trigger OnOpenPage()
    begin
        IsOfficeAddin := OfficeMgt.IsAvailable()
    end;

    var
        recPurchLine: Record "Purchase Line";
        recPurchLineStage: Record "Purchase Line - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        GeneralLedgerSetup: Record "General Ledger Setup";
        OfficeMgt: Codeunit "Office Management";
        bool: Boolean;
        IsOfficeAddin: Boolean;
        Amt: Decimal;
        Month: Integer;
        Year: Integer;
        Month_Staging: Integer;
        Year_Staging: Integer;
        Month_Setup_From: Integer;
        Year_Setup_From: Integer;
        Month_Setup_To: Integer;
        Year_Setup_To: Integer;

    local procedure UpdateVATDifference(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        VATAmount: Decimal;
        VatDiffrance: Decimal;
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet() then
            repeat
                Clear(VATAmount);
                Clear(VatDiffrance);
                PurchaseLineStaging.Reset();
                PurchaseLineStaging.SetRange(BookingRef_ID, PurchaseLine."Booking ID Filter");
                PurchaseLineStaging.SetRange("Voucher No Filter", PurchaseLine."Voucher No Filter");
                PurchaseLineStaging.SetRange("Line No.", PurchaseLine."Customised PO Line No.");
                //PurchaseLineStaging.SetRange("Stag Entry_ID", PurchaseLine."Stag Entry_ID");//Akhil 260708
                if PurchaseLineStaging.FindFirst() then begin
                    PurchaseLine.Validate("VAT Difference", (PurchaseLineStaging."Total Tax Deferred" - (PurchaseLine."Amount Including VAT" - PurchaseLine."VAT Base Amount")));
                    PurchaseLine.Modify();
                end;
            until PurchaseLine.Next() = 0;
    end;
}