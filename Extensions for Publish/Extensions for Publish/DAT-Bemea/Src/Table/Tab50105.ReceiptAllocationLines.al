table 50105 "Receipt Allocation Lines"
{
    fields
    {
        field(1; "Header No."; Code[30])
        {
            Caption = 'Header No.';
            DataClassification = ToBeClassified;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(3; "Allocation Type"; Enum "Allocation Type")
        {
            Caption = 'Allocation Type';
            DataClassification = ToBeClassified;
        }
        field(4; Selected; Boolean)
        {
            Caption = 'Selected';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if Selected = false then
                    "Apply to Amount (LCY)" := 0;
            end;
        }
        field(5; "Customer No."; Code[10])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                Clear(Customer);
                if "Customer Posting Group" = '' then begin
                    Customer.Get("Customer No.");
                    "Customer Posting Group" := Customer."Customer Posting Group";
                end;
                "Document Type" := "Document Type"::Invoice;
            end;
        }
        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }
        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }
        field(8; "Due Date"; Date)
        {
            Caption = 'Due Date';
            DataClassification = ToBeClassified;
        }
        field(9; "Remaning Amount (LCY)"; Decimal)
        {
            Caption = 'Remaning Amount (LCY)';
            DataClassification = ToBeClassified;
        }
        field(10; "Apply to Amount (LCY)"; Decimal)
        {
            Caption = 'Apply to Amount (LCY)';
            DataClassification = ToBeClassified;
        }
        field(11; "Customer Posting Group"; Code[20])
        {
            Caption = 'Customer Posting Group';
            DataClassification = ToBeClassified;
        }
        field(12; "External Doc. No."; Code[30])
        {
            Caption = 'External Doc. No.';
            DataClassification = ToBeClassified;
        }
        field(13; "Document Type"; Enum "Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Header No.", "Allocation Type", "Line No.", "Document Type")
        {
            Clustered = true;
        }
    }
}