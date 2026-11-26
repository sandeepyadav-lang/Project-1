table 50110 "Purchase Import Staging"
{
    Caption = 'Purchase Import Staging';
    DataClassification = ToBeClassified;
    LookupPageId = "Purchase Import Staging";
    DrillDownPageId = "Purchase Import Staging";

    fields
    {
        field(1; ENTRY_ID; Integer) //Reverted Code[20] -> Integer By VG 25/09/2026. No. Series now handled by field "No."
        {
            Caption = 'ENTRY_ID';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if ENTRY_ID <> xRec.ENTRY_ID then begin
                    PurchaseSetup.Get();
                    NoSeries.TestManual(PurchaseSetup."Purchase Import Staging");
                    "No Series" := '';
                end;
            end;
        }
        //Added BY VG 25/09/2026 - New column, No. Series driven (manual entry allowed if series is set to Manual Nos.)
        field(146; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;


        }
        field(2; CUSTOMER_NO; Code[20])
        {
            Caption = 'CUSTOMER_NO';
            DataClassification = ToBeClassified;
        }
        field(3; TRX_DATE; Date)
        {
            Caption = 'DATE';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                DUE_DATE := TRX_DATE; // Default: DUE_DATE = TRX_DATE
            end;
        }
        field(4; GL_DATE; Date)
        {
            Caption = 'GL_DATE';
            DataClassification = ToBeClassified;
        }
        field(5; DUE_DATE; Date)
        {
            Caption = 'DUE_DATE';
            DataClassification = ToBeClassified;
        }
        field(6; CURRENCY_CODE_SH; Code[10])
        {
            Caption = 'CURRENCY';
            DataClassification = ToBeClassified;
        }
        field(7; CONVERSION_RATE_SH; Decimal)
        {
            Caption = 'CONVERSION_RATE_SH';
            DataClassification = ToBeClassified;
        }
        field(8; SALESPERSON_CODE; Code[20])
        {
            Caption = 'SALESPERSON_CODE';
            DataClassification = ToBeClassified;
        }
        field(9; TRANSACTION_ID; Code[20])
        {
            Caption = 'TRANSACTION_ID';
            DataClassification = ToBeClassified;
        }
        field(10; DATA_SOURCE; Text[20])
        {
            Caption = 'DATA_SOURCE';
            DataClassification = ToBeClassified;
        }
        field(11; "LINE_NO."; Integer)
        {
            Caption = 'LINE_NO.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ORIG_SYSTEM_REF_LINE_ID := "LINE_NO."; // Default: ORIG_SYSTEM_REF_LINE_ID = LINE_NO.
            end;
        }
        field(12; TRX_NUMBER; Code[20])
        {
            Caption = 'TRX_NUMBER';
            DataClassification = ToBeClassified;
        }
        field(13; SRVTYPCOD; Code[20])
        {
            Caption = 'SERVICE TYPE';
            DataClassification = ToBeClassified;
        }
        field(14; SRVDTFRM; Date)
        {
            Caption = 'TRAVEL DATE';
            DataClassification = ToBeClassified;
        }
        field(15; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            DataClassification = ToBeClassified;
        }
        field(16; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = ToBeClassified;
            InitValue = 1;
        }
        field(17; "Sales Price incl all Taxes"; Decimal)
        {
            Caption = 'Sales Price incl all Taxes';
            DataClassification = ToBeClassified;
        }
        field(18; "Purchase Cost incl all Taxes"; Decimal)
        {
            Caption = 'COST (Inc. VAT)';
            DataClassification = ToBeClassified;
        }
        field(19; "Business Entity"; Code[20])
        {
            Caption = 'Business Entity';
            DataClassification = ToBeClassified;
        }
        field(20; BOOKING_ID; Code[20])
        {
            Caption = 'PROJECT REF';
            DataClassification = ToBeClassified;
        }
        field(21; "Voucher Number"; Code[20])
        {
            Caption = 'Voucher Number';
        }
        field(22; "Branch Code"; Code[20])
        {
            Caption = 'Branch Code';
            DataClassification = ToBeClassified;
            InitValue = 'GD_UAE';
        }
        field(23; "Department Code"; Code[20])
        {
            Caption = 'Department Code';
            DataClassification = ToBeClassified;
        }
        field(24; "Media Code"; Code[20])
        {
            Caption = 'Media Code';
            DataClassification = ToBeClassified;
        }
        field(25; "User Defined 1_SL"; Text[50])
        {
            Caption = 'User Defined 1_SL';
            DataClassification = ToBeClassified;
        }
        field(26; "User Defined 2_SL"; Text[50])
        {
            Caption = 'User Defined 2_SL';
            DataClassification = ToBeClassified;
        }
        field(27; "User Defined 3_SL"; Text[50])
        {
            Caption = 'User Defined 3_SL';
            DataClassification = ToBeClassified;
        }
        field(28; "User Defined 4_SL"; Text[50])
        {
            Caption = 'User Defined 4_SL';
            DataClassification = ToBeClassified;
        }
        field(29; CANCELLED_TRX_NUMBER_SL; Code[20])
        {
            Caption = 'CANCELLED_TRX_NUMBER_SL';
            DataClassification = ToBeClassified;
        }
        field(30; CANCELLED_TRX_DATE_SL; Date)
        {
            Caption = 'CANCELLED_TRX_DATE_SL';
            DataClassification = ToBeClassified;
        }
        field(31; ORIGINAL_TRX_MODIFIED_SL; Code[20])
        {
            Caption = 'ORIGINAL_TRX_MODIFIED_SL';
            DataClassification = ToBeClassified;
        }
        field(32; ORIGINAL_TRX_NUMBER_SL; Code[20])
        {
            Caption = 'ORIGINAL_TRX_NUMBER_SL';
            DataClassification = ToBeClassified;
        }
        field(33; SUPCOD; Code[20])
        {
            Caption = 'SUPCOD';
            DataClassification = ToBeClassified;
        }
        field(34; PONO; Code[20])
        {
            Caption = 'PONO';
            DataClassification = ToBeClassified;
        }
        field(35; PAXNAM; Text[100])
        {
            Caption = 'PAXNAM';
            DataClassification = ToBeClassified;
        }
        field(36; CURCOD_PH; Code[20])
        {
            Caption = 'CURCOD_PH';
            DataClassification = ToBeClassified;
        }
        field(37; CONVERSION_RATE_PH; Code[20])
        {
            Caption = 'CONVERSION_RATE_PH';
            DataClassification = ToBeClassified;
        }
        field(38; NO_OF_ADULT; Integer)
        {
            Caption = 'NO_OF_ADULT';
            DataClassification = ToBeClassified;
        }
        field(39; NO_OF_CHILD; Integer)
        {
            Caption = 'NO_OF_CHILD';
            DataClassification = ToBeClassified;
        }
        field(40; NO_OF_INFANT; Integer)
        {
            Caption = 'NO_OF_INFANT';
            DataClassification = ToBeClassified;
        }
        field(41; NO_OF_ROOMS; Integer)
        {
            Caption = 'NO_OF_ROOMS';
            DataClassification = ToBeClassified;
        }
        field(42; NO_OF_NIGHTS; Integer)
        {
            Caption = 'NO_OF_NIGHTS';
            DataClassification = ToBeClassified;
        }
        field(43; "User Defined 1_for Purchases"; Text[30])
        {
            Caption = 'User Defined 1_for Purchases';
            DataClassification = ToBeClassified;
        }
        field(44; "User Defined 2_for Purchases"; Text[30])
        {
            Caption = 'User Defined 2_for Purchases';
            DataClassification = ToBeClassified;
        }
        field(45; "User Defined 3_for Purchases"; Text[30])
        {
            Caption = 'User Defined 3_for Purchases';
            DataClassification = ToBeClassified;
        }
        field(46; "User Defined 4_for Purchases"; Text[10])
        {
            Caption = 'User Defined 4_for Purchases';
            DataClassification = ToBeClassified;
        }
        field(47; CANCELLED_TRX_NUMBER_PL; Code[20])
        {
            Caption = 'CANCELLED_TRX_NUMBER_PL';
            DataClassification = ToBeClassified;
        }
        field(48; CANCELLED_TRX_DATE_PL; Date)
        {
            Caption = 'CANCELLED_TRX_DATE_PL';
            DataClassification = ToBeClassified;
        }
        field(49; ORIGINAL_TRX_MODIFIED_PL; Code[20])
        {
            Caption = 'ORIGINAL_TRX_MODIFIED_PL';
            DataClassification = ToBeClassified;
        }
        field(50; ORIGINAL_TRX_NUMBER_PL; Code[50])
        {
            Caption = 'ORIGINAL_TRX_NUMBER_PL';
            DataClassification = ToBeClassified;
        }
        field(51; Sucess; Boolean)
        {
            Caption = 'Sucess';
            DataClassification = ToBeClassified;
        }
        field(52; ErrorDesc; Text[250])
        {
            Caption = 'ErrorDesc';
            DataClassification = ToBeClassified;
        }
        field(53; INTERFACE_LINE_CONTEXT; Text[30])
        {
            Caption = 'INTERFACE_LINE_CONTEXT';
            Description = 'CodeGen';
            DataClassification = ToBeClassified;
        }
        field(54; INTERFACE_LINE_ATTRIBUTE_1; Text[30])
        {
            Caption = 'INTERFACE_LINE_ATTRIBUTE_1';
            DataClassification = ToBeClassified;
        }
        field(55; INTERFACE_LINE_ATTRIBUTE_2; Text[30])
        {
            Caption = 'INTERFACE_LINE_ATTRIBUTE_2';
            DataClassification = ToBeClassified;
        }
        field(56; INTERFACE_LINE_ATTRIBUTE_3; Text[30])
        {
            Caption = 'INTERFACE_LINE_ATTRIBUTE_3';
            DataClassification = ToBeClassified;
        }
        field(57; BATCH_SOURCE_NAME; Text[50])
        {
            Caption = 'BATCH_SOURCE_NAME';
            DataClassification = ToBeClassified;
        }
        field(58; DESCRIPTION; Text[200])
        {
            Caption = 'DESCRIPTION';
            DataClassification = ToBeClassified;
        }
        field(59; FUNCTIONAL_CURR_AMOUNT; Decimal)
        {
            Caption = 'FUNCTIONAL_CURR_AMOUNT';
            DataClassification = ToBeClassified;
        }
        field(60; CUST_TRX_TYPE_NAME; Text[20])
        {
            Caption = 'CUST_TRX_TYPE_NAME';
            DataClassification = ToBeClassified;
        }
        field(61; ORIG_SYSTEM_BATCH_NAME; Text[40])
        {
            Caption = 'ORIG_SYSTEM_BATCH_NAME';
            DataClassification = ToBeClassified;
        }
        field(62; CONVERSION_TYPE; Text[30])
        {
            Caption = 'CONVERSION_TYPE';
            DataClassification = ToBeClassified;
        }
        field(63; CONVERSION_DATE; Date)
        {
            Caption = 'CONVERSION_DATE';
            DataClassification = ToBeClassified;
        }
        field(64; PURCHASE_ORDER; Text[50])
        {
            Caption = 'PURCHASE_ORDER';
            DataClassification = ToBeClassified;
        }
        field(65; ATTRIBUTE1; Text[100])
        {
            Caption = 'ATTRIBUTE1';
            DataClassification = ToBeClassified;
        }
        field(66; Selected; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(67; ACCOUNT_CLASS; Text[20])
        {
            Caption = 'ACCOUNT_CLASS';
            DataClassification = ToBeClassified;
        }
        field(68; SEGMENT1; Text[25])
        {
            Caption = 'SEGMENT1';
            DataClassification = ToBeClassified;
        }
        field(69; SEGMENT2; Text[25])
        {
            Caption = 'SEGMENT2';
            DataClassification = ToBeClassified;
        }
        field(70; SEGMENT3; Text[25])
        {
            Caption = 'SEGMENT3';
            DataClassification = ToBeClassified;
        }
        field(71; SEGMENT4; Text[25])
        {
            Caption = 'SEGMENT4';
            DataClassification = ToBeClassified;
        }
        field(72; SEGMENT5; Text[25])
        {
            Caption = 'SEGMENT5';
            DataClassification = ToBeClassified;
        }
        field(73; DR_AMOUNT; Decimal)
        {
            Caption = 'DR_AMOUNT';
            DataClassification = ToBeClassified;
        }
        field(74; CR_AMOUNT; Decimal)
        {
            Caption = 'CR_AMOUNT';
            DataClassification = ToBeClassified;
        }
        field(75; SRVDRN; Integer)
        {
            Caption = 'SRVDRN';
            DataClassification = ToBeClassified;
        }
        field(76; SRVDTTO; Date)
        {
            Caption = 'SRVDTTO';
            DataClassification = ToBeClassified;
        }
        field(77; SRVDSTCIT; Text[12])
        {
            Caption = 'CITY';
            DataClassification = ToBeClassified;
        }
        field(78; SRVDSTCTY; Text[12])
        {
            Caption = 'SRVDSTCTY';
            DataClassification = ToBeClassified;
        }
        field(79; POTYPCODDSC; Text[150])
        {
            Caption = 'POTYPCODDSC';
            DataClassification = ToBeClassified;
        }
        field(80; SRVTYPCODDSC; Text[150])
        {
            Caption = 'SRVTYPCODDSC';
            DataClassification = ToBeClassified;
        }
        field(81; SRVCODDSC; Text[150])
        {
            Caption = 'PROJECT NAME';
            DataClassification = ToBeClassified;
        }
        field(82; HSHTOT; Decimal)
        {
            Caption = 'HSHTOT';
            DataClassification = ToBeClassified;
        }
        field(83; TAX_AMOUNT; Decimal)
        {
            Caption = 'TAX_AMOUNT';
            DataClassification = ToBeClassified;
        }
        field(84; INFFDRLIAHDRSEQID; Integer)
        {
            Caption = 'INFFDRLIAHDRSEQID';
            DataClassification = ToBeClassified;
        }
        field(85; INFLIAHDRSEQID; Integer)
        {
            Caption = 'INFLIAHDRSEQID';
            DataClassification = ToBeClassified;
        }
        field(86; FDRCOD; Text[13])
        {
            Caption = 'FDRCOD';
            DataClassification = ToBeClassified;
        }
        field(87; DTOFDWNLD; Date)
        {
            Caption = 'DTOFDWNLD';
            DataClassification = ToBeClassified;
        }
        field(88; PAXCNT; Integer)
        {
            Caption = 'PAXCNT';
            DataClassification = ToBeClassified;
        }
        field(89; CRBY; Text[12])
        {
            Caption = 'CRBY';
            DataClassification = ToBeClassified;
        }
        field(90; UPDDT; Date)
        {
            Caption = 'CHECK-IN';
            DataClassification = ToBeClassified;
        }
        field(91; UPDBY; Text[12])
        {
            Caption = 'UPDBY';
            DataClassification = ToBeClassified;
        }
        field(92; VERNO; Integer)
        {
            Caption = 'VERNO';
            DataClassification = ToBeClassified;
        }
        field(93; UPLID; Integer)
        {
            Caption = 'UPLID';
            DataClassification = ToBeClassified;
        }
        field(94; PSTIMP; Text[30])
        {
            Caption = 'PSTIMP';
            DataClassification = ToBeClassified;
        }
        field(95; PSTDT; Date)
        {
            Caption = 'CHECK-OUT';
            DataClassification = ToBeClassified;
        }
        field(96; SRVCODREMDSC; Text[250])
        {
            Caption = 'SRVCODREMDSC';
            DataClassification = ToBeClassified;
        }
        field(97; SRVQTY; Integer)
        {
            Caption = 'SRVQTY';
            DataClassification = ToBeClassified;
        }
        field(98; SRVAMT; Decimal)
        {
            Caption = 'SRVAMT';
            DataClassification = ToBeClassified;
        }
        field(99; AMDDT; Date)
        {
            Caption = 'AMDDT';
            DataClassification = ToBeClassified;
        }
        field(100; SOBCOD; Code[12])
        {
            Caption = 'SOBCOD';
            DataClassification = ToBeClassified;
        }
        field(101; CSTCNTCOD; Code[12])
        {
            Caption = 'CSTCNTCOD';
            DataClassification = ToBeClassified;
        }
        field(102; NMLCOD; Code[12])
        {
            Caption = 'NMLCOD';
            DataClassification = ToBeClassified;
        }
        field(103; SUBNMLCOD; Code[12])
        {
            Caption = 'SUBNMLCOD';
            DataClassification = ToBeClassified;
        }
        field(104; RECOCOD; Code[15])
        {
            Caption = 'RECOCOD';
            DataClassification = ToBeClassified;
        }
        field(105; ANLCOD1; Code[12])
        {
            Caption = 'ANLCOD1';
            DataClassification = ToBeClassified;
        }
        field(108; VATCOD; Code[20])
        {
            Caption = 'VATCOD';
            DataClassification = ToBeClassified;
        }
        field(109; VATPER; Decimal)
        {
            Caption = 'VATPER';
            DataClassification = ToBeClassified;
        }
        field(110; VATAMT; Decimal)
        {
            Caption = 'VATAMT';
            DataClassification = ToBeClassified;
        }
        field(111; SRVCLASS; Integer)
        {
            Caption = 'SRVCLASS';
            DataClassification = ToBeClassified;
        }
        field(112; USER_JE_CATEGORY_NAME; Text[30])
        {
            Caption = 'USER_JE_CATEGORY_NAME';
            DataClassification = ToBeClassified;
        }
        field(113; USER_JE_SOURCE_NAME; Text[30])
        {
            Caption = 'USER_JE_SOURCE_NAME';
            DataClassification = ToBeClassified;
        }
        field(114; ENTERED_DR; Decimal)
        {
            Caption = 'ENTERED_DR';
            DataClassification = ToBeClassified;
        }
        field(115; ENTERED_CR; Decimal)
        {
            Caption = 'ENTERED_CR';
            DataClassification = ToBeClassified;
        }
        field(116; ACCOUNTED_DR; Decimal)
        {
            Caption = 'ACCOUNTED_DR';
            DataClassification = ToBeClassified;
        }
        field(117; ACCOUNTED_CR; Decimal)
        {
            Caption = 'ACCOUNTED_CR';
            DataClassification = ToBeClassified;
        }
        field(118; REFERENCE1; Text[147])
        {
            Caption = 'REFERENCE1';
            DataClassification = ToBeClassified;
        }
        field(119; REFERENCE2; Text[50])
        {
            Caption = 'REFERENCE2';
            DataClassification = ToBeClassified;
        }
        field(120; REFERENCE3; Text[50])
        {
            Caption = 'REFERENCE3';
            DataClassification = ToBeClassified;
        }
        field(121; REFERENCE4; Text[50])
        {
            Caption = 'REFERENCE4';
            DataClassification = ToBeClassified;
        }
        field(122; REFERENCE5; Text[50])
        {
            Caption = 'REFERENCE5';
            DataClassification = ToBeClassified;
        }
        field(123; REFERENCE6; Text[50])
        {
            Caption = 'REFERENCE6';
            DataClassification = ToBeClassified;
        }
        field(124; CURRENCY_CONV_DATE; Date)
        {
            Caption = 'CURRENCY_CONV_DATE';
            DataClassification = ToBeClassified;
        }
        field(125; USER_CURRENCY_CONV_TYPE; Text[30])
        {
            Caption = 'USER_CURRENCY_CONV_TYPE';
            DataClassification = ToBeClassified;
        }
        field(126; JE_LINE_NUM; Integer)
        {
            Caption = 'JE_LINE_NUM';
            DataClassification = ToBeClassified;
        }
        field(127; GL_POSTED_DATE; Date)
        {
            Caption = 'GL_POSTED_DATE';
            DataClassification = ToBeClassified;
        }
        field(128; UAE_TAX_CODE; Text[50])
        {
            Caption = 'UAE_TAX_CODE';
            DataClassification = ToBeClassified;
        }
        field(129; UAE_TAX_COD; Text[30])
        {
            Caption = 'UAE_TAX_COD';
            DataClassification = ToBeClassified;
        }
        field(130; ACCOUNTING_DATE; Date)
        {
            Caption = 'ACCOUNTING_DATE';
            DataClassification = ToBeClassified;
        }
        field(131; AMOUNT; Decimal)
        {
            Caption = 'AMOUNT';
            DataClassification = ToBeClassified;
        }
        field(132; ATTRIBUTE2; Text[50])
        {
            Caption = 'ATTRIBUTE2';
            DataClassification = ToBeClassified;
        }
        field(133; ATTRIBUTE3; Text[50])
        {
            Caption = 'ATTRIBUTE3';
            DataClassification = ToBeClassified;
        }
        field(134; CONVERSION_RATE; Decimal)
        {
            Caption = 'CONVERSION_RATE';
            DataClassification = ToBeClassified;
        }
        field(135; ORIG_SYSTEM_BILL_CUSTOMER_REF; Text[30])
        {
            Caption = 'ORIG_SYSTEM_BILL_CUSTOMER_REF';
            DataClassification = ToBeClassified;
        }
        field(136; ORIG_SYSTEM_REF_LINE_ID; Integer)
        {
            Caption = 'ORIG_SYSTEM_REF_LINE_ID';
            DataClassification = ToBeClassified;
        }
        field(137; POCRDT; Date)
        {
            Caption = 'POCRDT';
            DataClassification = ToBeClassified;
        }
        field(138; POTYPCOD; Code[20])
        {
            Caption = 'POTYPCOD';
            DataClassification = ToBeClassified;
        }
        field(139; REFERENCE10; Text[50])
        {
            Caption = 'REFERENCE10';
            DataClassification = ToBeClassified;
        }
        field(140; SRVRAT; Decimal)
        {
            Caption = 'SRVRAT';
            DataClassification = ToBeClassified;
        }
        field(141; CRDT; Date)
        {
            Caption = 'CRDT';
            DataClassification = ToBeClassified;
        }
        field(142; "Entry Type"; Text[10])
        {
            Caption = 'Entry Type';
            DataClassification = ToBeClassified;
        }
        field(143; "Posted Document No."; Code[50])
        {
            Description = 'DAT001';
            Caption = 'Posted Document No.';
            DataClassification = ToBeClassified;
        }
        field(144; Blocked; Boolean)
        {
            Caption = 'Blocked';
            DataClassification = ToBeClassified;
        }
        field(145; "Booked Under Company"; Text[30])
        {
            Caption = 'Booked Under Company';
            TableRelation = Company;
            DataClassification = ToBeClassified;
        }
        //Added BY VG 25/09/2026
        field(148; "No Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
            Editable = false;
            DataClassification = ToBeClassified;
        }
        //Added BY VG 25/09/2026
    }

    keys
    {
        key(PK; ENTRY_ID, "Business Entity", "LINE_NO.")
        {
            Clustered = true;
        }

    }

    ///Added BY VG 25/09/2026
    trigger OnInsert()
    begin
        InitNo();
        SetDefaultValues();
    end;

    local procedure InitNo()
    begin
        if ENTRY_ID <> 0 then
            exit;
        PurchaseSetup.Get();
        PurchaseSetup.TestField("Purchase Import Staging");
        "No Series" := PurchaseSetup."Purchase Import Staging";
        if NoSeries.AreRelated(PurchaseSetup."Purchase Import Staging", xRec."No Series") then
            "No Series" := xRec."No Series";
        Evaluate(ENTRY_ID, NoSeries.GetNextNo("No Series"));
    end;

    local procedure SetDefaultValues()
    begin
        // Business Entity / Booked Under Company = Company."Name" (table 2000000006, page 357)
        if "Business Entity" = '' then
            "Business Entity" := CopyStr(CompanyName(), 1, MaxStrLen("Business Entity"));
        if "Booked Under Company" = '' then
            "Booked Under Company" := CopyStr(CompanyName(), 1, MaxStrLen("Booked Under Company"));
        if DUE_DATE = 0D then
            DUE_DATE := TRX_DATE;
        if Quantity = 0 then
            Quantity := 1;
        if "Branch Code" = '' then
            "Branch Code" := BranchCodeTxt;
        if ORIG_SYSTEM_REF_LINE_ID = 0 then
            ORIG_SYSTEM_REF_LINE_ID := "LINE_NO.";
    end;

    procedure AssistEdit(OldPurchaseImportStaging: Record "Purchase Import Staging"): Boolean
    var
        PurchaseImportStaging: Record "Purchase Import Staging";
    begin
        PurchaseImportStaging := Rec;
        PurchaseSetup.Get();
        PurchaseSetup.TestField("Purchase Import Staging");
        if NoSeries.LookupRelatedNoSeries(PurchaseSetup."Purchase Import Staging", OldPurchaseImportStaging."No Series", PurchaseImportStaging."No Series") then begin
            Evaluate(PurchaseImportStaging.ENTRY_ID, NoSeries.GetNextNo(PurchaseImportStaging."No Series"));
            Rec := PurchaseImportStaging;
            exit(true);
        end;
    end;

    var
        PurchaseSetup: Record "Purchases & Payables Setup";
        NoSeries: Codeunit "No. Series";
        BranchCodeTxt: Label 'GD_UAE', Locked = true;
    ///Added BY VG 25/09/2026
}
