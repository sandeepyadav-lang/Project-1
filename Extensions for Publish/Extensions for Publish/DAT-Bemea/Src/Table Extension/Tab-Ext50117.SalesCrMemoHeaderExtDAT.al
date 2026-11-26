tableextension 50117 "SalesCrMemoHeaderExt_DAT" extends "Sales Cr.Memo Header"
{
    fields
    {
        field(50000; "Pax Name"; Text[50])
        {
            Caption = 'Pax Name';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50001; "TRX_Date"; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50002; "SRVDTFRM"; Date)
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
        field(50025; "User Created Date"; DateTime)
        {
            Caption = 'User Created Date';
            DataClassification = ToBeClassified;
        }
        field(50026; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            DataClassification = ToBeClassified;
        }
        field(50102; "From Template"; Boolean)
        {
            Caption = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
        // DD_24_07_2025
        field(50149; "Travel Box"; Boolean)
        {
            Caption = 'Travel Box';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50150; "Techno Heaven"; Boolean)
        {
            Caption = 'Techno Heaven';
            DataClassification = CustomerContent;
            Editable = false;
        }
        // DD_24_07_2025

        // DD- Discussed with Jawad - 10-11-2025 - START
        field(50103; "Manual - Credit Memo"; Boolean)
        {
            Caption = 'Stand. VAT Calculation';
            DataClassification = ToBeClassified;
        }

        // DD- Discussed with Jawad - 10-11-2025 - END
    }
}