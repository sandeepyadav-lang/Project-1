codeunit 50104 DateCorrection
{

    trigger OnRun()
    begin
        /*
        IF comp.FINDSET THEN
          REPEAT
            IF NOT(COMPANYNAME=comp.Name) THEN
              compinfo.CHANGECOMPANY(comp.Name);
            compinfo.GET;
            compinfo."Demo Company":=FALSE;
            compinfo.MODIFY;
            UNTIL comp.NEXT=0;
        
        MESSAGE('done');
        
        detCust.SETRANGE("Entry Type",detCust."Entry Type"::Application);
        detCust.SETRANGE("Document No.",'OPBAL-CU1');
        detCust.SETRANGE("Posting Date",022819D);
        IF detCust.FINDSET THEN
        detCust.MODIFYALL("Posting Date",030119D);
        */

    end;

    var
        compinfo: Record "Company Information";
        comp: Record Company;
        detCust: Record "Detailed Cust. Ledg. Entry";
}