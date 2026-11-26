report 50119 vendedupdate
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
        {

            trigger OnAfterGetRecord()
            begin
                /*
                IF "Vendor Ledger Entry"."External Document No." <>'' THEN BEGIN
                  "Vendor Ledger Entry"."Agent Reference" := "Vendor Ledger Entry"."Document No.";
                  "Vendor Ledger Entry"."Document No." := "Vendor Ledger Entry"."External Document No.";
                
                recDetLedEnt.RESET;
                recDetLedEnt.SETRANGE("Vendor Ledger Entry No.","Vendor Ledger Entry"."Entry No.");
                recDetLedEnt.SETRANGE("Vendor No.","Vendor No.");
                IF recDetLedEnt.FINDSET THEN BEGIN
                  REPEAT
                
                  recDetLedEnt."Document No.":= "Vendor Ledger Entry"."External Document No.";
                recDetLedEnt.MODIFY;
                UNTIL recDetLedEnt.NEXT=0;
                "Vendor Ledger Entry".MODIFY;
                END;
                END;
                */

            end;

            trigger OnPostDataItem()
            begin
                Message('Done');
            end;

            trigger OnPreDataItem()
            begin
                /*
                "Vendor Ledger Entry".SETFILTER("Vendor Ledger Entry"."Document No.",'OPBAL-VE1');
                //"Vendor Ledger Entry".SETFILTER("Vendor Ledger Entry"."Agent Reference",'OPBAL-VE1');
                //"Vendor Ledger Entry".SETRANGE("Entry No.",24273);
                "Vendor Ledger Entry".SETRANGE("Vendor Ledger Entry"."Document Type","Vendor Ledger Entry"."Document Type"::" ");
                "Vendor Ledger Entry".SETRANGE("Vendor Ledger Entry".Open,TRUE);
                //"Vendor Ledger Entry".SETFILTER("Vendor Ledger Entry"."Remaining Amount",'>%1',0);
                MESSAGE(FORMAT("Vendor Ledger Entry".COUNT));
                */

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
}