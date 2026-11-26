report 50120 "Process Only Report"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Purchase Header - Staging"; "Purchase Header - Staging")
        {
            RequestFilterFields = "No.";

            trigger OnAfterGetRecord()
            begin
                //"Purchase Line - Staging"."Direct Unit Cost"      :=  "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Line Amount"                :=  "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Amount Including VAT"  :=  "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Unit Cost (LCY)" := "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Outstanding Amount" := "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Outstanding Amount (LCY)" := "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."VAT Base Amount" := "Purchase Line - Staging"."Amt. Deferred Not Invoiced";
                //"Purchase Line - Staging"."Outstanding Amt. Ex. VAT (LCY)" := "Purchase Line - Staging"."Amt. Rcd. Not Invoiced";
                //"Purchase Line - Staging".MODIFY;
                //"Purchase Header - Staging".Posted := TRUE;
                //"Purchase Header - Staging".MODIFY;
                //"Purchase Line - Staging".DELETE;

                //"Purchase Line - Staging"."Staging Amount":= "Purchase Line - Staging".Amount + "Purchase Line - Staging"."Customised Tax Amount";

                //"Purchase Line - Staging"."Stag Entry_ID":= 1;
                //"Purchase Line - Staging".MODIFY;

                //"G/L Register"."User ID":= 'TCILDMC\124224';
                //"G/L Register".MODIFY;

                //IF "G/L Entry"."Entry No."= 62578 THEN BEGIN
                //Customer.VALIDATE("VAT Bus. Posting Group" ,'DXB');
                //Customer.MODIFY;
                /*
                
                "Cust. Ledger Entry"."Agent Reference" := "Cust. Ledger Entry"."Document No.";
                "Cust. Ledger Entry"."Document No." := "Cust. Ledger Entry"."External Document No.";
                */


                /*
                IF "Cust. Ledger Entry"."Document Type"=  "Cust. Ledger Entry"."Document Type"::" " THEN
                 "Cust. Ledger Entry"."Document Type" := "Cust. Ledger Entry"."Document Type"::Payment;
                "Cust. Ledger Entry".MODIFY;
                */

                //today  updation 24 mar 2019
                /*
                IF ("Cust. Ledger Entry".Open=TRUE) AND ("Cust. Ledger Entry"."Document No."='') AND ("Cust. Ledger Entry"."Agent Reference"<>'OPBAL-CU1')THEN BEGIN
                IF "Cust. Ledger Entry"."Agent Reference"<>'' THEN
                "Cust. Ledger Entry"."Document No." := "Cust. Ledger Entry"."Agent Reference";
                "Cust. Ledger Entry".MODIFY;
                END;
                */
                /*
                IF ("Cust. Ledger Entry".Open=TRUE) AND ("Cust. Ledger Entry"."Agent Reference"<>'OPBAL-CU1')AND ("Cust. Ledger Entry"."External Document No."<>'')THEN BEGIN
                IF "Cust. Ledger Entry"."Agent Reference"<>'' THEN BEGIN
                "Cust. Ledger Entry"."Document No." := "Cust. Ledger Entry"."Agent Reference";
                "Cust. Ledger Entry".MODIFY;
                MESSAGE(FORMAT("Cust. Ledger Entry"."Customer No."));
                END;
                END;
                */
                /*
                IF ("Cust. Ledger Entry"."Agent Reference"<>'OPBAL-CU1')THEN
                IF "Cust. Ledger Entry"."Agent Reference"<>'' THEN BEGIN
                recDetCusLedEnt.RESET;
                
                recDetCusLedEnt.SETRANGE("Cust. Ledger Entry No.","Cust. Ledger Entry"."Entry No.");
                recDetCusLedEnt.SETRANGE("Customer No.","Cust. Ledger Entry"."Customer No.");
                IF recDetCusLedEnt.FINDSET THEN BEGIN
                IF recDetCusLedEnt."Document No."='' THEN
                   recDetCusLedEnt."Document No." := "Cust. Ledger Entry"."Document No.";
                recDetCusLedEnt.MODIFY;
                END;
                END;
                */
                //today  updation 24 Mar 19

            end;

            trigger OnPostDataItem()
            begin
                Message('OK');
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

    trigger OnPreReport()
    begin
        /*
        RecDefHdr.RESET;
        RecDefHdr.SETFILTER(RecDefHdr."No.",'%1..%2','OPVCH-000001','OPVCH-013373');
        IF RecDefHdr.FINDSET THEN BEGIN
        
        MESSAGE(FORMAT(RecDefHdr.COUNT));
        
         REPEAT
           //RecDefHdr."Document Date" := RecDefHdr.TRX_Date;
           //RecDefHdr.TRX_Date := RecDefHdr.SRVDTFRM;
           RecDefHdr.SRVDTFRM := RecDefHdr."Document Date";
           RecDefHdr.MODIFY;
           UNTIL RecDefHdr.NEXT=0;
        END;
        */

        PurchaseLineStaging.Reset();
        PurchaseLineStaging.SetFilter(PurchaseLineStaging."Document No.", '%1..%2', 'OPVCH-000001', 'OPVCH-013373');
        if PurchaseLineStaging.FindSet() then begin
            Message(Format(PurchaseLineStaging.Count));
            repeat
                //RecDefLine."Order Date" := RecDefLine.TRX_Date;
                //RecDefLine.TRX_Date := RecDefLine.SRVDTFRM;
                PurchaseLineStaging.SRVDTFRM := PurchaseLineStaging."Order Date";
                PurchaseLineStaging.Modify();
            until PurchaseLineStaging.Next() = 0;
        end;
    end;

    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
}