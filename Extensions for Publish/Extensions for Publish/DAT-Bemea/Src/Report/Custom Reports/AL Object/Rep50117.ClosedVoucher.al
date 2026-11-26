report 50117 "Closed Voucher"
// report 50060 "Closed Voucher"
{
    // //BEGSuba - for importing the attached data format into NAV.

    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number)
                                where(Number = const(1));

            trigger OnAfterGetRecord()
            begin
                if FilenameCode <> '' then
                    if SheetName <> '' then begin
                        Clear(IsisMasterCount);
                        ImportDataSingleSheet(SheetName, FilenameCode, FirstDataRow);
                    end else
                        Error('Please Enter the Sheet Name')
                else
                    Error('Please select the Filename');
            end;

            trigger OnPostDataItem()
            begin
                ExcelBuf.DeleteAll();
                //CLEAR(Isismaster."Entry No");
            end;

            trigger OnPreDataItem()
            begin
                if FilenameCode = '' then
                    Error('Please select the Filename');
                if SheetName = '' then
                    Error('Please Enter the Sheet Name');
                SetRange(Integer.Number, 1);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Import From Excel File")
                {
                    field(Filename; FilenameCode)
                    {
                        Caption = 'File Name';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the Filename field.';

                        trigger OnAssistEdit()
                        var
                            fileName: Text;
                            FileInStream: InStream;
                        begin
                            Clear(SheetName);
                            FilenameCode := '';
                            if UploadIntoStream('Select File', '', '', fileName, FileInStream) then
                                FilenameCode := ExcelBuffer.SelectSheetsNameStream(FileInStream);
                        end;

                        // trigger OnAssistEdit()
                        // begin
                        //     FilenameCode := FileMgt.UploadFile(Text006Txt, ExcelFileExtensionTok);
                        // end;
                    }
                    field("Sheet name"; SheetName)
                    {
                        Caption = 'Sheet Name';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the SheetName field.';
                    }
                    field("Does Caption exist in Excel ?"; CaptionValue)
                    {
                        Caption = 'Does Caption exist in Excel ?';
                        OptionCaption = 'No,Yes';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the CaptionValue field.';

                        trigger OnValidate()
                        begin
                            if CaptionValue = CaptionValue::No then begin
                                FirstDataRow := 1;
                                Check := true;
                            end else begin
                                FirstDataRow := 2;
                                Check := false;
                            end;
                        end;
                    }
                    field("First Data Row"; FirstDataRow)
                    {
                        Caption = 'First Data Row';
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the FirstDataRow field.';
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin

        FirstDataRow := 2;
        SheetName := 'Sheet1';
        CaptionValue := CaptionValue::Yes;
    end;

    trigger OnPostReport()
    begin
        Message('Imported Successfully');
    end;

    trigger OnPreReport()
    begin
        ExcelBuf.DeleteAll();
        ExcelBuf.LockTable();
        // ExcelBuf.OpenBook(FilenameCode, SheetName);
        ExcelBuf.OpenExcel();
        ExcelBuf.ReadSheet();
    end;

    var
        ExcelBuf: Record "Excel Buffer";
        ExcelBuffer: Record "Excel Buffer";
        ExcelBuffer2: Record "Excel Buffer";
        ExcelBuffer3: Record "Excel Buffer";
        RecISISMaster: Record "Purchase Line - Staging";
        FileMgt: Codeunit "File Management";
        FilenameCode: Code[250];
        SheetName: Text[250];
        FirstDataRow: Integer;
        CaptionValue: Option No,Yes;
        Text006Txt: Label 'Current Row  #2###################', Comment = '%1 = ExcelFileExtensionTok';
        IsisMasterCount: Integer;
        ExcelFileExtensionTok: Label '.xlsx', Locked = true;
        Check: Boolean;
        ExcelCount: Integer;
        ExcelAver: Integer;
        ExcelLoop: Integer;
        DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order";
        DocNo: Code[20];
        LineNo: Integer;
        Invoiced: Boolean;
        VoucherNo: Code[20];
        Vendor: Code[20];

    procedure ImportDataSingleSheet(SheetNameTxt: Text[250]; WorkBookPath: Text[250]; DataRow: Integer) SheetImported: Boolean
    begin
        ExcelBuffer2.Reset();
        ExcelBuffer2.SetFilter("Row No.", '>= %1', FirstDataRow);
        if ExcelBuffer2.FindSet() then
            ExcelCount := ExcelBuffer2.Count;

        ExcelBuffer3.Reset();
        ExcelBuffer3.SetFilter("Row No.", '= %1', FirstDataRow);
        if ExcelBuffer3.FindSet() then
            ExcelAver := ExcelBuffer3.Count;

        if (ExcelAver >= 0) and (ExcelCount > 0) then
            ExcelLoop := Round((ExcelCount / ExcelAver), 1, '=');
        if ExcelLoop > 0 then
            repeat
                ExcelLoop -= 1;

                ExcelBuf.SetFilter("Row No.", '= %1', FirstDataRow);
                if ExcelBuf.FindSet() then begin
                    ExcelBuffer.Reset();
                    ExcelBuffer := ExcelBuf;
                    ExcelBuffer.SetRange("Row No.", ExcelBuf."Row No.");
                    if ExcelBuffer.FindSet() then
                        repeat
                            case ExcelBuffer."Column No." of
                                1:
                                    Evaluate(DocType, ExcelBuffer."Cell Value as Text");
                                2:
                                    DocNo := CopyStr(ExcelBuffer."Cell Value as Text", 1, 20);
                                3:
                                    Evaluate(LineNo, ExcelBuffer."Cell Value as Text");
                                4:
                                    Evaluate(Invoiced, ExcelBuffer."Cell Value as Text");
                                5:
                                    Vendor := CopyStr(ExcelBuffer."Cell Value as Text", 1, 20);
                                6:
                                    Evaluate(VoucherNo, ExcelBuffer."Cell Value as Text");

                            end;
                        until ExcelBuffer.Next() = 0;

                    CreateIsismaster();

                    FirstDataRow += 1;
                    ClearVaribales();
                end;
            until ExcelLoop = 0;
    end;

    procedure CreateIsismaster()
    begin
        RecISISMaster.SetRange("Document Type", DocType);
        RecISISMaster.SetRange("Document No.", DocNo);
        RecISISMaster.SetRange("Line No.", LineNo);
        RecISISMaster.SetRange("Voucher No Filter", VoucherNo);
        RecISISMaster.SetRange("Buy-from Vendor No.", Vendor);
        if RecISISMaster.FindSet() then begin
            RecISISMaster.Invoiced := Invoiced;
            RecISISMaster.Modify();
        end;
    end;

    procedure ClearVaribales()
    begin
        Clear(DocType);
        Clear(DocNo);
        Clear(LineNo);
        Clear(VoucherNo);
        Clear(Vendor);
        Clear(Invoiced);
    end;
}