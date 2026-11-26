reportextension 50103 "Check_DAT" extends Check
{
    // LOCAL PROCEDURE fnNumber2Text(VAR NoText: ARRAY[2] OF Text[80]; VAR No: Decimal; VAR NoTextIndex: Integer);
    // VAR
    //     PrintExponent: Boolean;
    //     Ones: Integer;
    //     Tens: Integer;
    //     Hundreds: Integer;
    //     Exponent: Integer;
    // BEGIN
    //     //PTA-
    //     IF No < 1 THEN
    //         EXIT;

    //     FOR Exponent := 4 DOWNTO 1 DO BEGIN
    //         PrintExponent := FALSE;
    //         Ones := No DIV POWER(1000, Exponent - 1);
    //         Hundreds := Ones DIV 100;
    //         Tens := (Ones MOD 100) DIV 10;
    //         Ones := Ones MOD 10;
    //         IF Hundreds > 0 THEN BEGIN
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Hundreds]);
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, Text027Lbl);
    //         END;
    //         IF Tens >= 2 THEN BEGIN
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, TensText[Tens]);
    //             IF Ones > 0 THEN
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Ones]);
    //         END ELSE
    //             IF (Tens * 10 + Ones) > 0 THEN
    //                 AddToNoText(NoText, NoTextIndex, PrintExponent, OnesText[Tens * 10 + Ones]);
    //         IF PrintExponent AND (Exponent > 1) THEN
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, ExponentText[Exponent]);
    //         No := No - (Hundreds * 100 + Tens * 10 + Ones) * POWER(1000, Exponent - 1);
    //     END;
    //     //PTA+
    // END;

    // PROCEDURE fnFormatNoText(VAR NoText: ARRAY[2] OF Text[80]; No: Decimal; CurrencyCode: Code[10]);
    // VAR
    //     PrintExponent: Boolean;
    //     Ones: Integer;
    //     Tens: Integer;
    //     Hundreds: Integer;
    //     Exponent: Integer;
    //     NoTextIndex: Integer;
    //     DecimalPosition: Decimal;
    // BEGIN

    //     //PTA-
    //     CLEAR(NoText);
    //     NoTextIndex := 1;

    //     NoText[1] := '';
    //     GeneralLedgerSetup.GET;

    //     IF No = 0 THEN
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, Text026Lbl)
    //     ELSE BEGIN

    //         No := ABS(No);
    //         fnNumber2Text(NoText, No, NoTextIndex);
    //         IF No > 0 THEN BEGIN
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, STRSUBSTNO('%1 %2', GeneralLedgerSetup."Local Currency Description", Text028Lbl));
    //             No := No * 100;
    //             fnNumber2Text(NoText, No, NoTextIndex);
    //             AddToNoText(NoText, NoTextIndex, PrintExponent, Text59000);
    //         END;
    //     END;


    //     IF CurrencyCode <> '' THEN
    //         AddToNoText(NoText, NoTextIndex, PrintExponent, CurrencyCode);

    //     AddToNoText(NoText, NoTextIndex, PrintExponent, Text59001);
    //     //PTA+
    // END;


    // local procedure AddToNoText(var NoText: array[2] of Text[80]; var NoTextIndex: Integer; var PrintExponent: Boolean; AddText: Text[30])
    // begin
    //     PrintExponent := true;

    //     while StrLen(NoText[NoTextIndex] + ' ' + AddText) > MaxStrLen(NoText[1]) do begin
    //         NoTextIndex := NoTextIndex + 1;
    //         if NoTextIndex > ArrayLen(NoText) then
    //             Error(Text029Err, AddText);
    //     end;

    //     NoText[NoTextIndex] := DelChr(NoText[NoTextIndex] + ' ' + AddText, '<');
    // end;

    // var
    //     GeneralLedgerSetup: Record "General Ledger Setup";
    //     Text59000: Label 'Fils';
    //     Text59001: Label 'Only';
    //     Text026Lbl: Label 'ZERO';
    //     Text027Lbl: Label 'HUNDRED';
    //     Text028Lbl: Label 'AND';
    //     Text029Err: Label '%1 results in a written number that is too long.', Comment = '%1 = AddText';
}