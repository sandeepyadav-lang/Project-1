codeunit 50141 "Purch. Import Staging Excel"
{
    // Excel template + import for table 50110 "Purchase Import Staging".
    // Column sequence is fixed and validated against the header row on import.
    // Change the object ID if 50141 is already used in your range.

    var
        SheetNameTxt: Label 'Purchase Import Staging', Locked = true;
        FileNameTxt: Label 'Purchase Import Staging Template', Locked = true;
        UploadTitleTxt: Label 'Select the Purchase Import Staging Excel file';
        ExcelFilterTxt: Label 'Excel Files (*.xlsx)|*.xlsx', Locked = true;
        HeaderMismatchErr: Label 'Invalid template. Column %1 must be "%2" but is "%3". Please download the latest template.', Comment = '%1 = column no., %2 = expected header, %3 = actual header';
        NoRowsErr: Label 'The selected file has no data rows.';
        InvalidDateErr: Label 'Row %1, column "%2": "%3" is not a valid date.', Comment = '%1 = row, %2 = column, %3 = value';
        InvalidDecimalErr: Label 'Row %1, column "%2": "%3" is not a valid number.', Comment = '%1 = row, %2 = column, %3 = value';
        InvalidIntegerErr: Label 'Row %1, column "%2": "%3" is not a valid whole number.', Comment = '%1 = row, %2 = column, %3 = value';
        TooLongErr: Label 'Row %1, column "%2": "%3" is longer than the maximum of %4 characters.', Comment = '%1 = row, %2 = column, %3 = value, %4 = max length';
        ImportedMsg: Label '%1 line(s) imported successfully.', Comment = '%1 = number of lines';

    // ---------------- Template ----------------

    procedure DownloadTemplate()
    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        ColNo: Integer;
    begin
        TempExcelBuffer.NewRow();
        for ColNo := 1 to ColumnCount() do
            TempExcelBuffer.AddColumn(ColumnHeader(ColNo), false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);

        TempExcelBuffer.CreateNewBook(SheetNameTxt);
        TempExcelBuffer.WriteSheet(SheetNameTxt, CompanyName(), UserId());
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename(FileNameTxt);
        TempExcelBuffer.OpenExcel();
    end;

    // ---------------- Import ----------------

    procedure ImportFromExcel()
    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        PurchImportStaging: Record "Purchase Import Staging";
        InStr: InStream;
        FileName: Text;
        SheetName: Text;
        LastRowNo: Integer;
        RowNo: Integer;
        ImportedCount: Integer;
    begin
        if not UploadIntoStream(UploadTitleTxt, '', ExcelFilterTxt, FileName, InStr) then
            exit;

        SheetName := TempExcelBuffer.SelectSheetsNameStream(InStr);
        if SheetName = '' then
            exit;

        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(InStr, SheetName);
        TempExcelBuffer.ReadSheet();

        CheckHeader(TempExcelBuffer);

        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then
            LastRowNo := TempExcelBuffer."Row No.";
        if LastRowNo < 2 then
            Error(NoRowsErr);

        // All-or-nothing: any error rolls back the whole file.
        for RowNo := 2 to LastRowNo do
            if not IsRowEmpty(TempExcelBuffer, RowNo) then begin
                ImportRow(TempExcelBuffer, RowNo, PurchImportStaging);
                ImportedCount += 1;
            end;

        Message(ImportedMsg, ImportedCount);
    end;

    local procedure ImportRow(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; var PurchImportStaging: Record "Purchase Import Staging")
    var
        NoValue: Text;
    begin
        PurchImportStaging.Init();

        // 1  No. - blank = take from No. Series (Pur. Stg. No.) in OnInsert
        NoValue := GetText(TempExcelBuffer, RowNo, 1, MaxStrLen(PurchImportStaging."No."));
        if NoValue <> '' then
            PurchImportStaging.Validate("No.", NoValue);

        // 2  LINE_NO. (validate -> ORIG_SYSTEM_REF_LINE_ID)
        PurchImportStaging.Validate("LINE_NO.", GetInteger(TempExcelBuffer, RowNo, 2));
        // 3  DATE (validate -> DUE_DATE)
        PurchImportStaging.Validate(TRX_DATE, GetDate(TempExcelBuffer, RowNo, 3));
        // 4  CURRENCY
        PurchImportStaging.Validate(CURRENCY_CODE_SH, GetText(TempExcelBuffer, RowNo, 4, MaxStrLen(PurchImportStaging.CURRENCY_CODE_SH)));
        // 5  DATA_SOURCE
        PurchImportStaging.Validate(DATA_SOURCE, GetText(TempExcelBuffer, RowNo, 5, MaxStrLen(PurchImportStaging.DATA_SOURCE)));
        // 6  SERVICE TYPE
        PurchImportStaging.Validate(SRVTYPCOD, GetText(TempExcelBuffer, RowNo, 6, MaxStrLen(PurchImportStaging.SRVTYPCOD)));
        // 7  TRAVEL DATE
        PurchImportStaging.Validate(SRVDTFRM, GetDate(TempExcelBuffer, RowNo, 7));
        // 8  COST (Inc. VAT)
        PurchImportStaging.Validate("Purchase Cost incl all Taxes", GetDecimal(TempExcelBuffer, RowNo, 8));
        // 9  PROJECT REF
        PurchImportStaging.Validate(BOOKING_ID, GetText(TempExcelBuffer, RowNo, 9, MaxStrLen(PurchImportStaging.BOOKING_ID)));
        // 10 Department Code
        PurchImportStaging.Validate("Department Code", GetText(TempExcelBuffer, RowNo, 10, MaxStrLen(PurchImportStaging."Department Code")));
        // 11 SUPCOD
        PurchImportStaging.Validate(SUPCOD, GetText(TempExcelBuffer, RowNo, 11, MaxStrLen(PurchImportStaging.SUPCOD)));
        // 12 CITY
        PurchImportStaging.Validate(SRVDSTCIT, GetText(TempExcelBuffer, RowNo, 12, MaxStrLen(PurchImportStaging.SRVDSTCIT)));
        // 13 PROJECT NAME
        PurchImportStaging.Validate(SRVCODDSC, GetText(TempExcelBuffer, RowNo, 13, MaxStrLen(PurchImportStaging.SRVCODDSC)));
        // 14 CHECK-IN
        PurchImportStaging.Validate(UPDDT, GetDate(TempExcelBuffer, RowNo, 14));
        // 15 CHECK-OUT
        PurchImportStaging.Validate(PSTDT, GetDate(TempExcelBuffer, RowNo, 15));

        // OnInsert assigns No. (if blank) and defaults: Business Entity, Booked Under Company,
        // Quantity = 1, Branch Code = GD_UAE, DUE_DATE, ORIG_SYSTEM_REF_LINE_ID
        PurchImportStaging.Insert(true);
    end;

    // ---------------- Column definition (template sequence) ----------------

    local procedure ColumnCount(): Integer
    begin
        exit(15);
    end;

    local procedure ColumnHeader(ColNo: Integer): Text
    begin
        case ColNo of
            1:
                exit('No.');
            2:
                exit('LINE_NO.');
            3:
                exit('DATE');
            4:
                exit('CURRENCY');
            5:
                exit('DATA_SOURCE');
            6:
                exit('SERVICE TYPE');
            7:
                exit('TRAVEL DATE');
            8:
                exit('COST (Inc. VAT)');
            9:
                exit('PROJECT REF');
            10:
                exit('Department Code');
            11:
                exit('SUPCOD');
            12:
                exit('CITY');
            13:
                exit('PROJECT NAME');
            14:
                exit('CHECK-IN');
            15:
                exit('CHECK-OUT');
        end;
    end;

    local procedure CheckHeader(var TempExcelBuffer: Record "Excel Buffer" temporary)
    var
        ColNo: Integer;
        Actual: Text;
    begin
        for ColNo := 1 to ColumnCount() do begin
            Actual := GetCell(TempExcelBuffer, 1, ColNo);
            if UpperCase(Actual) <> UpperCase(ColumnHeader(ColNo)) then
                Error(HeaderMismatchErr, ColNo, ColumnHeader(ColNo), Actual);
        end;
    end;

    // ---------------- Cell helpers ----------------

    local procedure GetCell(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Text
    begin
        if TempExcelBuffer.Get(RowNo, ColNo) then
            exit(DelChr(TempExcelBuffer."Cell Value as Text", '<>', ' '));
        exit('');
    end;

    local procedure IsRowEmpty(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer): Boolean
    var
        ColNo: Integer;
    begin
        for ColNo := 1 to ColumnCount() do
            if GetCell(TempExcelBuffer, RowNo, ColNo) <> '' then
                exit(false);
        exit(true);
    end;

    local procedure GetText(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer; MaxLen: Integer): Text
    var
        Value: Text;
    begin
        Value := GetCell(TempExcelBuffer, RowNo, ColNo);
        if StrLen(Value) > MaxLen then
            Error(TooLongErr, RowNo, ColumnHeader(ColNo), Value, MaxLen);
        exit(Value);
    end;

    local procedure GetDate(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Date
    var
        Value: Text;
        Result: Date;
        Serial: Decimal;
    begin
        Value := GetCell(TempExcelBuffer, RowNo, ColNo);
        if Value = '' then
            exit(0D);
        if Evaluate(Result, Value, 9) then // XML format yyyy-mm-dd
            exit(Result);
        if Evaluate(Result, Value) then // user locale format
            exit(Result);
        if Evaluate(Serial, Value, 9) then // Excel serial date
            if Serial > 0 then
                exit(DMY2Date(30, 12, 1899) + Round(Serial, 1, '<'));
        Error(InvalidDateErr, RowNo, ColumnHeader(ColNo), Value);
    end;

    local procedure GetDecimal(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Decimal
    var
        Value: Text;
        Result: Decimal;
    begin
        Value := GetCell(TempExcelBuffer, RowNo, ColNo);
        if Value = '' then
            exit(0);
        if Evaluate(Result, Value, 9) then
            exit(Result);
        if Evaluate(Result, Value) then
            exit(Result);
        Error(InvalidDecimalErr, RowNo, ColumnHeader(ColNo), Value);
    end;

    local procedure GetInteger(var TempExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColNo: Integer): Integer
    var
        Value: Text;
        Result: Integer;
        DecResult: Decimal;
    begin
        Value := GetCell(TempExcelBuffer, RowNo, ColNo);
        if Value = '' then
            exit(0);
        if Evaluate(Result, Value, 9) then
            exit(Result);
        if Evaluate(DecResult, Value, 9) then // Excel may store 10 as "10.0"
            if DecResult = Round(DecResult, 1) then
                exit(DecResult);
        Error(InvalidIntegerErr, RowNo, ColumnHeader(ColNo), Value);
    end;
}
