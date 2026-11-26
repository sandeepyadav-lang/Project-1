table 50200 "Payment Allocation Header"
{
    fields
    {
        field(1; "No."; Code[30])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    PurchasesPayablesSetup.Get();
                    NoSeries.TestManual(PurchasesPayablesSetup."Payment Allocation No. Series");
                    "No." := NoSeries.GetNextNo(PurchasesPayablesSetup."Payment Allocation No. Series");
                end;
            end;
        }
        field(2; "Allocation Type"; Enum "Payment Allocation Type")
        {
            Caption = 'Allocation Type';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                CheckLinesExits();
            end;
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor Code"; Code[30])
        {
            Caption = 'Vendor Code';
            TableRelation = Vendor;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                clear(Vendor);
                if Vendor.Get("Vendor Code") then
                    "Vendor Name" := Vendor.Name
                else
                    "Vendor Name" := '';

                CheckLinesExits();
                if "Vendor Code" <> '' then
                    if "Allocation Type" = "Allocation Type"::"Apply Unallocated" then
                        "Unallocation Generated" := false;
            end;
        }
        field(5; "Vendor Name"; Text[100])
        {
            Caption = 'Vendor Name';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(6; "External Doc. No."; Code[30])
        {
            Caption = 'External Doc. No.';
            DataClassification = ToBeClassified;
        }
        field(7; Comment; Text[50])
        {
            Caption = 'Comment';
            DataClassification = ToBeClassified;
        }
        field(8; "Bal. A/C Type"; Enum "Payment Bal. A/C Type")
        {
            Caption = 'Bal. A/C Type';
            DataClassification = ToBeClassified;
        }
        field(9; "Bal. A/C No."; Code[30])
        {
            Caption = 'Bal. A/C No.';
            TableRelation = "Bank Account";
            DataClassification = ToBeClassified;
        }
        field(10; "Cheque No."; Code[20])
        {
            Caption = 'Cheque No.';
            DataClassification = ToBeClassified;
        }
        field(11; "Cheque Date"; Date)
        {
            Caption = 'Cheque Date';
            DataClassification = ToBeClassified;
        }
        field(12; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                CurrencyExchangeRate: Record "Currency Exchange Rate";
            begin
                if "Currency Code" <> '' then
                    "Amount (LCY)" := CurrencyExchangeRate.ExchangeAmtFCYToLCY("Posting Date", "Currency Code", Amount, "Currency Factor")
                else
                    "Amount (LCY)" := Amount;
            end;
        }
        field(13; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                CurrencyExchangeRate: Record "Currency Exchange Rate";
            begin
                if "Currency Code" <> '' then
                    "Currency Factor" := CurrencyExchangeRate.ExchangeRate("Posting Date", "Currency Code")
                else
                    "Currency Factor" := 0;
                Validate(Amount);
            end;
        }
        field(14; "Amount (LCY)"; Decimal)
        {
            Caption = 'Amount (LCY)';
            DataClassification = ToBeClassified;
        }
        field(15; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DataClassification = ToBeClassified;
        }
        field(16; Posted; Boolean)
        {
            Caption = 'Posted';
            DataClassification = ToBeClassified;
        }
        field(17; "Unallocation Generated"; Boolean)
        {
            Caption = 'Unallocation Generated';
            DataClassification = ToBeClassified;
        }
        field(18; "Apply To Amt. - Unallocation"; Decimal)
        {
            Caption = 'Apply To Amt. - Unallocation';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Payment Allocation Lines"."Apply to Amount (LCY)" where("Header No." = field("No."),
                                                                                        "Allocation Type" = field("Allocation Type"),
                                                                                        "Document Type" = const(Payment)));
        }
        field(19; "Apply To Amt. - Application"; Decimal)
        {
            Caption = 'Apply To Amt. - Application';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Payment Allocation Lines"."Apply to Amount (LCY)" where("Header No." = field("No."),
                                                                                        "Allocation Type" = field("Allocation Type"),
                                                                                        "Document Type" = const(Invoice)));
        }
    }

    keys
    {
        key(Key1; "No.", "Allocation Type")
        {
            Clustered = true;
        }
    }
    trigger OnDelete()
    var
        PaymentAllocationLines: Record "Payment Allocation Lines";
    begin
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SetRange("Header No.", "No.");
        PaymentAllocationLines.DeleteAll(true);
    end;

    trigger OnInsert()
    var
    begin
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.TestField("Payment Allocation No. Series");
        "No." := NoSeries.GetNextNo(PurchasesPayablesSetup."Payment Allocation No. Series");
    end;

    procedure AssistEdit(OldPaymentAllocationHeader: Record "Payment Allocation Header"): Boolean
    var
        PaymentAllocationHeader: Record "Payment Allocation Header";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        OldPaymentAllocationHeader := Rec;
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.TestField("Payment Allocation No. Series");
        if NoSeriesMgt.LookupRelatedNoSeries(PurchasesPayablesSetup."Payment Allocation No. Series", Copystr(OldPaymentAllocationHeader."No.", 1, 20), PaymentAllocationHeader."No.") then begin
            PaymentAllocationHeader."No." := NoSeriesMgt.GetNextNo(format(CopyStr(PaymentAllocationHeader."No.", 1, 30)));
            Rec := OldPaymentAllocationHeader;
            exit(true);
        end;
    end;

    local procedure CheckLinesExits()
    var
        LRecPaymentAllocationLines: Record "Payment Allocation Lines";
    begin
        LRecPaymentAllocationLines.Reset();
        LRecPaymentAllocationLines.SetRange("Header No.", "No.");
        if not LRecPaymentAllocationLines.IsEmpty() then
            Error('Payment Lines already exists. You can not change');
    end;

    procedure ImportAllocationPayments()
    var
        ImportAllocationPayments1: Report "Import Allocation Payments";
    begin
        TestField("No.");
        TestField("Allocation Type");
        TestField("Vendor Code");
        TestField("Posting Date");
        if "Allocation Type" = "Allocation Type"::"Allocation Payment" then begin
            TestField("Bal. A/C No.");
            TestField(Amount);
            TestField("Amount (LCY)");
        end;
        if "Allocation Type" = "Allocation Type"::"Apply Unallocated" then
            TestField("Unallocation Generated");


        Clear(ImportAllocationPayments1);
        ImportAllocationPayments1.UseRequestPage(true);
        ImportAllocationPayments1.SetPaymentDoc("No.", "Allocation Type");
        ImportAllocationPayments1.Run();
    end;

    procedure GenerateUnallocationPayments()
    var
        VendorLedgerEntry: Record "Vendor Ledger Entry";
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        PaymentAllocationLines: Record "Payment Allocation Lines";
        LineNo: Integer;
    begin
        TestField("No.");
        TestField("Allocation Type", "Allocation Type"::"Apply Unallocated");
        TestField("Vendor Code");
        TestField("Posting Date");
        CheckLinesExits();
        "Unallocation Generated" := false;
        if "Unallocation Generated" then
            Error('Unallocation Payments already generated');
        LineNo := 0;
        PurchasesPayablesSetup.Get();
        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetRange("Vendor No.", "Vendor Code");
        VendorLedgerEntry.SetRange("Vendor Posting Group", PurchasesPayablesSetup."Default Unallocation Group");
        VendorLedgerEntry.SetRange(Open, true);
        if VendorLedgerEntry.FindFirst() then
            repeat
                VendorLedgerEntry.CalcFields("Remaining Amt. (LCY)");
                LineNo += 10000;
                PaymentAllocationLines.Init();
                PaymentAllocationLines.Validate("Header No.", "No.");
                PaymentAllocationLines.Validate("Allocation Type", Rec."Allocation Type");
                PaymentAllocationLines.Validate("Line No.", LineNo);
                PaymentAllocationLines.Validate(Selected, false);
                PaymentAllocationLines.Validate("Vendor No.", VendorLedgerEntry."Vendor No.");
                PaymentAllocationLines.Validate("Document No.", VendorLedgerEntry."Document No.");
                PaymentAllocationLines.Validate("Posting Date", VendorLedgerEntry."Posting Date");
                PaymentAllocationLines.Validate("Due Date", VendorLedgerEntry."Due Date");
                PaymentAllocationLines.Validate("Remaning Amount (LCY)", (VendorLedgerEntry."Remaining Amt. (LCY)"));
                PaymentAllocationLines.Validate("Apply to Amount (LCY)", (PaymentAllocationLines."Remaning Amount (LCY)"));
                PaymentAllocationLines.Validate("Vendor Posting Group", VendorLedgerEntry."Vendor Posting Group");
                PaymentAllocationLines.Validate("External Doc. No.", VendorLedgerEntry."External Document No.");
                PaymentAllocationLines.Validate("Document Type", PaymentAllocationLines."Document Type"::Payment);
                PaymentAllocationLines.Insert(true);
            until VendorLedgerEntry.Next() = 0;
        "Unallocation Generated" := true;
        Modify();
    end;

    procedure ImportUnallocationPayments()
    var
        PaymentAllocationLines: Record "Payment Allocation Lines";
        TotalPaymentLineAmt: Decimal;
        TotalInvoiceLineAmt: Decimal;
    begin
        PaymentAllocationLines.Reset();
    end;

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Posting Date", CopyStr("No.", 1, 20));
        NavigateForm.Run();
    end;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoSeries: Codeunit "No. Series";
}