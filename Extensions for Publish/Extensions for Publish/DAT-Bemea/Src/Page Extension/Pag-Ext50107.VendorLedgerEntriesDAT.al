pageextension 50107 "VendorLedgerEntries_DAT" extends "Vendor Ledger Entries"
{
    layout
    {
        modify("External Document No.")
        {
            Caption = 'Vendor Invoice No.';
        }
        moveafter("Vendor No."; "Vendor Name")
        modify("Vendor Name")
        {
            Visible = true;
            Editable = true;
        }
        addafter("Creditor No.")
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
            field("Voucher No Filter"; Rec."Voucher No Filter")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Voucher No Filter field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
        }
        moveafter("On Hold"; "Dimension Set ID")
        addafter("Dimension Set ID")
        {
            field("Amount to Apply"; Rec."Amount to Apply")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the amount to apply.';
            }
        }
        modify("User ID")
        {
            Visible = true;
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
            field("From Template"; Rec."From Template")
            {
                ApplicationArea = all;
                Editable = false;
                ToolTip = 'Specifies the value of the From Template field.';
            }
        }
        movebefore("User Created Name"; "User ID")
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
                    Caption = 'Payment Voucher';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Executes the Payment Voucher  action.';

                    trigger OnAction()
                    var
                        VendorLedgerEntry: Record "Vendor Ledger Entry";
                    begin
                        VendorLedgerEntry.Reset();
                        VendorLedgerEntry.SetRange("Document No.", Rec."Document No.");
                        if VendorLedgerEntry.FindSet() then
                            Report.Run(Report::"Payment Voucher", true, false, VendorLedgerEntry);
                    end;
                }
                action(PostedPurchInv)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoice';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Posted Purchase Invoice action.';

                    trigger OnAction()
                    var
                        PostedPurchInv: Record "Purch. Inv. Header";
                    begin
                        PostedPurchInv.Reset();
                        PostedPurchInv.SetRange("No.", Rec."Document No.");
                        if PostedPurchInv.FindFirst() then
                            Report.Run(Report::"Purchase - Invoice", true, false, PostedPurchInv);
                    end;
                }
                action(PostedPurchCrMemo)
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Cr. Memo';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Posted Purchase Cr. Memo action.';

                    trigger OnAction()
                    var
                        PostedPurchCrMemo: Record "Purch. Cr. Memo Hdr.";
                    begin
                        PostedPurchCrMemo.Reset();
                        PostedPurchCrMemo.SetRange("No.", Rec."Document No.");
                        if PostedPurchCrMemo.FindFirst() then
                            Report.Run(Report::"Purchase - Credit Memo", true, false, PostedPurchCrMemo);
                    end;
                }
                // action(APAging)
                // {
                //     ApplicationArea = All;
                //     Caption = 'AP Aging';
                //     Promoted = true;
                //     PromotedCategory = Report;
                //     PromotedOnly = true;
                //     PromotedIsBig = true;
                //     Image = Report2;
                //     ToolTip = 'AP Aging report action.';

                //     trigger OnAction()
                //     var
                //         PostedPurchInv: Record "Purch. Inv. Header";
                //     begin
                //         PostedPurchInv.Reset();
                //         PostedPurchInv.SetRange("Posting Date", Rec."Posting Date");
                //         if PostedPurchInv.FindFirst() then
                //             Report.Run(Report::"AP Aging", true, false, PostedPurchInv);
                //     end;
                // }
                action("Aged Accounts Payable")
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Payable';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Payable report action.';
                    trigger OnAction()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.Reset();
                        Vendor.SetRange("No.", Rec."Vendor No.");
                        if Vendor.FindFirst() then
                            report.Run(report::"Aged Accounts Payable", true, false, Vendor);
                    end;
                }
                action(AgedAccountsPayableExcel)
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Payable - Excel';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Payable - Excel report action.';
                    trigger OnAction()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.Reset();
                        Vendor.SetRange("No.", Rec."Vendor No.");
                        if Vendor.FindFirst() then
                            report.Run(report::"Aged Accounts Payable-Excel", true, false, Vendor);
                    end;
                }
                action("Aged Accounts Payable Excel")
                {
                    ApplicationArea = All;
                    Caption = 'Aged Accounts Payable Excel';
                    Promoted = true;
                    PromotedCategory = Report;
                    PromotedOnly = true;
                    PromotedIsBig = true;
                    Image = Report2;
                    ToolTip = 'Aged Accounts Payable Excel report action.';
                    trigger OnAction()
                    var
                        Vendor: Record Vendor;
                    begin
                        Vendor.Reset();
                        Vendor.SetRange("No.", Rec."Vendor No.");
                        if Vendor.FindFirst() then
                            report.Run(report::"EXR Aged Acc Payable Excel", true, false, Vendor);
                    end;
                }
                //DD- Go-Live-Modification
                // action(Update_Vendor_Name)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Vendor Ledger Entry" = rimd;
                //     Caption = 'Update Vendor Name';

                //     trigger OnAction()
                //     var
                //         CustLedgerEntry: Record "Vendor Ledger Entry";
                //         Customer: Record Vendor;
                //         USer: Record User;
                //     begin
                //         CustLedgerEntry.Reset();
                //         if CustLedgerEntry.FindSet() then
                //             repeat
                //                 Clear(Customer);
                //                 Customer.Get(CustLedgerEntry."Vendor No.");
                //                 CustLedgerEntry."Vendor Name" := Customer.Name;
                //                 Clear(USer);
                //                 USer.Get(CustLedgerEntry.SystemCreatedBy);
                //                 CustLedgerEntry."User Created Name" := USer."Full Name";
                //                 CustLedgerEntry."User Created Date" := CustLedgerEntry.SystemCreatedAt;
                //                 CustLedgerEntry.Modify();
                //             until CustLedgerEntry.Next() = 0;
                //     end;
                // }
                // action(UpdateUserDetails)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Vendor Ledger Entry" = rimd;
                //     Caption = 'Update User Details - Import Excel';

                //     trigger OnAction()
                //     begin
                //         ReadExcelSheet();
                //         CurrPage.Update();
                //     end;
                // }
                // action(Update_SRVDTFRM)
                // {
                //     Image = Description;
                //     ApplicationArea = all;
                //     AccessByPermission = tabledata "Vendor Ledger Entry" = rimd;
                //     Caption = 'Update SRVDTFRM';

                //     trigger OnAction()
                //     var
                //         VendorLedgerEntry: Record "Vendor Ledger Entry";
                //         PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
                //         PurchInvHeader: Record "Purch. Inv. Header";
                //         PurchRcptHeader: Record "Purch. Rcpt. Header";
                //         GLSetup: Record "General Ledger Setup";
                //         TempDimSetEntry: Record "Dimension Set Entry" temporary;
                //         Dimensionmanagement: Codeunit DimensionManagement;
                //     begin
                //         VendorLedgerEntry.Reset();
                //         VendorLedgerEntry.SetAscending("Entry No.", true);
                //         if VendorLedgerEntry.FindSet() then
                //             repeat
                //                 PurchInvHeader.Reset();
                //                 PurchInvHeader.SetRange("No.", VendorLedgerEntry."Document No.");
                //                 if PurchInvHeader.FindFirst() then begin
                //                     VendorLedgerEntry.SRVDTFRM := PurchInvHeader.SRVDTFRM;
                //                     VendorLedgerEntry."Booking ID Filter" := PurchInvHeader."Booking ID Filter";
                //                     VendorLedgerEntry."Voucher No Filter" := PurchInvHeader."Voucher No Filter";
                //                     GLSetup.Get();
                //                     TempDimSetEntry.Reset();
                //                     TempDimSetEntry.DeleteAll();
                //                     if PurchInvHeader."Shortcut Dimension 1 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchInvHeader."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchInvHeader."Shortcut Dimension 2 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchInvHeader."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchInvHeader."Booking ID Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchInvHeader."Booking ID Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchInvHeader."Voucher No Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchInvHeader."Voucher No Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     VendorLedgerEntry.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
                //                     VendorLedgerEntry.Modify();
                //                 end;
                //                 PurchCrMemoHdr.Reset();
                //                 PurchCrMemoHdr.SetRange("No.", VendorLedgerEntry."Document No.");
                //                 if PurchCrMemoHdr.FindFirst() then begin
                //                     VendorLedgerEntry.SRVDTFRM := PurchCrMemoHdr.SRVDTFRM;
                //                     VendorLedgerEntry."Booking ID Filter" := PurchCrMemoHdr."Booking ID Filter";
                //                     VendorLedgerEntry."Voucher No Filter" := PurchCrMemoHdr."Voucher No Filter";
                //                     GLSetup.Get();
                //                     TempDimSetEntry.Reset();
                //                     TempDimSetEntry.DeleteAll();
                //                     if PurchCrMemoHdr."Shortcut Dimension 1 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchCrMemoHdr."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchCrMemoHdr."Shortcut Dimension 2 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchCrMemoHdr."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchCrMemoHdr."Booking ID Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchCrMemoHdr."Booking ID Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchCrMemoHdr."Voucher No Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchCrMemoHdr."Voucher No Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     VendorLedgerEntry.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
                //                     VendorLedgerEntry.Modify();
                //                 end;
                //                 PurchRcptHeader.Reset();
                //                 PurchRcptHeader.SetRange("No.", VendorLedgerEntry."Document No.");
                //                 if PurchRcptHeader.FindFirst() then begin
                //                     VendorLedgerEntry.SRVDTFRM := PurchRcptHeader.SRVDTFRM;
                //                     VendorLedgerEntry."Booking ID Filter" := PurchRcptHeader."Booking ID Filter";
                //                     VendorLedgerEntry."Voucher No Filter" := PurchRcptHeader."Voucher No Filter";
                //                     GLSetup.Get();
                //                     TempDimSetEntry.Reset();
                //                     TempDimSetEntry.DeleteAll();
                //                     if PurchRcptHeader."Shortcut Dimension 1 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchRcptHeader."Shortcut Dimension 1 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchRcptHeader."Shortcut Dimension 2 Code" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchRcptHeader."Shortcut Dimension 2 Code");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchRcptHeader."Booking ID Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchRcptHeader."Booking ID Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     if PurchRcptHeader."Voucher No Filter" <> '' then begin
                //                         TempDimSetEntry.Init();
                //                         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                //                         TempDimSetEntry.Validate("Dimension Value Code", PurchRcptHeader."Voucher No Filter");
                //                         TempDimSetEntry.Insert();
                //                     end;
                //                     VendorLedgerEntry.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
                //                     VendorLedgerEntry.Modify();
                //                 end;
                //             until VendorLedgerEntry.Next() = 0;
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
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        for RowNo := 2 to MaxRowNo do begin
            VendorLedgerEntry.Reset();
            VendorLedgerEntry.SetRange("Entry No.", GetValueAtCellInteger(RowNo, 1));
            if VendorLedgerEntry.FindFirst() then begin
                VendorLedgerEntry.Validate("User ID", GetValueAtCell(RowNo, 2));
                VendorLedgerEntry.Validate("User Created Name", GetValueAtCell(RowNo, 3));
                VendorLedgerEntry.Modify();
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