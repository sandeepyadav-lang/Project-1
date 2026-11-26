tableextension 50121 "PurchInvHeaderExt_DAT" extends "Purch. Inv. Header"
{
    fields
    {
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
        field(50102; "Customized PO No."; Code[30])
        {
            Caption = 'Customized PO No.';
            FieldClass = FlowField;
            CalcFormula = Lookup("Purch. Inv. Line"."Customised PO No." WHERE("Document No." = FIELD("No.")));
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