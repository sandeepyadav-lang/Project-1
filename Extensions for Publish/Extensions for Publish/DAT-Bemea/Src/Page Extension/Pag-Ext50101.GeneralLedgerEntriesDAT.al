pageextension 50101 "GeneralLedgerEntries_DAT" extends "General Ledger Entries"
{
    layout
    {
        modify("Source Type")
        {
            Visible = true;
        }
        modify("Source No.")
        {
            Visible = true;
        }
        modify(Amount)
        {
            Caption = 'Amount';
        }
        movebefore("Posting Date"; "Entry No.")
        moveafter("Entry No."; "G/L Account No.")
        moveafter("G/L Account No."; "G/L Account Name")
        moveafter(Description; "Bal. Account No.")
        addafter("Bal. Account No.")
        {
            field(Comment; Rec.Comment)
            {
                Caption = 'Comment';
                Editable = true;
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Comment field.';
            }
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
            field("Customer/Supplier Name"; Rec."Customer/Supplier Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Customer/Supplier Name field.';
            }
            field("Item Type Code"; Rec."Item Type Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Item Type Code field.';
            }
            field("Org.System Line No."; Rec."Org.System Line No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Org.System Line No. field.';
            }
            field("Staging Line No."; Rec."Staging Line No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Staging Line No. field.';
            }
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
            field("System-Created Entry"; Rec."System-Created Entry")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the System-Created Entry field.';
            }
            field("Prior-Year Entry"; Rec."Prior-Year Entry")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Prior-Year Entry field.';
            }
        }
        moveafter("User Created Date"; Amount)
        moveafter(Amount; "Global Dimension 1 Code")
        moveafter("Global Dimension 1 Code"; "Global Dimension 2 Code")
        moveafter("Global Dimension 2 Code"; "User ID")
        moveafter("User ID"; "Source Code")
        moveafter("Job No."; Quantity)
        moveafter(Quantity; "VAT Amount")
        moveafter("VAT Amount"; "Business Unit Code")
        addafter("Business Unit Code")
        {
            field("Journal Batch Name"; Rec."Journal Batch Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Journal Batch Name field.';
            }
        }
        moveafter("Journal Batch Name"; "Reason Code")
        // DSY begin
        addafter("Bal. Account Type")
        {
            field("Transaction No."; Rec."Transaction No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Transaction No. field.';
            }
        }
        // moveafter("Bal. Account Type"; "Transaction No.")/
        //DSY End 
        moveafter("Transaction No."; "Debit Amount")
        moveafter("Debit Amount"; "Credit Amount")
        addafter("Credit Amount")
        {
            field("Document Date"; Rec."Document Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Document Date field.';
            }
        }
        moveafter("Document Date"; "External Document No.")
        moveafter("External Document No."; "Source Type")
        addafter("Source Type")
        {
            field("No. Series"; Rec."No. Series")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the No. Series field.';
            }
            field("Tax Area Code"; Rec."Tax Area Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Area Code field.';
            }
            field("Tax Liable"; Rec."Tax Liable")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Liable field.';
            }
            field("Tax Group Code"; Rec."Tax Group Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Tax Group Code field.';
            }
            field("Use Tax"; Rec."Use Tax")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Use Tax field.';
            }
        }
        modify("VAT Bus. Posting Group")
        {
            Visible = true;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        moveafter("Use Tax"; "VAT Bus. Posting Group")
        moveafter("VAT Bus. Posting Group"; "VAT Prod. Posting Group")
        moveafter("VAT Prod. Posting Group"; "Additional-Currency Amount")
        addafter("Additional-Currency Amount")
        {
            field("Add.-Currency Debit Amount"; Rec."Add.-Currency Debit Amount")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Add.-Currency Debit Amount field.';
            }
            field("Add.-Currency Credit Amount"; Rec."Add.-Currency Credit Amount")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Add.-Currency Credit Amount field.';
            }
            field("Close Income Statement Dim. ID"; Rec."Close Income Statement Dim. ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Close Income Statement Dim. ID field.';
            }
        }
        moveafter("Close Income Statement Dim. ID"; "IC Partner Code")
        moveafter("IC Partner Code"; Reversed)
        moveafter(Reversed; "Reversed by Entry No.")
        moveafter("Reversed by Entry No."; "Reversed Entry No.")
        moveafter("Reversed Entry No."; "Dimension Set ID")
        addafter("Dimension Set ID")
        {
            field("Prod. Order No."; Rec."Prod. Order No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Prod. Order No. field.';
            }
        }
        moveafter("Prod. Order No."; "FA Entry Type")
        moveafter("FA Entry Type"; "FA Entry No.")
        addafter("FA Entry No.")
        {
            field("Account Id"; Rec."Account Id")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Account Id field.';
            }
            field("Last Modified DateTime"; Rec."Last Modified DateTime")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Last Modified DateTime field.';
            }
            field("Agent Reference"; Rec."Agent Reference")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agent Reference field.';
            }
            field("From Template Post"; Rec."From Template Post")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the From Template Post field.';
            }
        }
    }
    actions
    {
        addafter(ReverseTransaction)
        {
            //DD- Go-Live-Modification
            // action(Modify_Description)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Modify Description';

            //     trigger OnAction()
            //     var
            //         GLEntry: Record "G/L Entry";
            //     begin
            //         GLEntry.Reset();
            //         GLEntry.SetAscending("Entry No.", true);
            //         if GLEntry.FindSet() then
            //             repeat
            //                 if GLEntry.Comment <> '' then begin
            //                     GLEntry.Description := GLEntry.Comment;
            //                     GLEntry.Modify();
            //                 end;
            //             until GLEntry.Next() = 0;
            //     end;
            // }
            // action(Flow_Description)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     Caption = 'Flow Description';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.UpdateDescriptionForLedger();
            //     end;
            // }
            // action(Get_Agent_Ref)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Get Agent Referance';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.GetAgentRefFormLedger();
            //     end;
            // }
            action(UpdateCustomerSuppliername)
            {
                Image = Description;
                ApplicationArea = all;
                AccessByPermission = tabledata "G/L Entry" = rimd;
                Caption = 'Update Customer/Supplier Name';

                trigger OnAction()
                var
                    ModifyLedgerentries: Codeunit "Modify Ledger entries";
                begin
                    ModifyLedgerentries.UpdateCustomer_Supplier_Name();
                end;
            }
            // action(UpdatGenLedgerentry)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Update Based On The Staging List';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.UpdateGenLedgerentries();
            //     end;
            // }
            // action(Updat_Agent_Ref)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Delete Booking Ids for Payment Lines';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.DeleteBookingIdforPaymentLines();
            //     end;
            // }
            // action(Updat_Agent_Ref)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Delete Booking Ids for Incorrect Records';

            //     trigger OnAction()
            //     var
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         ModifyLedgerentries.DeleteBookingIdforIncorrectRecords();
            //     end;
            // }
            // action(Updat_Agent_Ref_Import_Excel)
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Update Booking ID, Voucher No. - Import Excel';

            //     trigger OnAction()
            //     begin
            //         ReadExcelSheet();
            //         CurrPage.Update();
            //     end;
            // }
            // action("Updat_CustomFields_Of Reversal")
            // {
            //     Image = Description;
            //     ApplicationArea = all;
            //     AccessByPermission = tabledata "G/L Entry" = rimd;
            //     Caption = 'Update Custom field of Reversal';

            //     trigger OnAction()
            //     var
            //         SourceGLEntry: Record "G/L Entry";
            //         ModifyLedgerentries: Codeunit "Modify Ledger entries";
            //     begin
            //         SourceGLEntry.Reset();
            //         SourceGLEntry.SetRange(Reversed, true);
            //         SourceGLEntry.SetRange("Reversed Entry No.", 0);
            //         SourceGLEntry.SetFilter("Reversed by Entry No.", '<>%1', 0);
            //         if SourceGLEntry.FindSet() then
            //             repeat
            //                 ModifyLedgerentries.UpdateCustomfieldWhenReversal(SourceGLEntry);
            //             until SourceGLEntry.Next() = 0;
            //         Message('Process Done..!');
            //     end;
            // }
            //DD- Go-Live-Modification
        }
    }

    procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        FromFile: Text;
        IStream: InStream;
        sheetNo: Integer;
        LineNo: Integer;
        TextConst0002Err: TextConst ENU = 'Excel file not found';
        TextConst0003Msg: TextConst ENU = 'Records are updated.';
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
        GLEntry: Record "G/L Entry";
        GLSetup: Record "General Ledger Setup";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        Dimensionmanagement: Codeunit DimensionManagement;
    begin
        for RowNo := 2 to MaxRowNo do begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GetValueAtCell(RowNo, 1));
            if GLEntry.FindSet() then
                repeat
                    GLEntry.Validate(SRVDTFRM, GetDateValueAtCell(RowNo, 2));
                    GLEntry.Validate(TRX_Date, GetDateValueAtCell(RowNo, 3));
                    GLEntry.Validate("Booking ID Filter", GetValueAtCell(RowNo, 4));
                    GLEntry.Validate("Voucher No Filter", GetValueAtCell(RowNo, 5));
                    GLSetup.Get();
                    TempDimSetEntry.Reset();
                    TempDimSetEntry.DeleteAll();
                    if GLEntry."Global Dimension 1 Code" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", GLEntry."Global Dimension 1 Code");
                        TempDimSetEntry.Insert();
                    end;
                    if GLEntry."Global Dimension 2 Code" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", GLEntry."Global Dimension 2 Code");
                        TempDimSetEntry.Insert();
                    end;
                    if GLEntry."Booking ID Filter" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", GLEntry."Booking ID Filter");
                        TempDimSetEntry.Insert();
                    end;
                    if GLEntry."Voucher No Filter" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", GLEntry."Voucher No Filter");
                        TempDimSetEntry.Insert();
                    end;

                    GLEntry."Dimension Set ID" := Dimensionmanagement.GetDimensionSetID(TempDimSetEntry);
                    GLEntry.Modify();
                until GLEntry.Next() = 0;
        end;
    end;

    local procedure GetValueAtCell(Row_No: Integer; Col_No: Integer): Text
    begin
        If TempExcelBuffer.Get(Row_No, Col_No) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    local procedure GetDateValueAtCell(Row_No: Integer; Col_No: Integer): Date
    var
        CellDate: Date;
    begin
        if TempExcelBuffer.Get(Row_No, Col_No) then begin
            Evaluate(CellDate, TempExcelBuffer."Cell Value as Text");
            exit(CellDate);
        end else
            exit(0D);
    end;

    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        TempNameValueBufferOut: Record "Name/Value Buffer" temporary;
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        MaxRowNo: Integer;
        ColNo: Integer;
        RowNo: Integer;
        FileName: Text;
        SheetName: Text[250];

}