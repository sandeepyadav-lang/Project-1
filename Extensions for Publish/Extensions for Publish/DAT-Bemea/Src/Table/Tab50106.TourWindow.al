table 50106 "Tour Window"
{
    fields
    {
        field(1; "Booking Ref. No."; Code[20])
        {
            Caption = 'Booking Ref. No.';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(2; "Voucher No."; Code[20])
        {
            Caption = 'Voucher No.';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(3; "Agent Code"; Code[20])
        {
            Caption = 'Agent Code';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(4; "Vendor Code"; Code[20])
        {
            Caption = 'Vendor Code';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(5; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(6; "Travel Date"; Date)
        {
            Caption = 'Travel Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(7; EntryNo; Integer)
        {
            Caption = 'EntryNo';
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Booking Ref. No.", EntryNo)
        {
            Clustered = true;
        }
    }
}