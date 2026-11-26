table 50104 "Receipt Allocation Header"
{
    fields
    {
        field(1; "No."; Code[30])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;

            // trigger OnValidate()
            // var
            //     SalesReceivablesSetup: Record "Sales & Receivables Setup";
            //     NoSeriesMgt: Codeunit "No. Series";
            // begin
            //     if "No." <> xRec."No." then begin
            //         SalesReceivablesSetup.Get();
            //         NoSeriesMgt.TestManual(SalesReceivablesSetup."Receipt Allocation No. Series");
            //     end;
            // end;
            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    SalesSetup.Get();
                    NoSeries.TestManual(SalesSetup."Receipt Allocation No. Series");
                    "No." := NoSeries.GetNextNo(SalesSetup."Receipt Allocation No. Series");
                end;
            end;
        }
        field(2; "Allocation Type"; Enum "Allocation Type")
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
        field(4; "Customer Code"; Code[30])
        {
            Caption = 'Customer Code';
            TableRelation = Customer;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                clear(Customer);
                if Customer.Get("Customer Code") then
                    "Customer Name" := CopyStr(Customer.Name, 1, 50)
                else
                    "Customer Name" := '';

                CheckLinesExits();
                if "Customer Code" <> '' then
                    if "Allocation Type" = "Allocation Type"::"Apply Unallocated" then
                        "Unallocation Generated" := false;
            end;
        }
        field(5; "Customer Name"; Text[50])
        {
            Caption = 'Customer Name';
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
        field(8; "Bal. A/C Type"; Enum "Bal. A/C Type")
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
            CalcFormula = sum("Receipt Allocation Lines"."Apply to Amount (LCY)" where("Header No." = field("No."),
                                                                                        "Allocation Type" = field("Allocation Type"),
                                                                                        "Document Type" = const(Payment)));
        }
        field(19; "Apply To Amt. - Application"; Decimal)
        {
            Caption = 'Apply To Amt. - Application';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Sum("Receipt Allocation Lines"."Apply to Amount (LCY)" where("Header No." = field("No."),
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
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
    begin
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SetRange("Header No.", "No.");
        ReceiptAllocationLines.DeleteAll(true);
    end;

    // trigger OnInsert()
    // var
    //     SalesReceivablesSetup: Record "Sales & Receivables Setup";
    //     NoSeriesMgt: Codeunit "No. Series";
    // begin
    //     if "No." = '' then
    //         SalesReceivablesSetup.Get();
    //     SalesReceivablesSetup.TestField("Receipt Allocation No. Series");
    //     "No." := SalesReceivablesSetup."Receipt Allocation No. Series";
    //     NoSeriesMgt.AreRelated(SalesReceivablesSetup."Receipt Allocation No. Series", Copystr(xRec."No.", 1, 20));
    // end;
    trigger OnInsert()
    var
    begin
        SalesSetup.Get();
        SalesSetup.TestField("Receipt Allocation No. Series");
        "No." := NoSeries.GetNextNo(SalesSetup."Receipt Allocation No. Series");
    end;

    procedure AssistEdit(OldReceiptAllocationHeader: Record "Receipt Allocation Header"): Boolean
    var
        ReceiptAllocationHeader: Record "Receipt Allocation Header";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        NoSeriesMgt: Codeunit "No. Series";
    begin
        ReceiptAllocationHeader := Rec;
        SalesReceivablesSetup.Get();
        SalesReceivablesSetup.TestField("Receipt Allocation No. Series");
        if NoSeriesMgt.LookupRelatedNoSeries(SalesReceivablesSetup."Receipt Allocation No. Series", Copystr(OldReceiptAllocationHeader."No.", 1, 20), ReceiptAllocationHeader."No.") then begin
            ReceiptAllocationHeader."No." := NoSeriesMgt.GetNextNo(format(CopyStr(ReceiptAllocationHeader."No.", 1, 30)));
            Rec := ReceiptAllocationHeader;
            exit(true);
        end;
    end;

    local procedure CheckLinesExits()
    var
        LRecReceiptAllocationLines: Record "Receipt Allocation Lines";
    begin
        LRecReceiptAllocationLines.Reset();
        LRecReceiptAllocationLines.SetRange("Header No.", "No.");
        if not LRecReceiptAllocationLines.IsEmpty() then
            Error('Receipt Lines already exists. You can not change');
    end;

    procedure ImportAllocationReceipts()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        ImportAllocationReceipts1: Report "Import Allocation Receipts";
    begin
        TestField("No.");
        TestField("Allocation Type");
        TestField("Customer Code");
        TestField("Posting Date");
        if "Allocation Type" = "Allocation Type"::"Allocation Receipts" then begin
            TestField("Bal. A/C No.");
            TestField(Amount);
            TestField("Amount (LCY)");
        end;
        if "Allocation Type" = "Allocation Type"::"Apply Unallocated" then
            TestField("Unallocation Generated");


        Clear(ImportAllocationReceipts1);
        ImportAllocationReceipts1.UseRequestPage(true);
        ImportAllocationReceipts1.SetRecceiptDoc("No.", "Allocation Type");
        ImportAllocationReceipts1.Run();
    end;

    procedure GenerateUnallocationReceipts()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        LineNo: Integer;
    begin
        TestField("No.");
        TestField("Allocation Type", "Allocation Type"::"Apply Unallocated");
        TestField("Customer Code");
        TestField("Posting Date");
        CheckLinesExits();
        "Unallocation Generated" := false;
        if "Unallocation Generated" then
            Error('Unallocation receipts already generated');
        LineNo := 0;
        SalesReceivablesSetup.Get();
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Customer No.", "Customer Code");
        CustLedgerEntry.SetRange("Customer Posting Group", SalesReceivablesSetup."Default Unallocation Group");
        CustLedgerEntry.SetRange(Open, true);
        if CustLedgerEntry.FindFirst() then
            repeat
                CustLedgerEntry.CalcFields("Remaining Amt. (LCY)");
                LineNo += 10000;
                ReceiptAllocationLines.Init();
                ReceiptAllocationLines.Validate("Header No.", "No.");
                ReceiptAllocationLines.Validate("Allocation Type", Rec."Allocation Type");
                ReceiptAllocationLines.Validate("Line No.", LineNo);
                // VALIDATE(Selected,TRUE);
                ReceiptAllocationLines.Validate(Selected, false); //BEGSuba 08222019
                ReceiptAllocationLines.Validate("Customer No.", CustLedgerEntry."Customer No.");
                ReceiptAllocationLines.Validate("Document No.", CustLedgerEntry."Document No.");
                ReceiptAllocationLines.Validate("Posting Date", CustLedgerEntry."Posting Date");
                ReceiptAllocationLines.Validate("Due Date", CustLedgerEntry."Due Date");
                ReceiptAllocationLines.Validate("Remaning Amount (LCY)", (CustLedgerEntry."Remaining Amt. (LCY)"));
                ReceiptAllocationLines.Validate("Apply to Amount (LCY)", (ReceiptAllocationLines."Remaning Amount (LCY)"));
                ReceiptAllocationLines.Validate("Customer Posting Group", CustLedgerEntry."Customer Posting Group");
                ReceiptAllocationLines.Validate("External Doc. No.", CustLedgerEntry."External Document No.");
                ReceiptAllocationLines.Validate("Document Type", ReceiptAllocationLines."Document Type"::Payment);
                ReceiptAllocationLines.Insert(true);
            until CustLedgerEntry.Next() = 0;
        "Unallocation Generated" := true;
        Modify();
    end;

    procedure ImportUnallocationReceipts()
    var
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        TotalPaymentLineAmt: Decimal;
        TotalInvoiceLineAmt: Decimal;
    begin

        ReceiptAllocationLines.Reset();
        //ReceiptAllocationLines.SETRANGE(
    end;

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        NavigateForm.SetDoc("Posting Date", CopyStr("No.", 1, 20));
        NavigateForm.Run();
    end;

    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";
}