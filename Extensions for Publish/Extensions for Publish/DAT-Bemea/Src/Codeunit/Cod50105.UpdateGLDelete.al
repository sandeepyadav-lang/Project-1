codeunit 50105 "Update GL Delete"
{
    Permissions = TableData "G/L Register" = rimd;
    TableNo = "Sales Invoice Line";

    trigger OnRun()
    begin
        /*IF Rec.FINDFIRST THEN
          BEGIN
            REPEAT
              recST.RESET;
              recST.SETRANGE(ENTRY_ID,Rec."Entry No.");
              recST.SETRANGE("Posted Document No.",'');
              IF recST.FINDSET THEN BEGIN
                //recST.Sucess := FALSE;
            //    recST."Booked Under Company" := '';
              //  recST.MODIFY;
              END;
            UNTIL Rec.NEXT = 0;
          END;
          */
        Rec.SetRange("Document No.", 'SI651951');
        if Rec.FindSet() then
            repeat
                Rec."Shortcut Dimension 1 Code" := 'DA_UAE';
                Rec."Shortcut Dimension 2 Code" := 'FIT_UAE';
                Rec."VAT %" := 5;
                Rec."Qty. per Unit of Measure" := 1;
                Rec.Modify();
            until Rec.Next() = 0;
    end;

    var
        recGl: Record "G/L Entry";
        recGLREG: Record "G/L Register";
        recVat: Record "Customized VAT Setup";
        VATPostingSetup: Record "VAT Posting Setup";
        recST: Record "Staging Table";
        CalculatedAmt: Decimal;
}