codeunit 50101 "Customised Purch. - Post"
{
    TableNo = "Purchase Header - Staging";

    trigger OnRun()
    begin
        StagPurchHdr.COPY(Rec);
        Code();
        Rec := StagPurchHdr;
    end;

    var
        StagPurchHdr: Record "Purchase Header - Staging";

    local procedure "Code"()
    var
        GenJnlLine: Record "Gen. Journal Line";
        ItemJnlLine: Record "Item Journal Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
    begin
        //We cant add any testfield or Windows Dialog. Becuase Purchase Order process run through Job queue

        //Create try function for posting all scenarios. If Posting fail to due any error. Add that error text to Customised Purch. Hdr's field
        //Create new field like, Error text for now. We will change it as per the client suggestion.

        PurchaseLineStaging.Reset();
        PurchaseLineStaging.SETRANGE("Document Type", StagPurchHdr."Document Type");
        PurchaseLineStaging.SETRANGE("Document No.", StagPurchHdr."No.");
        IF PurchaseLineStaging.FindFirst() THEN
            REPEAT
                if StagPurchHdr."Create G/L Entries" then begin

                    CreateGenJnlLines(PurchaseLineStaging, GenJnlLine, StagPurchHdr);
                    //GenJnlPostLine.RunWithCheck(GenJnlLine);
                    CreateTaxJnlLines(PurchaseLineStaging, GenJnlLine, StagPurchHdr);

                    CreateItemJnlLines(PurchaseLineStaging, ItemJnlLine, StagPurchHdr);
                end;
                PurchaseLineStaging.Posted := TRUE;
                PurchaseLineStaging.Modify();
            //ItemJnlPostLine.RunWithCheck(ItemJnlLine);
            UNTIL PurchaseLineStaging.Next() = 0;
        StagPurchHdr.Posted := TRUE;
        StagPurchHdr.Modify();
    end;

    local procedure CreateGenJnlLines(var PurchaseLineStaging: Record "Purchase Line - Staging"; var GenJnlLine: Record "Gen. Journal Line"; var PurchaseHeaderStaging: Record "Purchase Header - Staging")
    var
        Item: Record Item;
        GenJournalTemplate: Record "Gen. Journal Template";
        // Dhaval Dangar
        // NoSeriesManagement: Codeunit NoSeriesManagement;
        // Dhaval Dangar

        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        NextDocNo: Code[50];
    begin
        ///////////////////////
        //Gen Jl Lines for Item's accounts
        ////////////////
        GenJnlLine.Reset();
        GenJnlLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJnlLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();
        /*GenJournalTemplate.RESET;
        GenJournalTemplate.SETRANGE(Name,'GENERAL');
        IF GenJournalTemplate.FINDFIRST THEN
          NextDocNo := NoSeriesManagement.GetNextNo(GenJournalTemplate."No. Series",TODAY,TRUE);
        */
        CLEAR(Item);
        Item.GET(PurchaseLineStaging."No.");
        GenJnlLine.Init();
        GenJnlLine.VALIDATE("Journal Template Name", 'GENERAL');
        GenJnlLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.VALIDATE("Document No.", PurchaseHeaderStaging."No.");
        GenJnlLine."Line No." := 10000;
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::Order THEN
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice
        ELSE
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::"Credit Memo";
        GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
        GenJnlLine."Account No." := Item."GL Account No.";
        GenJnlLine.VALIDATE("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
        GenJnlLine."Bal. Account No." := Item."Deferred GL Account No.";
        GenJnlLine.VALIDATE("Posting Date", PurchaseHeaderStaging."Posting Date");
        //BEGNIYAZ
        GenJnlLine.VALIDATE(TRX_Date, PurchaseHeaderStaging.TRX_Date);
        GenJnlLine.VALIDATE(SRVDTFRM, PurchaseHeaderStaging.SRVDTFRM);
        GenJnlLine.VALIDATE("Agent Reference", PurchaseHeaderStaging."Agent Reference");
        GenJnlLine.VALIDATE("Booking ID Filter", PurchaseHeaderStaging."Booking ID Filter");
        GenJnlLine.VALIDATE("From Template", PurchaseHeaderStaging."From Template");    //Pradeep@BEG---24/12/2020
        //BEGNIYAZ
        //Pradeep@BEG----07/12/2020-----Start
        GenJnlLine.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
        GenJnlLine.VALIDATE("Customer/Supplier Name", PurchaseHeaderStaging."Buy-from Vendor Name");
        //Pradeep@BEG----07/12/2020-----End
        GenJnlLine.VALIDATE("Gen. Bus. Posting Group", PurchaseLineStaging."Gen. Bus. Posting Group");
        GenJnlLine.VALIDATE("Gen. Posting Type", GenJnlLine."Gen. Posting Type"::Purchase);
        GenJnlLine.VALIDATE("Gen. Prod. Posting Group", PurchaseLineStaging."Gen. Prod. Posting Group");
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
            GenJnlLine.VALIDATE(Amount, -(PurchaseLineStaging.Amount))
        ELSE
            GenJnlLine.VALIDATE(Amount, PurchaseLineStaging.Amount);
        GenJnlLine.VALIDATE("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
        GenJnlLine.VALIDATE("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
        GenJnlLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
        GenJnlLine.VALIDATE("Staging Line No.", PurchaseLineStaging."Line No.");
        GenJnlLine.INSERT(TRUE);

        GenJnlPostLine.RunWithCheck(GenJnlLine);
    end;

    local procedure CreateItemJnlLines(var PurchaseLineStaging: Record "Purchase Line - Staging"; var ItemJnlLine: Record "Item Journal Line"; var PurchaseHeaderStaging: Record "Purchase Header - Staging")
    var
        ItemJournalBatch: Record "Item Journal Batch";
        Item: Record Item;
        // Dhaval Dangar
        // NoSeriesManagement: Codeunit NoSeriesManagement;
        // Dhaval Dangar
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
    begin
        CLEAR(Item);
        IF Item.GET(PurchaseLineStaging."No.") THEN BEGIN
            IF Item.Type = Item.Type::Service THEN
                EXIT;
        END ELSE
            EXIT;


        ItemJnlLine.Reset();
        ItemJnlLine.SETRANGE("Journal Template Name", 'ITEM');
        ItemJnlLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        ItemJnlLine.DeleteAll();


        ItemJournalBatch.GET('ITEM', 'DEFAULT');
        ItemJnlLine.Init();
        ItemJnlLine.VALIDATE("Journal Template Name", 'ITEM');
        ItemJnlLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        //ItemJnlLine.VALIDATE("Document No.",NoSeriesManagement.GetNextNo(ItemJournalBatch."No. Series",TODAY,TRUE));
        ItemJnlLine.VALIDATE("Document No.", PurchaseHeaderStaging."No.");
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::"Negative Adjmt.")
        ELSE
            ItemJnlLine.VALIDATE("Entry Type", ItemJnlLine."Entry Type"::"Positive Adjmt.");
        ItemJnlLine.VALIDATE("Line No.", 10000);
        //ItemJnlLine.VALIDATE("No.",PurchaseLineStaging."No.");
        ItemJnlLine.VALIDATE("Item No.", PurchaseLineStaging."No.");
        ItemJnlLine.VALIDATE("Posting Date", PurchaseHeaderStaging."Posting Date");
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN BEGIN
            ItemJnlLine.VALIDATE(Quantity, PurchaseLineStaging."Return Qty. to Ship");
            ItemJnlLine.VALIDATE("Quantity (Base)", PurchaseLineStaging."Return Qty. to Ship (Base)");
        END ELSE BEGIN
            ItemJnlLine.VALIDATE(Quantity, PurchaseLineStaging."Qty. to Receive");
            ItemJnlLine.VALIDATE("Quantity (Base)", PurchaseLineStaging."Qty. to Receive (Base)");
        END;
        ItemJnlLine.VALIDATE("Location Code", PurchaseLineStaging."Location Code");
        ItemJnlLine.VALIDATE(Amount, PurchaseLineStaging."Line Amount");
        ItemJnlLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
        ItemJnlLine.Insert();
        ItemJnlPostLine.RunWithCheck(ItemJnlLine);
        /*
        IF  THEN BEGIN
          PurchaseLineStaging."Qty. to Receive" := 0;
          PurchaseLineStaging."Qty. to Receive (Base)" := 0;
          PurchaseLineStaging."Quantity Received" := PurchaseLineStaging.Quantity;
          PurchaseLineStaging."Qty. Received (Base)" := PurchaseLineStaging."Quantity (Base)";
        END;
        */
        //Update Qty.Received and Received Base on Purcahse Line-Staging Table and Add Bool field on Staging Purch Document as CLOSED.

    end;

    local procedure CreateTaxJnlLines(var PurchaseLineStaging: Record "Purchase Line - Staging"; var GenJnlLine: Record "Gen. Journal Line"; var PurchaseHeaderStaging: Record "Purchase Header - Staging")
    var
        Item: Record Item;
        GenJournalTemplate: Record "Gen. Journal Template";
        // Dhaval Dangar
        // NoSeriesManagement: Codeunit NoSeriesManagement;
        // Dhaval Dangar
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        NextDocNo: Code[50];
    begin
        GenJnlLine.Reset();
        GenJnlLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJnlLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();
        /*
        GenJournalTemplate.RESET;
        GenJournalTemplate.SETRANGE(Name,'GENERAL');
        IF GenJournalTemplate.FINDFIRST THEN
          NextDocNo := NoSeriesManagement.GetNextNo(GenJournalTemplate."No. Series",TODAY,TRUE);
        */
        CLEAR(Item);
        Item.GET(PurchaseLineStaging."No.");
        GenJnlLine.Init();
        GenJnlLine.VALIDATE("Journal Template Name", 'GENERAL');
        GenJnlLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.VALIDATE("Document No.", PurchaseHeaderStaging."No.");
        GenJnlLine."Line No." := 10000;
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::Order THEN
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice
        ELSE
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::"Credit Memo";
        GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
        GenJnlLine."Account No." := Item."Tax GL Account No.";
        GenJnlLine.VALIDATE("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
        GenJnlLine."Bal. Account No." := Item."Deferred Tax GL Account No.";
        GenJnlLine.VALIDATE("Posting Date", PurchaseHeaderStaging."Posting Date");
        //BEGNIYAZ
        GenJnlLine.VALIDATE(TRX_Date, PurchaseHeaderStaging.TRX_Date);
        GenJnlLine.VALIDATE(SRVDTFRM, PurchaseHeaderStaging.SRVDTFRM);
        GenJnlLine.VALIDATE("Agent Reference", PurchaseHeaderStaging."Agent Reference");
        GenJnlLine.VALIDATE("Booking ID Filter", PurchaseHeaderStaging."Booking ID Filter");
        GenJnlLine.VALIDATE("From Template", PurchaseHeaderStaging."From Template");    //Pradeep@BEG---24/12/2020
        //BEGNIYAZ
        GenJnlLine.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");   //Pradeep@BEG--07/12/2020
        GenJnlLine.VALIDATE("Customer/Supplier Name", PurchaseHeaderStaging."Buy-from Vendor Name");  //Pradeep@BEG---07/12/2020
        GenJnlLine.VALIDATE("Gen. Bus. Posting Group", PurchaseLineStaging."Gen. Bus. Posting Group");
        GenJnlLine.VALIDATE("Gen. Posting Type", GenJnlLine."Gen. Posting Type"::Purchase);
        GenJnlLine.VALIDATE("Gen. Prod. Posting Group", PurchaseLineStaging."Gen. Prod. Posting Group");

        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::Percentage THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -(PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity)))
            ELSE
                GenJnlLine.VALIDATE(Amount, PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));

        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount" THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -(PurchaseLineStaging."Customised Tax Amount"))
            ELSE
                GenJnlLine.VALIDATE(Amount, PurchaseLineStaging."Customised Tax Amount");

        //BEGViki23March19
        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::Straight THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -(PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity)))
            ELSE
                GenJnlLine.VALIDATE(Amount, PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));

        //BEGViki23March19
        GenJnlLine.VALIDATE("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
        GenJnlLine.VALIDATE("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
        GenJnlLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
        GenJnlLine.VALIDATE("Staging Line No.", PurchaseLineStaging."Line No.");
        IF GenJnlLine.Amount <> 0 THEN BEGIN
            GenJnlLine.INSERT(TRUE);
            GenJnlPostLine.RunWithCheck(GenJnlLine);
        END;
    end;

    // [Scope('Internal')]
    procedure GetDefferalLines(PurchaseLine: Record "Purchase Line")
    var
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchHeader: Record "Purchase Header";
        GetDefferalLines: Page "Get Defferal Lines";
    begin

        PurchHeader.GET(PurchaseLine."Document Type", PurchaseLine."Document No.");
        PurchHeader.TESTFIELD("Document Type", PurchHeader."Document Type"::Invoice);
        PurchHeader.TESTFIELD(Status, PurchHeader.Status::Open);

        PurchaseLineStaging.SETCURRENTKEY("Pay-to Vendor No.");
        PurchaseLineStaging.FILTERGROUP(2);
        //PurchaseLineStaging.SETRANGE("Pay-to Vendor No.",PurchHeader."Pay-to Vendor No."); //BEGSuba
        PurchaseLineStaging.SETRANGE("Buy-from Vendor No.", PurchHeader."Buy-from Vendor No.");
        PurchaseLineStaging.SETRANGE(Posted, TRUE);
        PurchaseLineStaging.SETRANGE(Invoiced, FALSE);
        PurchaseLineStaging.SetRange(Reversed, false);
        //PurchaseLineStaging.FILTERGROUP(2);
        //PurchaseLineStaging.SETFILTER("Qty. Rcd. Not Invoiced",'<>0');
        //PurchaseLineStaging.SETRANGE("Currency Code",PurchHeader."Currency Code");

        GetDefferalLines.SETTABLEVIEW(PurchaseLineStaging);
        GetDefferalLines.LOOKUPMODE := TRUE;
        //GetReceipts.SetPurchHeader(PurchHeader);
        GetDefferalLines.SetInvoiceNo(PurchHeader."No.");
        GetDefferalLines.RunModal();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purch. Inv. Line", 'OnAfterInitFromPurchLine', '', false, false)]
    local procedure UpdateCustomisedPOLinesAsInvoice(PurchInvHeader: Record "Purch. Inv. Header"; PurchLine: Record "Purchase Line"; var PurchInvLine: Record "Purch. Inv. Line")
    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
        Item: Record Item;
        GLEntry: Record "G/L Entry";
        CalculatedAmt: Decimal;
    begin
        PurchaseLineStaging.Reset();
        PurchaseLineStaging.SETRANGE("Document No.", PurchLine."Customised PO No.");
        PurchaseLineStaging.SETRANGE("Line No.", PurchLine."Customised PO Line No.");
        IF PurchaseLineStaging.FindFirst() THEN BEGIN
            PurchaseLineStaging.VALIDATE("Invoiced Amount", PurchaseLineStaging."Invoiced Amount" + PurchLine.Amount);
            PurchaseLineStaging."Customised Tax Amount" := PurchaseLineStaging."Customised Tax Amount" - (PurchLine."Amount Including VAT" - PurchLine."Line Amount");// (PurchLine."Tax Deferred Not Invoiced"); //BEGSuba 08282019
            PurchaseLineStaging."Invoice Tax Deferred" += (PurchLine."Amount Including VAT" - PurchLine."Line Amount");//BEGSuba 08282019
            PurchaseLineStaging.Modify();
            /* IF PurchLine."Document Type" = PurchLine."Document Type"::"Credit Memo" THEN
               BEGIN
                   PurchaseLineStaging.VALIDATE("Invoiced Amount",PurchaseLineStaging."Invoiced Amount" - PurchLine.Amount);
                   PurchaseLineStaging."Customised Tax Amount" := PurchaseLineStaging."Customised Tax Amount" + (PurchLine."Amount Including VAT"- PurchLine."Line Amount");// (PurchLine."Tax Deferred Not Invoiced"); //BEGSuba 08282019
                   PurchaseLineStaging."Invoice Tax Deferred" -=  (PurchLine."Amount Including VAT"- PurchLine."Line Amount");//BEGSuba 08282019
               END;
           */

            /*// BEGsuba - START
            CalculatedAmt := 0;
           CASE PurchaseLineStaging."VAT Calculation Based" OF
               PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount":
                 BEGIN
                   CalculatedAmt := ((PurchaseLineStaging."Staging Amount" / PurchaseLineStaging.Quantity)-PurchaseLineStaging."Fixed Amount VAT")/((100+PurchaseLineStaging."Customised VAT %")/100);
                  PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred",((CalculatedAmt*PurchaseLineStaging."Customised VAT %")/100) * PurchaseLineStaging.Quantity);
                 END;

                  PurchaseLineStaging."VAT Calculation Based"::Percentage:
                 BEGIN
                   IF (PurchaseLineStaging."Base Percentage"  = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) THEN BEGIN
                    PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred",PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                   END ELSE IF (PurchaseLineStaging."Base Percentage"  <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) THEN BEGIN
                    PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred",PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                   END;
                   END;

             PurchaseLineStaging."VAT Calculation Based"::Straight:
               BEGIN
                   IF (PurchaseLineStaging."Base Percentage"  = 0) AND (PurchaseLineStaging."Reverse VAT Percentage" = 0) THEN BEGIN

                     PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred",PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                   END ELSE IF (PurchaseLineStaging."Base Percentage"  <> 0) AND (PurchaseLineStaging."Reverse VAT Percentage" <> 0) THEN BEGIN
                     PurchaseLineStaging.VALIDATE(PurchaseLineStaging."Total Tax Deferred",PurchaseLineStaging."Staging Amount" - (PurchaseLineStaging."Direct Unit Cost" * PurchaseLineStaging.Quantity));
                   END;
                END;
             END;
           //BEGSuba - end;
           */






            CLEAR(Item);
            Item.GET(PurchaseLineStaging."No.");
            GLEntry.Reset();
            GLEntry.SETRANGE("Document No.", PurchaseLineStaging."Document No.");
            GLEntry.SETRANGE("G/L Account No.", Item."Deferred GL Account No.");
            IF GLEntry.FindFirst() THEN
                IF PurchaseLineStaging."Invoiced Amount" = ABS(GLEntry.Amount) THEN
                    PurchaseLineStaging.Invoiced := TRUE;
            PurchaseLineStaging.Modify();
        END;

    end;

    [EventSubscriber(ObjectType::Codeunit, Database::"BOM Component", 'OnAfterPostPurchaseDoc', '', false, false)]
    local procedure ReverseCustomisedPurchTaxs(var PurchaseHeader: Record "Purchase Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; PurchRcpHdrNo: Code[20]; RetShptHdrNo: Code[20]; PurchInvHdrNo: Code[20]; PurchCrMemoHdrNo: Code[20])
    var
        PurchInvLine: Record "Purch. Inv. Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        Item: Record Item;
        GLEntry: Record "G/L Entry";
        GenJournalLine: Record "Gen. Journal Line";
        PurchaseLine: Record "Purchase Line";
        PurchInvHeader: Record "Purch. Inv. Header";
    begin

        //PurchaseLine.SETRANGE("Document No.",PurchHeader."No.");
        //IF PurchaseLine.FINDFIRST THEN;

        //MESSAGE(PurchaseLine."Customised PO No.");
        PurchInvHeader.Reset();
        PurchInvHeader.SETRANGE("No.", PurchInvHdrNo);
        IF PurchInvHeader.FindFirst() THEN BEGIN
            PurchInvLine.Reset();
            PurchInvLine.SETRANGE("Document No.", PurchInvHeader."No.");
            IF PurchInvLine.FindFirst() THEN
                REPEAT
                    //MESSAGE(PurchInvLine."Customised PO No.");
                    IF PurchInvLine."Customised PO No." <> '' THEN BEGIN
                        PurchaseLineStaging.Reset();
                        PurchaseLineStaging.SETRANGE("Document No.", PurchInvLine."Customised PO No.");
                        PurchaseLineStaging.SETRANGE("Line No.", PurchInvLine."Customised PO Line No.");
                        IF PurchaseLineStaging.FindFirst() THEN
                            REPEAT
                                CLEAR(Item);
                                Item.GET(PurchaseLineStaging."No.");
                                // CreateGnJnlReverseTax(Item,PurchaseLineStaging,PurchInvHeader."No.",PurchInvHeader."Posting Date",PurchInvLine."Direct Unit Cost");
                                CreateGnJnlReverseTax(Item, PurchaseLineStaging, PurchInvHeader."No.", PurchInvHeader."Posting Date", PurchInvLine.Amount);
                            UNTIL PurchaseLineStaging.Next() = 0;
                    END;
                UNTIL PurchInvLine.Next() = 0;
        END;
    end;

    local procedure CreateGnJnlReverseTax(Item: Record Item; PurchaseLineStaging: Record "Purchase Line - Staging"; DocNo: Code[50]; PostingDate: Date; PurchLineCost: Decimal)
    var
        GenJnlLine: Record "Gen. Journal Line";
        GenJournalTemplate: Record "Gen. Journal Template";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        // Dhaval Dangar
        // NoSeriesManagement: Codeunit NoSeriesManagement;
        // Dhaval Dangar
        GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line";
        NextDocNo: Code[50];
    begin
        CLEAR(PurchaseHeaderStaging);
        PurchaseHeaderStaging.GET(PurchaseLineStaging."Document Type", PurchaseLineStaging."Document No.");
        GenJnlLine.Reset();
        GenJnlLine.SETRANGE("Journal Template Name", 'GENERAL');
        GenJnlLine.SETRANGE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.DeleteAll();
        /*
        GenJournalTemplate.RESET;
        GenJournalTemplate.SETRANGE(Name,'GENERAL');
        IF GenJournalTemplate.FINDFIRST THEN
          NextDocNo := NoSeriesManagement.GetNextNo(GenJournalTemplate."No. Series",TODAY,TRUE);
        */
        CLEAR(Item);
        Item.GET(PurchaseLineStaging."No.");
        GenJnlLine.Init();
        GenJnlLine.VALIDATE("Journal Template Name", 'GENERAL');
        GenJnlLine.VALIDATE("Journal Batch Name", 'DEFAULT');
        GenJnlLine.VALIDATE("Document No.", DocNo);
        GenJnlLine."Line No." := 10000;
        IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::Order THEN
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::Invoice
        ELSE
            GenJnlLine."Document Type" := GenJnlLine."Document Type"::"Credit Memo";
        GenJnlLine.VALIDATE("Account Type", GenJnlLine."Account Type"::"G/L Account");
        GenJnlLine."Account No." := Item."Deferred Tax GL Account No.";
        GenJnlLine.VALIDATE("Bal. Account Type", GenJnlLine."Bal. Account Type"::"G/L Account");
        GenJnlLine."Bal. Account No." := Item."Tax GL Account No.";
        GenJnlLine.VALIDATE("Posting Date", PostingDate);
        GenJnlLine.VALIDATE("Gen. Bus. Posting Group", PurchaseLineStaging."Gen. Bus. Posting Group");
        GenJnlLine.VALIDATE("Gen. Posting Type", GenJnlLine."Gen. Posting Type"::Purchase);
        GenJnlLine.VALIDATE("Gen. Prod. Posting Group", PurchaseLineStaging."Gen. Prod. Posting Group");
        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::Percentage THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -((PurchLineCost * (PurchaseLineStaging."Staging Amount" - PurchaseLineStaging.Amount)) / PurchaseLineStaging.Amount))
            ELSE
                GenJnlLine.VALIDATE(Amount, ((PurchLineCost * (PurchaseLineStaging."Staging Amount" - PurchaseLineStaging.Amount)) / PurchaseLineStaging.Amount));

        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount" THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -((PurchLineCost * (PurchaseLineStaging."Customised Tax Amount")) / PurchaseLineStaging.Amount))
            ELSE
                GenJnlLine.VALIDATE(Amount, ((PurchLineCost * (PurchaseLineStaging."Customised Tax Amount")) / PurchaseLineStaging.Amount));

        //BEGViki04April19
        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::Straight THEN
            IF PurchaseHeaderStaging."Document Type" = PurchaseHeaderStaging."Document Type"::"Credit Memo" THEN
                GenJnlLine.VALIDATE(Amount, -((PurchLineCost * (PurchaseLineStaging."Staging Amount" - PurchaseLineStaging.Amount)) / PurchaseLineStaging.Amount))
            ELSE
                GenJnlLine.VALIDATE(Amount, ((PurchLineCost * (PurchaseLineStaging."Staging Amount" - PurchaseLineStaging.Amount)) / PurchaseLineStaging.Amount));
        //BEGViki04April19
        //Pradeep@BEG---07/12/2020----Start
        GenJnlLine.VALIDATE("Booking ID Filter", PurchaseLineStaging.BookingRef_ID);
        GenJnlLine.VALIDATE(TRX_Date, PurchaseLineStaging.TRX_Date);
        GenJnlLine.VALIDATE(SRVDTFRM, PurchaseLineStaging.SRVDTFRM);
        GenJnlLine.VALIDATE("Agent Reference", PurchaseLineStaging."Agent Reference");
        GenJnlLine.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
        GenJnlLine.VALIDATE("Staging Line No.", PurchaseLineStaging."Line No.");
        GenJnlLine.VALIDATE("Customer/Supplier Name", PurchaseHeaderStaging."Buy-from Vendor Name");
        GenJnlLine.VALIDATE("From Template", PurchaseHeaderStaging."From Template");    //Pradeep@BEG---24/12/2020
        //Pradeep@BEG---07/12/2020----End
        GenJnlLine.VALIDATE("VAT Bus. Posting Group", PurchaseLineStaging."VAT Bus. Posting Group");
        GenJnlLine.VALIDATE("VAT Prod. Posting Group", PurchaseLineStaging."VAT Prod. Posting Group");
        GenJnlLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
        IF GenJnlLine.Amount <> 0 THEN BEGIN
            GenJnlLine.INSERT(TRUE);
            GenJnlPostLine.RunWithCheck(GenJnlLine);
        END;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnAfterPurchCrMemoLineInsert, '', false, false)]
    local procedure UpdateCustomisedPOLinesAsCR(var PurchCrMemoLine: Record "Purch. Cr. Memo Line"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var PurchLine: Record "Purchase Line")
    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
        Item: Record Item;
        GLEntry: Record "G/L Entry";
        CalculatedAmt: Decimal;
    begin
        IF PurchCrMemoLine.Quantity <> 0 THEN BEGIN
            PurchaseLineStaging.Reset();
            PurchaseLineStaging.SETRANGE("Document No.", PurchLine."Customised PO No.");
            PurchaseLineStaging.SETRANGE("Line No.", PurchLine."Customised PO Line No.");
            IF PurchaseLineStaging.FindFirst() THEN BEGIN
                PurchaseLineStaging.VALIDATE("Invoiced Amount", PurchaseLineStaging."Invoiced Amount" - (PurchLine.Amount * -1));
                PurchaseLineStaging."Customised Tax Amount" := ABS(PurchaseLineStaging."Customised Tax Amount" + ((PurchLine."Amount Including VAT" - PurchLine."Line Amount")) * -1);// (PurchLine."Tax Deferred Not Invoiced"); //BEGSuba 08282019
                PurchaseLineStaging."Invoice Tax Deferred" := ABS(PurchaseLineStaging."Invoice Tax Deferred" - ((PurchLine."Amount Including VAT" - PurchLine."Line Amount")) * -1);//BEGSuba 08282019
                PurchaseLineStaging.Modify();
            END;
        END;
    end;
}