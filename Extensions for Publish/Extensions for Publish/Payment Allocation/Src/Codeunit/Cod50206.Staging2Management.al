codeunit 50206 "Staging 2 Management"
{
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
        PurchaseHeaderStaging2: Record "Purchase Header - Staging2";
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
        PurchaseHeaderStaging2: Record "Purchase Header - Staging2";
        StagingTable: Record "Staging Table";
        StagingTechnoHeaven: Record "Staging Techno Heaven";
    begin
        for RowNo := 2 to MaxRowNo do begin

            PurchaseHeaderStaging2.Reset();

            PurchaseHeaderStaging2.Init();
            Evaluate(PurchaseHeaderStaging2."Entry No.", GetValueAtCell(RowNo, 1));
            PurchaseHeaderStaging2.Validate("Entry No.");
            Evaluate(PurchaseHeaderStaging2."Document Type", GetValueAtCell(RowNo, 2));
            PurchaseHeaderStaging2.Validate("Document Type");
            Evaluate(PurchaseHeaderStaging2."Document No.", GetValueAtCell(RowNo, 3));
            PurchaseHeaderStaging2.Validate("Document No.");
            Evaluate(PurchaseHeaderStaging2."Buy-from Vendor No.", GetValueAtCell(RowNo, 4));
            PurchaseHeaderStaging2.Validate("Buy-from Vendor No.");
            Evaluate(PurchaseHeaderStaging2."Pay-to Vendor No.", GetValueAtCell(RowNo, 5));
            PurchaseHeaderStaging2.Validate("Pay-to Vendor No.");
            Evaluate(PurchaseHeaderStaging2."Posting Description", GetValueAtCell(RowNo, 6));
            Evaluate(PurchaseHeaderStaging2."Posting Date", GetValueAtCell(RowNo, 7));
            PurchaseHeaderStaging2.Validate("Posting Date");
            Evaluate(PurchaseHeaderStaging2."Order Date", GetValueAtCell(RowNo, 8));
            Evaluate(PurchaseHeaderStaging2."Due Date", GetValueAtCell(RowNo, 9));
            Evaluate(PurchaseHeaderStaging2.TRX_Date, GetValueAtCell(RowNo, 10));
            Evaluate(PurchaseHeaderStaging2.SRVDTFRM, GetValueAtCell(RowNo, 11));
            Evaluate(PurchaseHeaderStaging2."Booking ID Filter", GetValueAtCell(RowNo, 12));
            Evaluate(PurchaseHeaderStaging2."Voucher No Filter", GetValueAtCell(RowNo, 13));
            Evaluate(PurchaseHeaderStaging2."Vendor Invoice No.", GetValueAtCell(RowNo, 14));
            Evaluate(PurchaseHeaderStaging2."Vendor Cr. Memo No.", GetValueAtCell(RowNo, 15));
            Evaluate(PurchaseHeaderStaging2."From Template", GetValueAtCell(RowNo, 16));
            Evaluate(PurchaseHeaderStaging2.Created, GetValueAtCell(RowNo, 17));
            Evaluate(PurchaseHeaderStaging2.Invoiced, GetValueAtCell(RowNo, 18));
            Evaluate(PurchaseHeaderStaging2."Your Reference", GetValueAtCell(RowNo, 19));
            Evaluate(PurchaseHeaderStaging2."Line No.", GetValueAtCell(RowNo, 20));
            Evaluate(PurchaseHeaderStaging2.Type, GetValueAtCell(RowNo, 21));
            PurchaseHeaderStaging2.Validate(Type);
            Evaluate(PurchaseHeaderStaging2."Item No.", GetValueAtCell(RowNo, 22));
            PurchaseHeaderStaging2.Validate("Item No.");
            Evaluate(PurchaseHeaderStaging2.Description, GetValueAtCell(RowNo, 23));
            Evaluate(PurchaseHeaderStaging2.Quantity, GetValueAtCell(RowNo, 24));
            Evaluate(PurchaseHeaderStaging2."Direct Unit Cost", GetValueAtCell(RowNo, 25));
            Evaluate(PurchaseHeaderStaging2."VAT Prod. Posting Group", GetValueAtCell(RowNo, 26));
            PurchaseHeaderStaging2.Validate("VAT Prod. Posting Group");
            Evaluate(PurchaseHeaderStaging2."VAT Amount", GetValueAtCell(RowNo, 27));
            Evaluate(PurchaseHeaderStaging2."Customised PO No.", GetValueAtCell(RowNo, 28));
            Evaluate(PurchaseHeaderStaging2."Customised PO Line No.", GetValueAtCell(RowNo, 29));
            Evaluate(PurchaseHeaderStaging2."Currency Code", GetValueAtCell(RowNo, 30));
            PurchaseHeaderStaging2.Validate("Currency Code");
            Evaluate(PurchaseHeaderStaging2."Currency Factor", GetValueAtCell(RowNo, 31));
            Evaluate(PurchaseHeaderStaging2."Shortcut Dimension 1 Code", GetValueAtCell(RowNo, 32));
            PurchaseHeaderStaging2.Validate("Shortcut Dimension 1 Code");
            Evaluate(PurchaseHeaderStaging2."Shortcut Dimension 2 Code", GetValueAtCell(RowNo, 33));
            PurchaseHeaderStaging2.Validate("Shortcut Dimension 2 Code");

            if PurchaseHeaderStaging2."Booking ID Filter" <> '' then begin
                StagingTable.Reset();
                StagingTable.SetRange(BOOKING_ID, PurchaseHeaderStaging2."Booking ID Filter");
                if StagingTable.FindSet() then begin
                    PurchaseHeaderStaging2.Validate("Travel Box", true);
                    PurchaseHeaderStaging2.Validate("Techno Heaven", false);
                end;

                StagingTechnoHeaven.Reset();
                StagingTechnoHeaven.SetRange(BOOKING_ID, PurchaseHeaderStaging2."Booking ID Filter");
                if StagingTechnoHeaven.FindSet() then begin
                    PurchaseHeaderStaging2.Validate("Techno Heaven", true);
                    PurchaseHeaderStaging2.Validate("Travel Box", false);
                end;
            end;

            if not PurchaseHeaderStaging2.Insert() then
                PurchaseHeaderStaging2.Modify();
        end;
    end;

    local procedure GetValueAtCell(Row_No: Integer; Col_No: Integer): Text
    begin
        If TempExcelBuffer.Get(Row_No, Col_No) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;

    procedure CreatePurchaseRecord(PurchaseHeaderStaging2: Record "Purchase Header - Staging2")
    var
        PurchaseHeader: Record "Purchase Header";
        Purchaseline: Record "Purchase Line";
        Message001MSG: Label 'The purchase %1 - %2 is created.', Comment = '%1 = PurchaseHeader."Document Type";%2=PurchaseHeader."No."';
    begin
        PurchaseHeader.Reset();
        PurchaseHeader.Init();
        PurchaseHeader.Validate("Document Type", PurchaseHeaderStaging2."Document Type");
        PurchaseHeader.Validate("No.", PurchaseHeaderStaging2."Document No.");
        PurchaseHeader.Validate("Buy-from Vendor No.", PurchaseHeaderStaging2."Buy-from Vendor No.");
        PurchaseHeader.Validate("Posting Date", PurchaseHeaderStaging2."Posting Date");
        PurchaseHeader.Validate("TRX_Date", PurchaseHeaderStaging2."TRX_Date");
        PurchaseHeader.Validate("Due Date", PurchaseHeaderStaging2."Due Date");
        PurchaseHeader.Validate("Currency Code", PurchaseHeaderStaging2."Currency Code");
        PurchaseHeader.Validate("Currency Factor", PurchaseHeaderStaging2."Currency Factor");
        PurchaseHeader.Validate("Vendor Invoice No.", PurchaseHeaderStaging2."Vendor Invoice No.");
        PurchaseHeader.Validate("Vendor Cr. Memo No.", PurchaseHeaderStaging2."Vendor Cr. Memo No.");
        PurchaseHeader.Validate("Posting Description", PurchaseHeaderStaging2."Posting Description");
        PurchaseHeader.Validate(SRVDTFRM, PurchaseHeaderStaging2.SRVDTFRM);
        PurchaseHeader.Validate("Booking ID Filter", PurchaseHeaderStaging2."Booking ID Filter");
        PurchaseHeader.Validate("Voucher No Filter", PurchaseHeaderStaging2."Voucher No Filter");
        PurchaseHeader.Validate("From Template", PurchaseHeaderStaging2."From Template");
        PurchaseHeader.Validate("Order Date", PurchaseHeaderStaging2."Order Date");
        PurchaseHeader.Validate("Your Reference", PurchaseHeaderStaging2."Your Reference");
        PurchaseHeader.Validate("Travel Box", PurchaseHeaderStaging2."Travel Box");
        PurchaseHeader.Validate("Techno Heaven", PurchaseHeaderStaging2."Techno Heaven");
        PurchaseHeader.Validate(Status, PurchaseHeaderStaging2.Status);
        if PurchaseHeader.Insert(true) then
            UpdateDimensions(PurchaseHeader, PurchaseHeaderStaging2);

        Purchaseline.Reset();
        Purchaseline.Init();
        Purchaseline.Validate("Document Type", PurchaseHeader."Document Type");
        Purchaseline.Validate("Document No.", PurchaseHeader."No.");
        Purchaseline.Validate("Line No.", PurchaseHeaderStaging2."Line No.");

        if PurchaseHeaderStaging2.Type = PurchaseHeaderStaging2.Type::Item then
            Purchaseline.Validate(Type, Purchaseline.Type::Item);

        if PurchaseHeaderStaging2.Type = PurchaseHeaderStaging2.Type::"G/L Account" then
            Purchaseline.Validate(Type, Purchaseline.Type::"G/L Account");

        Purchaseline.Validate("No.", PurchaseHeaderStaging2."Item No.");
        Purchaseline.Validate(Description, PurchaseHeaderStaging2.Description);
        Purchaseline.Validate(Quantity, PurchaseHeaderStaging2.Quantity);
        Purchaseline.Validate("Buy-from Vendor No.", PurchaseHeaderStaging2."Buy-from Vendor No.");
        Purchaseline.Validate("Direct Unit Cost", PurchaseHeaderStaging2."Direct Unit Cost");
        Purchaseline.Validate("VAT Prod. Posting Group", PurchaseHeaderStaging2."VAT Prod. Posting Group");
        Purchaseline.Validate("VAT Difference", PurchaseHeaderStaging2."VAT Difference");
        Purchaseline.Validate("Customised PO Line No.", PurchaseHeaderStaging2."Customised PO Line No.");
        Purchaseline.Validate(TRX_Date, PurchaseHeaderStaging2.TRX_Date);
        Purchaseline.Validate(SRVDTFRM, PurchaseHeaderStaging2.SRVDTFRM);
        Purchaseline.Validate("Booking ID Filter", PurchaseHeaderStaging2."Booking ID Filter");
        Purchaseline.Validate("Voucher No Filter", PurchaseHeaderStaging2."Voucher No Filter");
        Purchaseline.Validate("From Template", PurchaseHeaderStaging2."From Template");
        Purchaseline.Validate("Travel Box", PurchaseHeaderStaging2."Travel Box");
        Purchaseline.Validate("Techno Heaven", PurchaseHeaderStaging2."Techno Heaven");
        if Purchaseline.Insert(true) then
            Message(Message001MSG, PurchaseHeader."Document Type", PurchaseHeader."No.");

    end;

    local procedure UpdateDimensions(PurchaseHeader: Record "Purchase Header"; PurchaseHeaderStaging2: Record "Purchase Header - Staging2")
    begin
        PurchaseHeader.Validate("Shortcut Dimension 1 Code", PurchaseHeaderStaging2."Shortcut Dimension 1 Code");
        PurchaseHeader.Validate("Shortcut Dimension 2 Code", PurchaseHeaderStaging2."Shortcut Dimension 2 Code");
    end;

    procedure UpdatePurchaseDocument(PurchaseHeaderStaging2: Record "Purchase Header - Staging2")
    var
        PurchaseHeader: Record "Purchase Header";
        Purchaseline: Record "Purchase Line";
        IsHeaderModify, IsLineModify : Boolean;
    begin
        IsHeaderModify := false;
        PurchaseHeader.Reset();
        PurchaseHeader.SetRange("Document Type", PurchaseHeaderStaging2."Document Type");
        PurchaseHeader.SetRange("No.", PurchaseHeaderStaging2."Document No.");
        if PurchaseHeader.FindFirst() then begin
            if PurchaseHeaderStaging2."Pay-to Vendor No." <> PurchaseHeader."Pay-to Vendor No." then begin
                PurchaseHeader.Validate("Pay-to Vendor No.", PurchaseHeaderStaging2."Pay-to Vendor No.");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Vendor Invoice No." <> PurchaseHeader."Vendor Invoice No." then begin
                PurchaseHeader.Validate("Vendor Invoice No.", PurchaseHeaderStaging2."Vendor Invoice No.");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Order Date" <> PurchaseHeader."Order Date" then begin
                PurchaseHeader.Validate("Order Date", PurchaseHeaderStaging2."Order Date");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Your Reference" <> PurchaseHeader."Your Reference" then begin
                PurchaseHeader.Validate("Your Reference", PurchaseHeaderStaging2."Your Reference");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Vendor Cr. Memo No." <> PurchaseHeader."Vendor Cr. Memo No." then begin
                PurchaseHeader.Validate("Vendor Cr. Memo No.", PurchaseHeaderStaging2."Vendor Cr. Memo No.");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Posting Description" <> PurchaseHeader."Posting Description" then begin
                PurchaseHeader.Validate("Posting Description", PurchaseHeaderStaging2."Posting Description");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Currency Code" <> PurchaseHeader."Currency Code" then begin
                PurchaseHeader.Validate("Currency Code", PurchaseHeaderStaging2."Currency Code");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Currency Factor" <> PurchaseHeader."Currency Factor" then begin
                PurchaseHeader.Validate("Currency Factor", PurchaseHeaderStaging2."Currency Factor");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Posting Date" <> PurchaseHeader."Posting Date" then begin
                PurchaseHeader.Validate("Posting Date", PurchaseHeaderStaging2."Posting Date");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Due Date" <> PurchaseHeader."Due Date" then begin
                PurchaseHeader.Validate("Due Date", PurchaseHeaderStaging2."Due Date");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2.TRX_Date <> PurchaseHeader.TRX_Date then begin
                PurchaseHeader.Validate(TRX_Date, PurchaseHeaderStaging2.TRX_Date);
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2.SRVDTFRM <> PurchaseHeader.SRVDTFRM then begin
                PurchaseHeader.Validate(SRVDTFRM, PurchaseHeaderStaging2.SRVDTFRM);
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Booking ID Filter" <> PurchaseHeader."Booking ID Filter" then begin
                PurchaseHeader.Validate("Booking ID Filter", PurchaseHeaderStaging2."Booking ID Filter");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Voucher No Filter" <> PurchaseHeader."Voucher No Filter" then begin
                PurchaseHeader.Validate("Voucher No Filter", PurchaseHeaderStaging2."Voucher No Filter");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Shortcut Dimension 1 Code" <> PurchaseHeader."Shortcut Dimension 1 Code" then begin
                PurchaseHeader.Validate("Shortcut Dimension 1 Code", PurchaseHeaderStaging2."Shortcut Dimension 1 Code");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Shortcut Dimension 2 Code" <> PurchaseHeader."Shortcut Dimension 2 Code" then begin
                PurchaseHeader.Validate("Shortcut Dimension 2 Code", PurchaseHeaderStaging2."Shortcut Dimension 2 Code");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."From Template" <> PurchaseHeader."From Template" then begin
                PurchaseHeader.Validate("From Template", PurchaseHeaderStaging2."From Template");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2."Travel Box" <> PurchaseHeader."Travel Box" then begin
                PurchaseHeader.Validate("Travel Box", PurchaseHeaderStaging2."Travel Box");
                IsHeaderModify := true;
            end;
            if PurchaseHeaderStaging2.Status <> PurchaseHeader.Status then begin
                PurchaseHeader.Validate(Status, PurchaseHeaderStaging2.Status);
                IsHeaderModify := true;
            end;
        end else begin
            Message('No records are found to modify.');
            exit;
        end;

        Purchaseline.Reset();
        Purchaseline.SetRange("Document Type", PurchaseHeaderStaging2."Document Type");
        Purchaseline.SetRange("Document No.", PurchaseHeaderStaging2."Document No.");
        Purchaseline.SetRange("Line No.", PurchaseHeaderStaging2."Line No.");
        if Purchaseline.FindFirst() then begin
            if PurchaseHeaderStaging2.Type <> Purchaseline.Type then begin
                Purchaseline.Validate(Type, PurchaseHeaderStaging2.Type);
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Item No." <> Purchaseline."No." then begin
                Purchaseline.Validate("No.", PurchaseHeaderStaging2."Item No.");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2.Description <> Purchaseline.Description then begin
                Purchaseline.Validate(Description, PurchaseHeaderStaging2.Description);
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2.Quantity <> Purchaseline.Quantity then begin
                Purchaseline.Validate(Quantity, PurchaseHeaderStaging2.Quantity);
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Direct Unit Cost" <> Purchaseline."Direct Unit Cost" then begin
                Purchaseline.Validate("Direct Unit Cost", PurchaseHeaderStaging2."Direct Unit Cost");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."VAT Prod. Posting Group" <> Purchaseline."VAT Prod. Posting Group" then begin
                Purchaseline.Validate("VAT Prod. Posting Group", PurchaseHeaderStaging2."VAT Prod. Posting Group");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."VAT Difference" <> Purchaseline."VAT Difference" then begin
                Purchaseline.Validate("VAT Difference", PurchaseHeaderStaging2."VAT Difference");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Customised PO No." <> Purchaseline."Customised PO No." then begin
                Purchaseline.Validate("Customised PO No.", PurchaseHeaderStaging2."Customised PO No.");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Customised PO Line No." <> Purchaseline."Customised PO Line No." then begin
                Purchaseline.Validate("Customised PO Line No.", PurchaseHeaderStaging2."Customised PO Line No.");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2.TRX_Date <> Purchaseline.TRX_Date then begin
                Purchaseline.Validate(TRX_Date, PurchaseHeaderStaging2.TRX_Date);
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2.SRVDTFRM <> Purchaseline.SRVDTFRM then begin
                Purchaseline.Validate(SRVDTFRM, PurchaseHeaderStaging2.SRVDTFRM);
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Booking ID Filter" <> Purchaseline."Booking ID Filter" then begin
                Purchaseline.Validate("Booking ID Filter", PurchaseHeaderStaging2."Booking ID Filter");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Voucher No Filter" <> Purchaseline."Voucher No Filter" then begin
                Purchaseline.Validate("Voucher No Filter", PurchaseHeaderStaging2."Voucher No Filter");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."From Template" <> Purchaseline."From Template" then begin
                Purchaseline.Validate("From Template", PurchaseHeaderStaging2."From Template");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Travel Box" <> Purchaseline."Travel Box" then begin
                Purchaseline.Validate("Travel Box", PurchaseHeaderStaging2."Travel Box");
                IsLineModify := true;
            end;
            if PurchaseHeaderStaging2."Techno Heaven" <> Purchaseline."Techno Heaven" then begin
                Purchaseline.Validate("Techno Heaven", PurchaseHeaderStaging2."Techno Heaven");
                IsLineModify := true;
            end;
        end;

        if IsHeaderModify then
            PurchaseHeader.Modify(true);

        if IsLineModify then
            Purchaseline.Modify(true);

        if (IsHeaderModify) or (IsLineModify) then
            Message('The Purchase %1 - %2 is modified.', PurchaseHeaderStaging2."Document Type", PurchaseHeaderStaging2."Document No.")
        else
            Message('No changes where found.');
    end;

    procedure ExportStagingPurchaseInvoice()
    var
        PurchaseHeaderStaging2: Record "Purchase Header - Staging2";
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Entry No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Document Type', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Document No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Buy-from Vendor No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Pay-to Vendor No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Posting Description', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Posting Date', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Order Date', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Due Date', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TRX_Date', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('SRVDTFRM', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Booking ID Filter', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Voucher No. Filter', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Vendor Invoice No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Vendor Cr. Memo No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('From Template', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Created', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Invoiced', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Your Reference', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Line No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Type', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Item No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Description', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Quantity', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Direct Unit Cost', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('VAT Prod. Posting Group', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('VAT Amount', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Customised PO No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Customised PO Line No.', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Currency Code', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Currency Factor', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Shortcut Dimension 1 Code', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Shortcut Dimension 2 Code', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);

        PurchaseHeaderStaging2.Reset();
        PurchaseHeaderStaging2.SetAscending("Entry No.", true);
        if PurchaseHeaderStaging2.FindSet() then
            repeat
                TempExcelBuffer.NewRow();
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Entry No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Document Type", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Document No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Buy-from Vendor No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Pay-to Vendor No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Posting Description", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Posting Date", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Order Date", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Due Date", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.TRX_Date, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.SRVDTFRM, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Booking ID Filter", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Voucher No Filter", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Vendor Invoice No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Vendor Cr. Memo No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."From Template", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.Created, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.Invoiced, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Your Reference", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Line No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.Type, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Item No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.Description, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2.Quantity, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Direct Unit Cost", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."VAT Prod. Posting Group", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."VAT Amount", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Customised PO No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Customised PO Line No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Currency Code", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Currency Factor", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Shortcut Dimension 1 Code", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
                TempExcelBuffer.AddColumn(PurchaseHeaderStaging2."Shortcut Dimension 2 Code", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
            until PurchaseHeaderStaging2.Next() = 0;

        TempExcelBuffer.CreateNewBook('Staging Purchase Invoice');
        TempExcelBuffer.WriteSheet('Staging Purchase Invoice', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Export - Staging Purchase Invoice');
        TempExcelBuffer.OpenExcel();
    end;
}