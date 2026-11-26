pageextension 50145 "PurchaseInvoices_DAT" extends "Purchase Invoices"
{
    actions
    {
        modify(PostSelected)
        {
            Visible = false;
        }
        modify(PostBatch)
        {
            Visible = false;
        }
        addbefore(Preview)
        {
            action(Custom_PostSelected)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'P&ost - DAT';
                Image = PostOrder;
                ShortCutKey = 'F9';
                ToolTip = 'Finalize the document or journal by posting the amounts and quantities to the related accounts in your company books.';

                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                    PurchaseBatchPostMgt: Codeunit "Purchase Batch Post Mgt.";
                begin
                    // Dhaval Dangar - START - Added on 12/06/2025
                    CurrPage.Update();//beg.viki  
                    VerifyTotal(Rec);
                    bool := FALSE;
                    recPurchLine.Reset(); //BEGSuba 08062019
                    recPurchLine.SETRANGE("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SETRANGE("Document No.", Rec."No.");
                    IF recPurchLine.FindSet() THEN
                        REPEAT
                            Amt := 0;
                            bool := FALSE;
                            PurchaseLineStaging.Reset();
                            PurchaseLineStaging.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                            PurchaseLineStaging.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                            IF PurchaseLineStaging.FindSet() THEN BEGIN
                                Amt := Round(PurchaseLineStaging."Direct Unit Cost", 0.01, '=');
                                // IF (Amt < recPurchLine."Direct Unit Cost") OR (recPurchLine."Line Amount" > recPurchLineStage."Line Amount") OR (recPurchLine."VAT Difference" > recPurchLineStage."VAT Difference") THEN BEGIN
                                // IF recPurchLine."Line Amount" <> PurchaseLineStaging."Line Amount" THEN BEGIN
                                IF recPurchLine."Line Amount" > PurchaseLineStaging."Line Amount" THEN BEGIN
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
                            PurchaseLineStaging.Reset();
                            PurchaseLineStaging.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                            PurchaseLineStaging.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                            IF PurchaseLineStaging.FindSet() THEN BEGIN
                                Amt := ROUND(PurchaseLineStaging."Direct Unit Cost", 0.001, '=');
                                // IF (Amt < recPurchLine."Direct Unit Cost") OR (recPurchLine."Line Amount" > recPurchLineStage."Line Amount") THEN BEGIN
                                // IF recPurchLine."Line Amount" <> PurchaseLineStaging."Line Amount" THEN BEGIN
                                IF recPurchLine."Line Amount" > PurchaseLineStaging."Line Amount" THEN BEGIN
                                    bool := TRUE;
                                    ERROR('You cannot give more than booking cost / VAT  for this Line No. %1, Booking Ref.id %2 and Voucher %3', recPurchLine."Line No.", recPurchLine."Booking ID Filter", recPurchLine."Voucher No Filter");

                                END;
                            END
                            ELSE
                                IF recPurchLine."Customised PO No." = '' THEN
                                    bool := FALSE
                                ELSE begin
                                    PurchaseLineStaging.Reset();
                                    PurchaseLineStaging.SETRANGE("Document No.", recPurchLine."Customised PO No.");
                                    IF PurchaseLineStaging.FindSet() THEN BEGIN
                                        PurchaseLineStaging.SETRANGE("Line No.", recPurchLine."Customised PO Line No.");
                                        IF NOT PurchaseLineStaging.FindSet() THEN
                                            ERROR('Specified Line no. is not exist in the posted document');
                                    END ELSE IF recPurchLine."Customised PO No." <> '' THEN
                                            ERROR('Specified Customised PO No. is not exist in the posted document');
                                END;
                        UNTIL recPurchLine.Next() = 0;
                    IF bool = FALSE THEN;
                    //BEGSuba 08062019
                    // Dhaval Dangar - END - Added on 12/06/2025

                    //BEG.piyush - start
                    recPurchLine.Reset();
                    recPurchLine.SetRange("Document Type", recPurchLine."Document Type"::Invoice);
                    recPurchLine.SetRange("Document No.", Rec."No.");
                    if recPurchLine.FindSet() then
                        repeat
                            PurchaseLineStaging.Reset();
                            PurchaseLineStaging.SetFilter(BookingRef_ID, recPurchLine."Booking ID Filter");
                            if PurchaseLineStaging.FindSet() then begin
                                PurchaseLineStaging.SetFilter("Voucher No Filter", recPurchLine."Voucher No Filter");
                                if PurchaseLineStaging.FindSet() then begin
                                    PurchaseLineStaging.SetFilter("Document No.", recPurchLine."Customised PO No.");
                                    if PurchaseLineStaging.FindSet() then begin
                                        PurchaseLineStaging.SetFilter("Line No.", '%1', recPurchLine."Customised PO Line No.");
                                        if PurchaseLineStaging.FindSet() then begin
                                            GeneralLedgerSetup.Get();
                                            Month := Date2DMY(Rec."Posting Date", 2);
                                            Year := Date2DMY(Rec."Posting Date", 3);
                                            Month_Staging := Date2DMY(PurchaseLineStaging.SRVDTFRM, 2);
                                            Year_Staging := Date2DMY(PurchaseLineStaging.SRVDTFRM, 3);
                                            Month_Setup_To := Date2DMY(GeneralLedgerSetup."Allow Posting To", 2);
                                            Year_Setup_To := Date2DMY(GeneralLedgerSetup."Allow Posting To", 3);
                                            Month_Setup_From := Date2DMY(GeneralLedgerSetup."Allow Posting From", 2);
                                            Year_Setup_From := Date2DMY(GeneralLedgerSetup."Allow Posting From", 3);
                                            if (PurchaseLineStaging.SRVDTFRM >= GeneralLedgerSetup."Allow Posting From") and (PurchaseLineStaging.SRVDTFRM <= GeneralLedgerSetup."Allow Posting To") then
                                                if (Month <> Month_Staging) then
                                                    Error('Purchase Invoice %1 Posting Date is out of range.', Rec."No.");

                                            if (PurchaseLineStaging.SRVDTFRM < GeneralLedgerSetup."Allow Posting From") then
                                                if (Month <> Month_Setup_From) then
                                                    Error('Purchase Invoice %1 Posting Date is out of range.', Rec."No.");
                                        end else
                                            Error('You can not post this purchase invoice %1 since Customised PO Line No. %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Customised PO Line No.");
                                    end else
                                        Error('You can not post this purchase invoice %1 since Customised PO No. %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Customised PO No.");
                                end else
                                    Error('You can not post this purchase invoice %1 since Voucher No Filter %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Voucher No Filter");
                            end else
                                Error('You can not post this purchase invoice %1 since Booking ID Filter %2 is not found in purchase line staging.', Rec."No.", recPurchLine."Booking ID Filter");
                        until recPurchLine.Next() = 0;
                    //BEG.piyush - end



                    CurrPage.SetSelectionFilter(PurchaseHeader);
                    if PurchaseHeader.Count > 1 then begin
                        PurchaseHeader.FindSet();
                        repeat
                            VerifyTotal(PurchaseHeader);
                        until PurchaseHeader.Next() = 0;
                        PurchaseBatchPostMgt.RunWithUI(PurchaseHeader, Rec.Count(), ReadyToPostQst);
                    end else begin
                        VerifyTotal(Rec);
                        Post(CODEUNIT::"Purch.-Post (Yes/No)");
                    end;
                end;
            }
            action(Custom_PostBatch)
            {
                ApplicationArea = All;
                Caption = 'Post and &Print - DAT';
                Visible = false;
                Ellipsis = true;
                Image = PostBatch;
                ToolTip = 'Post several documents at once. A report request window opens where you can specify which documents to post.';


                trigger OnAction()
                var
                    PurchaseHeader: Record "Purchase Header";
                    SelectionFilterManagement: Codeunit SelectionFilterManagement;
                begin
                    VerifyTotal(Rec);
                    CurrPage.SetSelectionFilter(PurchaseHeader);
                    PurchaseHeader.SetFilter("No.", SelectionFilterManagement.GetSelectionFilterForPurchaseHeader(PurchaseHeader));
                    REPORT.RunModal(REPORT::"Batch Post Purchase Invoices", false, true, PurchaseHeader);
                    CurrPage.Update(false);
                end;
            }

        }
        addbefore(Preview_Promoted)
        {

            actionref(Custom_PostAndPrint_Promoted; Custom_PostSelected)
            {
            }
            actionref(Custom_PostBatch_Promoted; Custom_PostBatch)
            {
            }
        }
    }
    var
        recPurchLine: Record "Purchase Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Month: Integer;
        Year: Integer;
        Month_Staging: Integer;
        Year_Staging: Integer;
        Month_Setup_From: Integer;
        Year_Setup_From: Integer;
        Month_Setup_To: Integer;
        Year_Setup_To: Integer;
        bool: Boolean;
        IsOfficeAddin: Boolean;
        Amt: Decimal;
        ReadyToPostQst: Label '@@@=%1 - selected count, %2 - total count;ENU=%1 out of %2 selected invoices are ready for post. \Do you want to continue and post them?', Comment = '%1=PurchaseHeader; %2=Rec.Count()';
}