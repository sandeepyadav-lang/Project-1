tableextension 50122 "PurchInvLineExt_DAT" extends "Purch. Inv. Line"
{
    fields
    {
        field(50000; "Customised PO No."; Code[30])
        {
            Caption = 'Customised PO No.';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50001; "Customised PO Line No."; Integer)
        {
            Caption = 'Customised PO Line No.';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50002; "TRX_Date"; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50003; "SRVDTFRM"; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50004; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50005; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50006; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50007; "Check-In Date"; Date)
        {
            Caption = 'Check-In Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50008; "Check-Out Date"; Date)
        {
            Caption = 'Check-Out Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50099; "User Id"; Code[50])
        {
            Caption = 'User Id';
            FieldClass = FlowField;
            CalcFormula = Lookup("Vendor Ledger Entry"."User ID" WHERE("Document No." = FIELD("Document No.")));
        }
        field(50100; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50101; "User Created Date"; DateTime)
        {
            Caption = 'User Created Date';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50103; "From Template"; Boolean)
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
    }
}