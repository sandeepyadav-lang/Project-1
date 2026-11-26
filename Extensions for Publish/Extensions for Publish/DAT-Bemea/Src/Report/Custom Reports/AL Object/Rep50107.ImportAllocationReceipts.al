report 50107 "Import Allocation Receipts"
{
    ProcessingOnly = true;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(DataItem1; Integer)
        {
            DataItemTableView = sorting(Number);
            MaxIteration = 1;

            trigger OnAfterGetRecord()
            begin
                ReceiptAllocationLines.Reset();
                ReceiptAllocationLines.SetRange("Header No.", GblReceiptNo);
                ReceiptAllocationLines.SetRange("Allocation Type", GblAllocationType);
                ReceiptAllocationLines.SetRange("Document Type", ReceiptAllocationLines."Document Type"::Invoice);
                ReceiptAllocationLines.DeleteAll(true);
                GblLineNo := 0;
                //CASE GblAllocationType OF
                //GblAllocationType::"Allocation Receipts":
                //BEGIN
                for i := 2 to TotalRows do
                    InsertReceiptLines(i);
                //END;
                //END;
            end;

            trigger OnPreDataItem()
            begin
                ExcelBuffer.OpenBookStream(FileInStream, SelectSheetName);
                ExcelBuffer.ReadSheet();
                GetTotalRows();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Select File Name"; SelectFileName)
                {
                    Caption = 'Select File Name';
                    ApplicationArea = all;
                    Visible = true;
                    ToolTip = 'Specifies the value of the SelectFileName field.';

                    trigger OnAssistEdit()
                    var
                        fileName: Text;
                    begin
                        Clear(FileMgmnt);
                        SelectFileName := '';
                        if UploadIntoStream('Select File', '', '', fileName, FileInStream) then begin
                            SelectFileName := fileName;
                            // SheetName := ExcelBuffer.SelectSheetsNameStream(FileInStream);
                            SelectSheetName := '';
                            if SelectFileName = '' then
                                exit;
                        end;
                    end;
                }
                field("Select Sheet Name"; SelectSheetName)
                {
                    Caption = 'Select Sheet Name';
                    ApplicationArea = all;
                    Visible = true;
                    ToolTip = 'Specifies the value of the SelectSheetName field.';
                    trigger OnAssistEdit()
                    begin
                        if SelectFileName = '' then
                            Error('Please, Select Excel File');

                        SelectSheetName := ExcelBuffer.SelectSheetsNameStream(FileInStream);
                    end;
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

    trigger OnPreReport()
    begin
        if (SelectFileName = '') or (SelectSheetName = '') then
            Error('Please, select Exccel File and Sheet');
        ExcelBuffer.Reset();
        ExcelBuffer.LockTable();
        ExcelBuffer.DeleteAll();
    end;

    var
        ExcelBuffer: Record "Excel Buffer";
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        FileMgmnt: Codeunit "File Management";
        GblAllocationType: Enum "Allocation Type";
        FileInStream: InStream;
        i: Integer;
        GblLineNo: Integer;
        TotalRows: Integer;
        GblReceiptNo: Code[30];
        SelectFileName: Text;
        SelectSheetName: Text;
        SheetName: Text;


    // [Scope('Internal')]
    procedure SetRecceiptDoc(DocNo: Code[30]; Type: Enum "Allocation Type")
    begin
        GblReceiptNo := DocNo;
        GblAllocationType := Type;
    end;

    local procedure GetTotalRows()
    begin
        ExcelBuffer.Reset();
        if ExcelBuffer.FindLast() then
            TotalRows := ExcelBuffer."Row No.";
        ExcelBuffer.Reset();
    end;

    local procedure InsertReceiptLines(_i: Integer)
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VarAmtToApply: Decimal;
        VarPostingDate: Date;
        VarDueDate: Date;
    begin
        GblLineNo += 10000;
        // WITH ReceiptAllocationLines DO BEGIN
        ReceiptAllocationLines.Init();
        ReceiptAllocationLines.Validate(Selected, true);
        ReceiptAllocationLines.Validate("Header No.", GblReceiptNo);
        ReceiptAllocationLines.Validate("Allocation Type", GblAllocationType);
        ReceiptAllocationLines.Validate("Line No.", GblLineNo);
        ReceiptAllocationLines.Validate("Customer No.", GetValueAtColumn(_i, 1));
        ReceiptAllocationLines.Validate("Document No.", GetValueAtColumn(_i, 2));
        Evaluate(VarPostingDate, GetValueAtColumn(_i, 3));
        ReceiptAllocationLines.Validate("Posting Date", VarPostingDate);
        Evaluate(VarDueDate, GetValueAtColumn(_i, 4));
        ReceiptAllocationLines.Validate("Due Date", VarDueDate);
        Evaluate(VarAmtToApply, GetValueAtColumn(_i, 5));
        ReceiptAllocationLines.Validate("Apply to Amount (LCY)", VarAmtToApply);
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Customer No.", ReceiptAllocationLines."Customer No.");
        CustLedgerEntry.SetRange("Document No.", ReceiptAllocationLines."Document No.");
        CustLedgerEntry.SetRange(Open, true);
        if CustLedgerEntry.FindFirst() then begin
            CustLedgerEntry.CalcFields("Remaining Amt. (LCY)");
            ReceiptAllocationLines.Validate("Remaning Amount (LCY)", CustLedgerEntry."Remaining Amt. (LCY)");
            ReceiptAllocationLines.Validate("Customer Posting Group", CustLedgerEntry."Customer Posting Group");
        end;
        ReceiptAllocationLines.Insert(true);
    end;
    // end;

    local procedure GetValueAtColumn(RowNo: Integer; ColNo: Integer): Text
    begin
        ExcelBuffer.Get(RowNo, ColNo);
        exit(ExcelBuffer."Cell Value as Text");
    end;
}
// {
//     ApplicationArea = all;
//     UsageCategory = ReportsAndAnalysis;
//     ProcessingOnly = true;

//     dataset
//     {
//         dataitem(DataItem1; Integer)
//         {
//             DataItemTableView = sorting(Number);
//             MaxIteration = 1;

//             trigger OnAfterGetRecord()
//             begin


//                 ReceiptAllocationLines.Reset();
//                 ReceiptAllocationLines.SetRange("Header No.", GblReceiptNo);
//                 ReceiptAllocationLines.SetRange("Allocation Type", GblAllocationType);
//                 ReceiptAllocationLines.SetRange("Document Type", ReceiptAllocationLines."Document Type"::Invoice);
//                 ReceiptAllocationLines.DeleteAll(true);
//                 GblLineNo := 0;
//                 //CASE GblAllocationType OF
//                 //GblAllocationType::"Allocation Receipts":
//                 //BEGIN
//                 for i := 2 to TotalRows do
//                     InsertReceiptLines(i);
//                 //END;
//                 //END;
//             end;

//             trigger OnPreDataItem()
//             begin
//                 // ExcelBuffer.OpenBook(SelectFileName, SelectSheetName);
//                 ExcelBuffer.OpenBookStream(FileInStream, SelectSheetName);
//                 ExcelBuffer.ReadSheet();
//                 GetTotalRows();

//                 ExcelBuffer.LockTable();
//                 ExcelBuffer.OpenBookStream(FileInStream, SheetName);
//                 ExcelBuffer.ReadSheet();
//             end;
//         }
//     }

//     requestpage
//     {

//         layout
//         {
//             area(content)
//             {
//                 field("Select File Name"; SelectFileName)
//                 {
//                     Caption = 'Select File Name';
//                     ToolTip = 'Specifies the value of the SelectFileName field.';

//                     trigger OnAssistEdit()
//                     var
//                         fileName: Text;
//                     begin
//                         Clear(SheetName);
//                         SelectFileName := '';
//                         if UploadIntoStream('Select File', '', '', fileName, FileInStream) then begin
//                             SelectFileName := fileName;
//                             // SheetName := ExcelBuffer.SelectSheetsNameStream(FileInStream);
//                             SelectSheetName := '';
//                             if SelectFileName = '' then
//                                 exit;
//                         end;
//                     end;

//                     trigger OnValidate()
//                     begin
//                         if SheetName = '' then
//                             SheetName := ExcelBuffer.SelectSheetsNameStream(FileInStream);

//                     end;

//                     // trigger OnAssistEdit()
//                     // begin
//                     //     CLEAR(FileMgmnt);
//                     //     SelectFileName := '';
//                     //     SelectFileName := FileMgmnt.UploadFile('Select File', '*.xlsx');
//                     //     SelectSheetName := '';
//                     //     IF SelectFileName = '' THEN
//                     //         EXIT;
//                     // end;
//                 }
//                 field("Select Sheet Name"; SelectSheetName)
//                 {
//                     Caption = 'Select Sheet Name';
//                     ToolTip = 'Specifies the value of the SelectSheetName field.';

//                     trigger OnAssistEdit()
//                     begin
//                         // SelectSheetName := SheetName;

//                         IF SelectFileName = '' THEN
//                             Error('Please, Select Excel File');

//                         SelectSheetName := ExcelBuffer.SelectSheetsNameStream(FileInStream);
//                     end;
//                 }
//             }
//         }

//         actions
//         {
//         }
//     }

//     labels
//     {
//     }

//     trigger OnPreReport()
//     begin

//         if (SelectFileName = '') or (SelectSheetName = '') then
//             Error('Please, select Exccel File and Sheet');
//         ExcelBuffer.Reset();
//         ExcelBuffer.LockTable();
//         ExcelBuffer.DeleteAll();
//     end;

//     trigger OnPostReport()
//     begin
//         MESSAGE('Imported Sucessfull');
//     end;

//     var
//         ReceiptAllocationLines: Record "Receipt Allocation Lines";
//         ExcelBuffer: Record "Excel Buffer";
//         FileMgmnt: Codeunit "File Management";
//         GblAllocationType: Enum "Allocation Type";
//         FileInStream: InStream;
//         SelectFileName: Text;
//         SelectSheetName: Text;
//         GblReceiptNo: Code[30];
//         TotalRows: Integer;
//         i: Integer;
//         SheetName: Text;
//         GblLineNo: Integer;

//     procedure SetRecceiptDoc(DocNo: Code[30]; Type: Enum "Allocation Type")
//     begin
//         GblReceiptNo := DocNo;
//         GblAllocationType := Type;
//     end;

//     local procedure GetTotalRows()
//     begin
//         // ExcelBuffer.Reset();
//         // if ExcelBuffer.FindLast() then
//         TotalRows := ExcelBuffer."Row No.";
//         ExcelBuffer.Reset();
//     end;

//     local procedure InsertReceiptLines(_i: Integer)
//     var
//         CustLedgerEntry: Record "Cust. Ledger Entry";
//         VarPostingDate: Date;
//         VarDueDate: Date;
//         VarAmtToApply: Decimal;
//     begin
//         GblLineNo += 10000;
//         // WITH ReceiptAllocationLines DO 
//         // if ReceiptAllocationLines.FindSet() then begin
//         ReceiptAllocationLines.Init();
//         ReceiptAllocationLines.Validate(Selected, true);
//         ReceiptAllocationLines.Validate("Header No.", GblReceiptNo);
//         ReceiptAllocationLines.Validate("Allocation Type", GblAllocationType);
//         ReceiptAllocationLines.Validate("Line No.", GblLineNo);
//         ReceiptAllocationLines.Validate("Customer No.", GetValueAtColumn(_i, 1));
//         ReceiptAllocationLines.Validate("Document No.", GetValueAtColumn(_i, 2));
//         Evaluate(VarPostingDate, GetValueAtColumn(_i, 3));
//         ReceiptAllocationLines.Validate("Posting Date", VarPostingDate);
//         Evaluate(VarDueDate, GetValueAtColumn(_i, 4));
//         ReceiptAllocationLines.Validate("Due Date", VarDueDate);
//         Evaluate(VarAmtToApply, GetValueAtColumn(_i, 5));
//         ReceiptAllocationLines.Validate("Apply to Amount (LCY)", VarAmtToApply);
//         CustLedgerEntry.Reset();
//         CustLedgerEntry.SetRange("Customer No.", ReceiptAllocationLines."Customer No.");
//         CustLedgerEntry.SetRange("Document No.", ReceiptAllocationLines."Document No.");
//         CustLedgerEntry.SetRange(Open, true);
//         if CustLedgerEntry.FindFirst() then begin
//             CustLedgerEntry.CalcFields("Remaining Amt. (LCY)");
//             ReceiptAllocationLines.Validate("Remaning Amount (LCY)", CustLedgerEntry."Remaining Amt. (LCY)");
//             ReceiptAllocationLines.Validate("Customer Posting Group", CustLedgerEntry."Customer Posting Group");
//         end;
//         ReceiptAllocationLines.Insert(true);
//     end;
//     // end;

//     local procedure GetValueAtColumn(RowNo: Integer; ColNo: Integer): Text
//     begin
//         ExcelBuffer.Get(RowNo, ColNo);
//         exit(ExcelBuffer."Cell Value as Text");
//     end;
// }