tableextension 50101 CustLedgerEntryExt_DAT extends "Cust. Ledger Entry"
{
    fields
    {
        field(50001; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50002; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50003; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50004; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50005; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50006; "Currency"; Code[10])
        {
            Caption = 'Currency';
            DataClassification = ToBeClassified;
        }
        // field(50009; "Customer Name"; Text[50])
        // {
        //     Caption = 'Customer Name';
        //     FieldClass = FlowField;
        //     CalcFormula = Lookup(Customer.Name WHERE("No." = FIELD("Customer No.")));
        //     Description = 'Pradeep@BEG/13.12.2020';
        //     Editable = false;
        // }
        field(50100; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            Description = 'Pradeep@BEG/13.12.2020 ';
            DataClassification = ToBeClassified;
        }
        field(50101; "User Created Date"; DateTime)
        {
            Caption = 'User Created Date';
            Description = 'Pradeep@BEG/13.12.2020 ';
            DataClassification = ToBeClassified;
        }
        field(50102; "From Template"; Boolean)
        {
            Caption = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
    }
}