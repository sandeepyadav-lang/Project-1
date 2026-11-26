pageextension 50104 "CustomerLedgerEntries_DAT" extends "Customer Ledger Entries"
{
    layout
    {
        moveafter("Customer No."; "Customer Name")
        modify("Customer Name")
        {
            Visible = true;
            Editable = true;
        }
        modify(Description)
        {
            Visible = true;
            Editable = true;
        }
        moveafter("Document No."; "External Document No.")
        addafter("Original Amt. (LCY)")
        {
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
        }
        addafter("User ID")
        {
            field("User Created Name"; Rec."User Created Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the User Created Name field.';
            }
            field("User Created Date"; Rec."User Created Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the User Created Date field.';
            }
        }
        addlast(Control1)
        {
            field("Closed by Entry No."; Rec."Closed by Entry No.")
            {
                ApplicationArea = All;
            }

            field("Closed by Currency Code"; Rec."Closed by Currency Code")
            {
                ApplicationArea = All;
            }
            field("Closed by Currency Amount"; Rec."Closed by Currency Amount")
            {
                ApplicationArea = All;
            }
            field("Closed by Amount"; Rec."Closed by Amount")
            {
                ApplicationArea = All;
            }
            field("Closed by Amount (LCY)"; Rec."Closed by Amount (LCY)")
            {
                ApplicationArea = All;
            }

        }
    }

    actions
    {
        addafter("Ent&ry")
        {
            group(Reports)
            {
                Image = Report;
                Caption = 'Reports';
                action(PrintBulkInvoices)
                {
                    ApplicationArea = All;
                    Caption = 'Customer-Payment Receipt-Cpy';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Executes the Customer-Payment Receipt-Cpy action.';

                    trigger OnAction()
                    var
                        CustLedEntry: Record "Cust. Ledger Entry";
                    begin
                        CustLedEntry.Reset();
                        CustLedEntry.SetRange("Document No.", Rec."Document No.");
                        if CustLedEntry.findfirst() then
                            Report.Run(Report::"Customer - Payment Receipt-Cpy", true, false, CustLedEntry);
                    end;
                }
                action(PostedSalesInv)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Invoice';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Executes Posted Sales Invoice action.';

                    trigger OnAction()
                    var
                        PostedSalInv: Record "Sales Invoice Header";
                    begin
                        PostedSalInv.Reset();
                        PostedSalInv.SetRange("No.", Rec."Document No.");
                        if PostedSalInv.FindFirst() then
                            Report.Run(Report::"Posted Sales Invoice - DAT", true, false, PostedSalInv);
                    end;
                }
                action(PostedSalesCrMemo)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Sales Cr. Memo';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Posted Sales Cr. Memo action.';

                    trigger OnAction()
                    var
                        PostedSalCrMemo: Record "Sales Cr.Memo Header";
                    begin
                        PostedSalCrMemo.Reset();
                        PostedSalCrMemo.SetRange("No.", Rec."Document No.");
                        if PostedSalCrMemo.FindFirst() then
                            Report.Run(Report::"Posted Sales Credit Memo - DAT", true, false, PostedSalCrMemo);
                    end;
                }
                action("Tour Package Invoice DAT")
                {
                    ApplicationArea = all;
                    Caption = 'Tour Package Invoice - DAT';
                    Image = Invoice;
                    ToolTip = 'Executes the Tour Package Invoice - DAT action.';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        SalesinvoiceHeader: Record "Sales invoice Header";
                    begin
                        SalesinvoiceHeader.Reset();
                        SalesinvoiceHeader.SetRange("No.", Rec."Document No.");
                        If SalesinvoiceHeader.FindFirst() then
                            Report.Run(Report::"Tour Package Invoice - DAT", true, false, SalesinvoiceHeader);
                    end;
                }
                action("Tour Service Invoice DAT")
                {
                    ApplicationArea = all;
                    Caption = 'Tour Service Invoice - DAT';
                    Image = Invoice;
                    ToolTip = 'Executes the Tour Service Invoice - DAT action.';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        SalesinvoiceHeader: Record "Sales invoice Header";
                    begin
                        SalesinvoiceHeader.Reset();
                        SalesinvoiceHeader.SetRange("No.", Rec."Document No.");
                        If SalesinvoiceHeader.FindFirst() then
                            Report.Run(Report::"Tour Service Invoice - DAT", true, false, SalesinvoiceHeader);
                    end;
                }
                action(Statement_PDF)
                {
                    ApplicationArea = All;
                    Caption = 'Statement - PDF';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Statement report action.';

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                    begin
                        Cust.Reset();
                        Cust.SetRange("No.", Rec."Customer No.");
                        if Cust.FindFirst() then
                            Report.Run(Report::"Statement_DAT - PDF", true, false, Cust);
                    end;
                }
                action(Statement_Excel)
                {
                    ApplicationArea = All;
                    Caption = 'Statement - Excel';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Statement report action.';

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                    begin
                        Cust.Reset();
                        Cust.SetRange("No.", Rec."Customer No.");
                        if Cust.FindFirst() then
                            Report.Run(Report::"Statement_DAT - Excel", true, false, Cust);
                    end;
                }
                action(Statement_Excel_New)
                {
                    ApplicationArea = All;
                    Caption = 'Statement - Excel (New)';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Statement report action.';

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                    begin
                        Cust.Reset();
                        Cust.SetRange("No.", Rec."Customer No.");
                        if Cust.FindFirst() then
                            Report.Run(Report::"Statement_DAT - Excel Copy", true, false, Cust);
                    end;
                }
                action(CustomerDetailTrialBalco)
                {
                    ApplicationArea = All;
                    Caption = 'Customer - Detail Trial Bal co';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Executes Customer - Detail Trial Bal co report action.';

                    trigger OnAction()
                    var
                        Cust: Record Customer;
                    begin
                        Cust.Reset();
                        Cust.SetRange("No.", Rec."Customer No.");
                        if Cust.FindFirst() then
                            Report.Run(Report::"Customer - Detail Trial Bal co", true, false, Cust);
                    end;
                }
                action("Aged Accounts Receivable")
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Receivable';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Receivable report action.';
                    trigger OnAction()
                    var
                        Customer: Record Customer;
                    begin
                        Customer.Reset();
                        Customer.SetRange("No.", Rec."Customer No.");
                        if Customer.FindFirst() then
                            report.Run(report::"Aged Accounts Receivable", true, false, Customer);
                    end;
                }
                action(AgedAccountsReceivableExcel)
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Receivable - Excel';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Receivable - Excel action.';
                    trigger OnAction()
                    var
                        Customer: Record Customer;
                    begin
                        Customer.Reset();
                        Customer.SetRange("No.", Rec."Customer No.");
                        if Customer.FindFirst() then
                            report.Run(report::"Aged Accounts Receivable-Excel", true, false, Customer);
                    end;
                }
                action("Aged Accounts Receivable Excel")
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Receivable Excel';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Receivable Excel report action.';
                    trigger OnAction()
                    var
                        Customer: Record Customer;
                    begin
                        Customer.Reset();
                        Customer.SetRange("No.", Rec."Customer No.");
                        if Customer.FindFirst() then
                            report.Run(report::"EXR Aged Accounts Rec Excel", true, false, Customer);
                    end;
                }
                //DD- Go-Live-Modification
                // action(Modify_Agent_Ref)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Cust. Ledger Entry" = rimd;
                //     Caption = 'Modify Agent Ref.';

                //     trigger OnAction()
                //     var
                //         CustLedgerEntry: Record "Cust. Ledger Entry";
                //     begin
                //         CustLedgerEntry.Reset();
                //         CustLedgerEntry.SetRange("Agent Reference", 'OPBAL-CU1');
                //         if CustLedgerEntry.FindSet() then
                //             repeat
                //                 CustLedgerEntry."Agent Reference" := '';
                //                 CustLedgerEntry.Modify();
                //             until CustLedgerEntry.Next() = 0;
                //     end;
                // }
                //DD- Go-Live-Modification
                // action(Update_Agent_Ref)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Cust. Ledger Entry" = rimd;
                //     Caption = 'Update Agent Ref. - Import Excel';

                //     trigger OnAction()
                //     var
                //         CustLedgerEntry: Record "Cust. Ledger Entry";
                //     begin
                //         ReadExcelSheet();
                //         CurrPage.Update();
                //     end;
                // }
                // action(Update_Customer_Name)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Cust. Ledger Entry" = rimd;
                //     Caption = 'Update Customer Name';

                //     trigger OnAction()
                //     var
                //         CustLedgerEntry: Record "Cust. Ledger Entry";
                //         Customer: Record Customer;
                //         USer: Record User;
                //     begin
                //         CustLedgerEntry.Reset();
                //         if CustLedgerEntry.FindSet() then
                //             repeat
                //                 Clear(Customer);
                //                 Customer.Get(CustLedgerEntry."Customer No.");
                //                 CustLedgerEntry."Customer Name" := Customer.Name;
                //                 Clear(USer);
                //                 USer.Get(CustLedgerEntry.SystemCreatedBy);
                //                 CustLedgerEntry."User Created Name" := USer."Full Name";
                //                 CustLedgerEntry."User Created Date" := CustLedgerEntry.SystemCreatedAt;
                //                 CustLedgerEntry.Modify();
                //             until CustLedgerEntry.Next() = 0;
                //     end;
                // }
                // action(UpdateAgent_Ref)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Update Agent Ref. - From Staging table';
                //     Image = UpdateDescription;
                //     ToolTip = 'Executes the Update Agent Ref. action.';

                //     trigger OnAction()
                //     var
                //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
                //     begin
                //         ModifyLedgerentries.UpdateAgentRefforCustLedgerentries();
                //     end;
                // }
                //DD- Go-Live-Modification
            }
        }
    }
    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        TempNameValueBufferOut: Record "Name/Value Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        MaxRowNo: Integer;
        ColNo: Integer;
        RowNo: Integer;
        FileName: Text;
        SheetName: Text[250];

    procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        FromFile: Text;
        IStream: InStream;
        sheetNo: Integer;
        LineNo: Integer;
        TextConst0002Err: TextConst ENU = 'Excel file not found';
        TextConst0003Msg: TextConst ENU = 'Data are imported !!';
    begin
        Clear(LineNo);
        Clear(sheetNo);
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, Istream);
        if FromFile <> '' then begin
            FileName := Filemgt.GetFileName(FromFile);
            TempExcelBuffer.GetSheetsNameListFromStream(Istream, TempNameValueBufferOut);
        end else
            Error(TextConst0002Err);
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempNameValueBufferOut.Reset();
        if TempNameValueBufferOut.FindSet() then begin
            sheetNo := TempNameValueBufferOut.Count;
            repeat
                Clear(SheetName);
                SheetName := TempNameValueBufferOut.Value;
                TempExcelBuffer.OpenBookStream(Istream, SheetName);
                TempExcelBuffer.ReadSheet();
                MaxRowNo := 0;
                TempExcelBuffer.Reset();
                if TempExcelBuffer.FindLast() then
                    MaxRowNo := TempExcelBuffer."Row No.";
                RowNo := 0;
                ColNo := 0;
                LineNo := 10000;
                ImportHeaderData();
            until TempNameValueBufferOut.Next() = 0;
            Message(TextConst0003Msg);
        end;
    end;

    local procedure ImportHeaderData()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        for RowNo := 2 to MaxRowNo do begin
            CustLedgerEntry.Reset();
            CustLedgerEntry.SetRange("Entry No.", GetValueAtCellInteger(RowNo, 1));
            if CustLedgerEntry.FindFirst() then begin
                CustLedgerEntry.Validate("Agent Reference", GetValueAtCell(RowNo, 2));
                CustLedgerEntry.Modify();
            end;
        end;
        Message('Records are updated.');
    end;

    local procedure GetValueAtCell(Row_No: Integer; Col_No: Integer): Text
    begin
        If TempExcelBuffer.Get(Row_No, Col_No) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    local procedure GetValueAtCellInteger(Row_No: Integer; Col_No: Integer): Integer
    var
        CellText: Text;
        CellInt: Integer;
    begin
        If TempExcelBuffer.Get(Row_No, Col_No) then
            CellText := TempExcelBuffer."Cell Value as Text";
        if Evaluate(CellInt, CellText) then
            exit(CellInt)
        else
            exit(0);
    end;
}