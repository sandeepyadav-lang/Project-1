table 50107 "Tour window Transaction"
{
    fields
    {
        field(1; "Document Type"; Enum "Tour window Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
        field(2; Agent; Code[30])
        {
            Caption = 'Agent';
            DataClassification = ToBeClassified;
        }
        field(3; Date; Date)
        {
            Caption = 'Date';
            DataClassification = ToBeClassified;
        }
        field(4; Reference; Code[30])
        {
            Caption = 'Reference';
            DataClassification = ToBeClassified;
        }
        field(5; Apply; Code[35])
        {
            Caption = 'Apply';
            DataClassification = ToBeClassified;
        }
        field(6; Tran_Type; Text[50])
        {
            Caption = 'Tran_Type';
            DataClassification = ToBeClassified;
        }
        field(7; Currency; Code[10])
        {
            Caption = 'Currency';
            DataClassification = ToBeClassified;
        }
        field(8; Trans_Amount; Decimal)
        {
            Caption = 'Trans_Amount';
            DataClassification = ToBeClassified;
        }
        field(9; Audit; Code[30])
        {
            Caption = 'Audit';
            DataClassification = ToBeClassified;
        }
        field(10; "Trans Amount Incl VAT"; Decimal)
        {
            Caption = 'Trans Amount Incl VAT';
            DataClassification = ToBeClassified;
        }
        field(11; "Total AR"; Decimal)
        {
            Caption = 'Total AR';
            DataClassification = ToBeClassified;
        }
        field(12; Supplier; Code[30])
        {
            Caption = 'Supplier';
            DataClassification = ToBeClassified;
        }
        field(13; Voucher; Code[30])
        {
            Caption = 'Voucher';
            DataClassification = ToBeClassified;
        }
        field(14; "Customize PO No."; Code[30])
        {
            Caption = 'Customize PO No.';
            DataClassification = ToBeClassified;
        }
        field(15; "Customize PO Line No."; Integer)
        {
            Caption = 'Customize PO Line No.';
            DataClassification = ToBeClassified;
        }
        field(16; "VAT Amount Linked"; Decimal)
        {
            Caption = 'VAT Amount Linked';
            DataClassification = ToBeClassified;
        }
        field(17; "Trans Amount Incl.VAT"; Decimal)
        {
            Caption = 'Trans Amount Incl.VAT';
            DataClassification = ToBeClassified;
        }
        field(18; "Voucher Status"; Boolean)
        {
            Caption = 'Voucher Status';
            DataClassification = ToBeClassified;
        }
        field(19; "Total AP"; Decimal)
        {
            Caption = 'Total AP';
            DataClassification = ToBeClassified;
        }
        field(20; Cost; Decimal)
        {
            Caption = 'Cost';
            DataClassification = ToBeClassified;
        }
        field(21; Outstanding; Decimal)
        {
            Caption = 'Outstanding';
            DataClassification = ToBeClassified;
        }
        field(22; Vouchered; Decimal)
        {
            Caption = 'Vouchered';
            DataClassification = ToBeClassified;
        }
        field(23; "Under/Over"; Decimal)
        {
            Caption = 'Under/Over';
            DataClassification = ToBeClassified;
        }
        field(24; Invoice; Decimal)
        {
            Caption = 'Invoice';
            DataClassification = ToBeClassified;
        }
        field(25; "VAT Amount"; Decimal)
        {
            Caption = 'VAT Amount';
            DataClassification = ToBeClassified;
        }
        field(26; "Cost Amoun Incl.VAT"; Decimal)
        {
            Caption = 'Cost Amoun Incl.VAT';
            DataClassification = ToBeClassified;
        }
        field(27; "Remaining Amount not Invoiced"; Decimal)
        {
            Caption = 'Remaining Amount not Invoiced';
            DataClassification = ToBeClassified;
        }
        field(28; "Total Voucher"; Decimal)
        {
            Caption = 'Total Voucher';
            DataClassification = ToBeClassified;
        }
        field(29; TransNo; Integer)
        {
            Caption = 'TransNo';
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(30; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(31; "Booking ID"; Code[30])
        {
            Caption = 'Booking ID';
            DataClassification = ToBeClassified;
        }
        field(32; DocType; Enum DocType)
        {
            Caption = 'DocType';
            DataClassification = ToBeClassified;
        }
        field(33; "User ID"; Code[30])
        {
            Caption = 'User ID';
            DataClassification = ToBeClassified;
        }
        field(34; "User Name"; Text[50])
        {
            Caption = 'User Name';
            DataClassification = ToBeClassified;
        }
        field(35; "Payment Method Code"; Code[20])
        {
            Caption = 'Payment Method Code';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; TransNo)
        {
            Clustered = true;
        }
    }
}