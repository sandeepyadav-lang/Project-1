codeunit 50106 "delete temp"
{
    Permissions = TableData "Purchase Line - Staging" = rimd;
    TableNo = "Purchase Line - Staging";

    trigger OnRun()
    begin
        /*
        rec.RESET;
        rec.SETRANGE("Document No.",'106002');
        IF rec.FINDSET THEN BEGIN
          rec."Buy-from Vendor No." := 'SHA501';
        rec.MODIFY;
        MESSAGE('done');
        END;
        
        Rec.SETRANGE("Posting Date",070319D);
        IF Rec.FINDSET THEN
        BEGIN
          REPEAT
          Rec."Posting Date" := 053119D;
          Rec.MODIFY;
        UNTIL Rec.NEXT = 0;
        END;
        
        Rec.SETRANGE("Document Type",Rec."Document Type"::Order);
        Rec.SETRANGE(Posted,FALSE);
        IF Rec.FINDSET THEN
        MODIFYALL("Location Code",'OMAN');
        
        MESSAGE(FORMAT(COMPANYNAME));
        MESSAGE('Done');
        */

    end;

    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
}