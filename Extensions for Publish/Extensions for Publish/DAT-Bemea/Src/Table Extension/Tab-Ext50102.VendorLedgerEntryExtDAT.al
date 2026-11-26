tableextension 50102 VendorLedgerEntryExt_DAT extends "Vendor Ledger Entry"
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
        // field(50009; "Vendor Name"; Text[50])
        // {
        //     Caption = 'Vendor Name';
        //     Description = 'Pradeep@BEG/13.12.2020';
        //     Editable = False;
        //     FieldClass = FlowField;
        //     CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
        // }

        field(50100; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            Description = 'Pradeep@BEG/13.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50101; "User Created Date"; Datetime)
        {
            Caption = 'User Created Date';
            Description = 'Pradeep@BEG/13.12.2020';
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