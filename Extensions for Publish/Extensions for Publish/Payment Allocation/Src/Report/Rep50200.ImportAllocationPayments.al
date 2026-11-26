report 50200 "Import Allocation Payments"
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
                PaymentAllocationLines.Reset();
                PaymentAllocationLines.SetRange("Header No.", GblPaymentNo);
                PaymentAllocationLines.SetRange("Allocation Type", GblAllocationType);
                PaymentAllocationLines.SetRange("Document Type", PaymentAllocationLines."Document Type"::Invoice);
                PaymentAllocationLines.DeleteAll(true);
                GblLineNo := 0;
                for i := 2 to TotalRows do
                    InsertPaymentLines(i);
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
                    ToolTip = 'Specifies the value of the Select File Name field.';

                    trigger OnAssistEdit()
                    var
                        fileName: Text;
                    begin
                        Clear(FileMgmnt);
                        SelectFileName := '';
                        if UploadIntoStream('Select File', '', '', fileName, FileInStream) then begin
                            SelectFileName := fileName;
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
        PaymentAllocationLines: Record "Payment Allocation Lines";
        FileMgmnt: Codeunit "File Management";
        GblAllocationType: Enum "Payment Allocation Type";
        FileInStream: InStream;
        i: Integer;
        GblLineNo: Integer;
        TotalRows: Integer;
        GblPaymentNo: Code[30];
        SelectFileName: Text;
        SelectSheetName: Text;
        SheetName: Text;


    procedure SetPaymentDoc(DocNo: Code[30]; Type: Enum "Payment Allocation Type")
    begin
        GblPaymentNo := DocNo;
        GblAllocationType := Type;
    end;

    local procedure GetTotalRows()
    begin
        ExcelBuffer.Reset();
        if ExcelBuffer.FindLast() then
            TotalRows := ExcelBuffer."Row No.";
        ExcelBuffer.Reset();
    end;

    local procedure InsertPaymentLines(_i: Integer)
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        VarAmtToApply: Decimal;
        VarPostingDate: Date;
        VarDueDate: Date;
    begin
        GblLineNo += 10000;
        PaymentAllocationLines.Init();
        PaymentAllocationLines.Validate(Selected, true);
        PaymentAllocationLines.Validate("Header No.", GblPaymentNo);
        PaymentAllocationLines.Validate("Allocation Type", GblAllocationType);
        PaymentAllocationLines.Validate("Line No.", GblLineNo);
        PaymentAllocationLines.Validate("Vendor No.", GetValueAtColumn(_i, 1));
        PaymentAllocationLines.Validate("Document No.", GetValueAtColumn(_i, 2));
        Evaluate(VarPostingDate, GetValueAtColumn(_i, 3));
        PaymentAllocationLines.Validate("Posting Date", VarPostingDate);
        Evaluate(VarDueDate, GetValueAtColumn(_i, 4));
        PaymentAllocationLines.Validate("Due Date", VarDueDate);
        Evaluate(VarAmtToApply, GetValueAtColumn(_i, 5));
        PaymentAllocationLines.Validate("Apply to Amount (LCY)", VarAmtToApply);
        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetRange("Vendor No.", PaymentAllocationLines."Vendor No.");
        VendorLedgerEntry.SetRange("Document No.", PaymentAllocationLines."Document No.");
        VendorLedgerEntry.SetRange(Open, true);
        if VendorLedgerEntry.FindFirst() then begin
            VendorLedgerEntry.CalcFields("Remaining Amt. (LCY)");
            PaymentAllocationLines.Validate("Remaning Amount (LCY)", VendorLedgerEntry."Remaining Amt. (LCY)");
            PaymentAllocationLines.Validate("Vendor Posting Group", VendorLedgerEntry."Vendor Posting Group");
        end;
        PaymentAllocationLines.Insert(true);
    end;

    local procedure GetValueAtColumn(RowNo: Integer; ColNo: Integer): Text
    begin
        ExcelBuffer.Get(RowNo, ColNo);
        exit(ExcelBuffer."Cell Value as Text");
    end;
}