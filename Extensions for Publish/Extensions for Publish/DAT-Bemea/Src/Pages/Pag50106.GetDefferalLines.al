page 50106 "Get Defferal Lines"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Purchase Line - Staging";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the No. field.';
                }
                field(BookingRef_ID; Rec.BookingRef_ID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the BookingRef_ID field.';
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
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field(ShortcutDimCode5; ShortcutDimCode[5])
                {
                    ApplicationArea = Suite;
                    CaptionClass = '1,2,5';
                    TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5),
                                                                  "Dimension Value Type" = CONST(Standard),
                                                                  Blocked = CONST(false));
                    ToolTip = 'Specifies the value of the ShortcutDimCode[5] field.';

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(5, ShortcutDimCode[5]);
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Direct Unit Cost field.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Unit Cost (LCY) field.';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Line Amount field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field("Amt. Deferred Not Invoiced"; Rec."Amt. Deferred Not Invoiced")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Amt. Deferred Not Invoiced field.';
                }
                field("Invoiced Amount"; Rec."Invoiced Amount")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Invoiced Amount field.';
                }
                field("VAT Difference"; Rec."VAT Difference")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the VAT Difference field.';
                }
                field("Customised Tax Amount"; Rec."Customised Tax Amount")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Customised Tax Amount field.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Rec.ShowShortcutDimCode(ShortcutDimCode);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF (CloseAction = ACTION::OK) OR (CloseAction = ACTION::LookupOK) THEN
            CreateInvoiceLines();
    end;

    var
        InvoiceNo: Code[50];
        ShortcutDimCode: array[8] of Code[20];
        BookingRef: Code[50];

    local procedure CreateInvoiceLines()
    var
        PurchaseLineStaging: Record "Purchase Line - Staging";
        PurchaseLine: Record "Purchase Line";
        GLEntry: Record "G/L Entry";
        Item: Record Item;
        PurchaseHeader: Record "Purchase Header";
        EventManagement_DAT: Codeunit "Event Management_DAT";
        POModify: Boolean;
        LineNo: Integer;
        LastEntryNo: Integer;
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        GLSetup: record "General Ledger Setup";
        Dimensionmanagement: Codeunit DimensionManagement;
        PurchasePaybleSetup: Record "Purchases & Payables Setup";
    begin
        CurrPage.SETSELECTIONFILTER(PurchaseLineStaging);
        PurchaseLine.Reset();
        PurchaseLine.SETRANGE("Document No.", InvoiceNo);
        PurchaseLine.DeleteAll();
        PurchaseLine.Reset();

        LineNo := 0;
        POModify := FALSE;

        CLEAR(PurchaseHeader);
        IF PurchaseHeader.GET(PurchaseHeader."Document Type"::Invoice, InvoiceNo) THEN BEGIN
            PurchaseHeader.VALIDATE(TRX_Date, 0D);
            PurchaseHeader.VALIDATE(SRVDTFRM, 0D);
            PurchaseHeader.VALIDATE("Booking ID Filter", '');
            PurchaseHeader.VALIDATE("Voucher No Filter", '');
            PurchaseHeader.VALIDATE("Agent Reference", '');
            PurchaseHeader.Modify();
        END;
        IF PurchaseLineStaging.FindFirst() THEN
            REPEAT
                CLEAR(Item);
                Item.GET(PurchaseLineStaging."No.");

                GLEntry.Reset();
                GLEntry.SETCURRENTKEY("Document No.", "G/L Account No.");
                GLEntry.SETRANGE("Document No.", PurchaseLineStaging."Document No.");
                GLEntry.SETRANGE("G/L Account No.", Item."Deferred GL Account No.");
                GLEntry.SETRANGE("Staging Line No.", PurchaseLineStaging."Line No.");
                IF GLEntry.FindFirst() THEN
                    REPEAT
                        LineNo += 10000;
                        PurchaseLine.Init();
                        PurchaseLine.VALIDATE("Document Type", PurchaseLine."Document Type"::Invoice);
                        PurchaseLine.VALIDATE("Document No.", InvoiceNo);
                        PurchaseLine.VALIDATE("Line No.", LineNo);
                        PurchaseLine.VALIDATE(Type, PurchaseLine.Type::"G/L Account");
                        PurchaseLine.VALIDATE("No.", GLEntry."G/L Account No.");

                        // DD_24_07_2025
                        PurchaseLine.Validate("Techno Heaven", PurchaseLineStaging."Techno Heaven");
                        PurchaseLine.Validate("Travel Box", PurchaseLineStaging."Travel Box");
                        // DD_24_07_2025

                        PurchaseLine.VALIDATE(Quantity, PurchaseLineStaging.Quantity);
                        PurchaseLine.VALIDATE("Customised PO No.", PurchaseLineStaging."Document No.");
                        PurchaseLine.VALIDATE("Customised PO Line No.", PurchaseLineStaging."Line No.");
                        // PurchaseLine.VALIDATE("Tax Deferred Not Invoiced",PurchaseLineStaging."Customised Tax Amount");//BEGSuba 08282019
                        //BEGNIYAZ
                        PurchaseLine.VALIDATE(TRX_Date, PurchaseLineStaging.TRX_Date);
                        PurchaseLine.VALIDATE(SRVDTFRM, PurchaseLineStaging.SRVDTFRM);
                        PurchaseLine.VALIDATE("Booking ID Filter", PurchaseLineStaging.BookingRef_ID);
                        PurchaseLine.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
                        PurchaseLine.VALIDATE("Agent Reference", PurchaseLineStaging."Agent Reference");
                        PurchaseLine.VALIDATE("Check-In Date", PurchaseLineStaging."Check In Date");
                        PurchaseLine.VALIDATE("Check-Out Date", PurchaseLineStaging."Check Out Date");
                        PurchaseLine.Validate("Stag Entry_ID", PurchaseLineStaging."Stag Entry_ID");//Akhil 260708
                        //BEGNIYAZ
                        IF PurchaseLine.Quantity <> 0 THEN
                            PurchaseLine.VALIDATE("Direct Unit Cost", ABS((PurchaseLineStaging.Amount) - ABS(PurchaseLineStaging."Invoiced Amount")) / PurchaseLine.Quantity)
                        ELSE
                            PurchaseLine.VALIDATE("Direct Unit Cost", ABS((ABS(PurchaseLineStaging.Amount) - ABS(PurchaseLineStaging."Invoiced Amount"))));
                        PurchaseLine.VALIDATE("Unit of Measure Code", PurchaseLineStaging."Unit of Measure Code");
                        IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount" THEN
                            PurchaseLine.VALIDATE("VAT Difference", -((PurchaseLineStaging."Fixed Amount VAT" * PurchaseLineStaging."Customised VAT %") / 100));
                        //MESSAGE(FORMAT(PurchaseLine."VAT Difference"));

                        InsertDimensionValues(PurchaseLineStaging);
                        GLSetup.Get();
                        TempDimSetEntry.Reset();
                        TempDimSetEntry.DeleteAll();
                        if PurchaseLineStaging."Shortcut Dimension 1 Code" <> '' then begin
                            TempDimSetEntry.Init();
                            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                            TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Shortcut Dimension 1 Code");
                            TempDimSetEntry.Insert();
                        end;
                        if PurchaseLineStaging."Shortcut Dimension 2 Code" <> '' then begin
                            TempDimSetEntry.Init();
                            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                            TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Shortcut Dimension 2 Code");
                            TempDimSetEntry.Insert();
                        end;
                        if PurchaseLineStaging.BookingRef_ID <> '' then begin
                            TempDimSetEntry.Init();
                            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                            TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging.BookingRef_ID);
                            TempDimSetEntry.Insert();
                        end;
                        if PurchaseLineStaging."Voucher No Filter" <> '' then begin
                            TempDimSetEntry.Init();
                            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                            TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Voucher No Filter");
                            TempDimSetEntry.Insert();
                        end;
                        PurchaseLine.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
                        // PurchaseLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
                        PurchaseLine.VALIDATE(CostAmt, PurchaseLine."Direct Unit Cost"); //BEGSuba 02072019
                        PurchaseLine.Insert();
                        CLEAR(PurchaseHeader);
                        IF NOT POModify THEN
                            IF PurchaseHeader.GET(PurchaseHeader."Document Type"::Invoice, InvoiceNo) THEN BEGIN
                                PurchaseHeader.VALIDATE(TRX_Date, PurchaseLineStaging.TRX_Date);
                                PurchaseHeader.VALIDATE(SRVDTFRM, PurchaseLineStaging.SRVDTFRM);
                                PurchaseHeader.VALIDATE("Booking ID Filter", PurchaseLineStaging.BookingRef_ID);
                                PurchaseHeader.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
                                PurchaseHeader.VALIDATE("Agent Reference", PurchaseLineStaging."Agent Reference");

                                // DD_24_07_2025
                                PurchaseHeader.Validate("Techno Heaven", PurchaseLineStaging."Techno Heaven");
                                PurchaseHeader.Validate("Travel Box", PurchaseLineStaging."Travel Box");
                                // DD_24_07_2025

                                PurchaseHeader.Modify();
                                POModify := TRUE;
                            END;
                    UNTIL GLEntry.Next() = 0;
                // DD - Temp Start
                if not POModify then begin
                    PurchasePaybleSetup.Get();
                    LineNo += 10000;
                    PurchaseLine.Init();
                    PurchaseLine.VALIDATE("Document Type", PurchaseLine."Document Type"::Invoice);
                    PurchaseLine.VALIDATE("Document No.", InvoiceNo);
                    PurchaseLine.VALIDATE("Line No.", LineNo);
                    PurchaseLine.VALIDATE(Type, PurchaseLine.Type::"G/L Account");

                    PurchaseLine.VALIDATE("No.", PurchasePaybleSetup."Default Def. G/L ");

                    // DD_24_07_2025
                    PurchaseLine.Validate("Techno Heaven", PurchaseLineStaging."Techno Heaven");
                    PurchaseLine.Validate("Travel Box", PurchaseLineStaging."Travel Box");
                    // DD_24_07_2025

                    PurchaseLine.VALIDATE(Quantity, PurchaseLineStaging.Quantity);
                    PurchaseLine.VALIDATE("Customised PO No.", PurchaseLineStaging."Document No.");
                    PurchaseLine.VALIDATE("Customised PO Line No.", PurchaseLineStaging."Line No.");
                    // PurchaseLine.VALIDATE("Tax Deferred Not Invoiced",PurchaseLineStaging."Customised Tax Amount");//BEGSuba 08282019
                    //BEGNIYAZ
                    PurchaseLine.VALIDATE(TRX_Date, PurchaseLineStaging.TRX_Date);
                    PurchaseLine.VALIDATE(SRVDTFRM, PurchaseLineStaging.SRVDTFRM);
                    PurchaseLine.VALIDATE("Booking ID Filter", PurchaseLineStaging.BookingRef_ID);
                    PurchaseLine.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
                    PurchaseLine.VALIDATE("Agent Reference", PurchaseLineStaging."Agent Reference");
                    PurchaseLine.VALIDATE("Check-In Date", PurchaseLineStaging."Check In Date");
                    PurchaseLine.VALIDATE("Check-Out Date", PurchaseLineStaging."Check Out Date");
                    //BEGNIYAZ
                    IF PurchaseLine.Quantity <> 0 THEN
                        PurchaseLine.VALIDATE("Direct Unit Cost", ABS((PurchaseLineStaging.Amount) - ABS(PurchaseLineStaging."Invoiced Amount")) / PurchaseLine.Quantity)
                    ELSE
                        PurchaseLine.VALIDATE("Direct Unit Cost", ABS((ABS(PurchaseLineStaging.Amount) - ABS(PurchaseLineStaging."Invoiced Amount"))));
                    PurchaseLine.VALIDATE("Unit of Measure Code", PurchaseLineStaging."Unit of Measure Code");
                    IF PurchaseLineStaging."VAT Calculation Based" = PurchaseLineStaging."VAT Calculation Based"::"Fixed Amount" THEN
                        PurchaseLine.VALIDATE("VAT Difference", -((PurchaseLineStaging."Fixed Amount VAT" * PurchaseLineStaging."Customised VAT %") / 100));
                    //MESSAGE(FORMAT(PurchaseLine."VAT Difference"));
                    InsertDimensionValues(PurchaseLineStaging);
                    GLSetup.Get();
                    TempDimSetEntry.Reset();
                    TempDimSetEntry.DeleteAll();
                    if PurchaseLineStaging."Shortcut Dimension 1 Code" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Shortcut Dimension 1 Code");
                        TempDimSetEntry.Insert();
                    end;
                    if PurchaseLineStaging."Shortcut Dimension 2 Code" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Shortcut Dimension 2 Code");
                        TempDimSetEntry.Insert();
                    end;
                    if PurchaseLineStaging.BookingRef_ID <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging.BookingRef_ID);
                        TempDimSetEntry.Insert();
                    end;
                    if PurchaseLineStaging."Voucher No Filter" <> '' then begin
                        TempDimSetEntry.Init();
                        TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                        TempDimSetEntry.Validate("Dimension Value Code", PurchaseLineStaging."Voucher No Filter");
                        TempDimSetEntry.Insert();
                    end;
                    PurchaseLine.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));

                    // PurchaseLine.VALIDATE("Dimension Set ID", PurchaseLineStaging."Dimension Set ID");
                    PurchaseLine.VALIDATE(CostAmt, PurchaseLine."Direct Unit Cost"); //BEGSuba 02072019
                    PurchaseLine.Insert();
                    CLEAR(PurchaseHeader);
                    IF NOT POModify THEN
                        IF PurchaseHeader.GET(PurchaseHeader."Document Type"::Invoice, InvoiceNo) THEN BEGIN
                            PurchaseHeader.VALIDATE(TRX_Date, PurchaseLineStaging.TRX_Date);
                            PurchaseHeader.VALIDATE(SRVDTFRM, PurchaseLineStaging.SRVDTFRM);
                            PurchaseHeader.VALIDATE("Booking ID Filter", PurchaseLineStaging.BookingRef_ID);
                            PurchaseHeader.VALIDATE("Voucher No Filter", PurchaseLineStaging."Voucher No Filter");
                            PurchaseHeader.VALIDATE("Agent Reference", PurchaseLineStaging."Agent Reference");

                            // DD_24_07_2025
                            PurchaseHeader.Validate("Techno Heaven", PurchaseLineStaging."Techno Heaven");
                            PurchaseHeader.Validate("Travel Box", PurchaseLineStaging."Travel Box");
                            // DD_24_07_2025

                            PurchaseHeader.Modify();
                            POModify := TRUE;
                        END;
                end;
            // DD - Temp End

            UNTIL PurchaseLineStaging.Next() = 0;
        //CurrPage.UPDATE;
        //CurrPage.CLOSE
    end;

    // [Scope('Internal')]
    procedure SetInvoiceNo(InvNo: Code[50])
    begin
        InvoiceNo := InvNo;
    end;

    local procedure InsertDimensionValues(PurchaseLineStaging: Record "Purchase Line - Staging")
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        DimensionValue: Record "Dimension Value";
    begin
        Clear(GeneralLedgerSetup);
        GeneralLedgerSetup.Get();
        Clear(DimensionValue);
        if not DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 3 Code", PurchaseLineStaging.BookingRef_ID) then begin
            DimensionValue.Reset();
            DimensionValue.Init();
            DimensionValue.Validate("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 3 Code");
            DimensionValue.Validate(Code, PurchaseLineStaging.BookingRef_ID);
            DimensionValue.Validate(Name, PurchaseLineStaging.BookingRef_ID);
            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
            DimensionValue.Validate("Global Dimension No.", 3);
            DimensionValue.Insert();
        end;
        if not DimensionValue.Get(GeneralLedgerSetup."Shortcut Dimension 4 Code", PurchaseLineStaging."Voucher No Filter") then begin
            DimensionValue.Reset();
            DimensionValue.Init();
            DimensionValue.Validate("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 4 Code");
            DimensionValue.Validate(Code, PurchaseLineStaging."Voucher No Filter");
            DimensionValue.Validate(Name, PurchaseLineStaging."Voucher No Filter");
            DimensionValue.Validate("Dimension Value Type", DimensionValue."Dimension Value Type"::Standard);
            DimensionValue.Validate("Global Dimension No.", 4);
            DimensionValue.Insert();
        end;
    end;
}