tableextension 50118 "SalesCrMemoLineExt_DAT" extends "Sales Cr.Memo Line"
{
    fields
    {
        field(50000; "Check In Date"; Date)
        {
            Caption = 'Check In Date';
            Description = '//PTA';
            DataClassification = ToBeClassified;
        }
        field(50001; "Check Out Date"; Date)
        {
            Caption = 'Check Out Date';
            Description = '//PTA';
            DataClassification = ToBeClassified;
        }
        field(50012; NO_OF_ADULT; Integer)
        {
            Caption = 'NO_OF_ADULT';
            DataClassification = ToBeClassified;
        }
        field(50013; "NO_OF_CHILD"; Integer)
        {
            Caption = 'NO_OF_CHILD';
            DataClassification = ToBeClassified;
        }
        field(50014; "NO_OF_INFANT"; Integer)
        {
            Caption = 'NO_OF_INFANT';
            DataClassification = ToBeClassified;
        }
        field(50015; "NO_OF_ROOMS"; Integer)
        {
            Caption = 'NO_OF_ROOMS';
            DataClassification = ToBeClassified;
        }
        field(50016; "NO_OF_NIGHTS"; Integer)
        {
            Caption = 'NO_OF_NIGHTS';
            DataClassification = ToBeClassified;
        }
        field(50017; "PAXCNT"; Integer)
        {
            Caption = 'PAXCNT';
            DataClassification = ToBeClassified;
        }
        field(50018; "Stag Entry_ID"; Integer)
        {
            Caption = 'Stag Entry_ID';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50019; "BookingRef_ID"; Code[20])
        {
            Caption = 'BookingRef_ID';
            DataClassification = ToBeClassified;
        }
        field(50020; "TRX_Date"; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50021; "SRVDTFRM"; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50022; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50023; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50024; "User Id"; Code[50])
        {
            Caption = 'User Id';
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
        //VG [Customer want same as chestertons]
        field(50103; "DAT Description"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
        field(50111; "VAT Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            DecimalPlaces = 2 :;
        }
        field(50112; Amount_Including_VAT; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(50113; VAT_Difference; Decimal)
        {
            DataClassification = CustomerContent;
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