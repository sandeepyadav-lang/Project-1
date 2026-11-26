tableextension 50108 InvoicePostingBufferExt_DAT extends "Invoice Posting Buffer"
{
    fields
    {
        field(50001; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50002; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50003; "User Id"; Code[50])
        {
            Caption = 'User Id';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50004; "User Created Name"; text[50])
        {
            Caption = 'User Created Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50005; "User Created Date"; Date)
        {
            Caption = 'User Created Date';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50006; "Org.System Line No."; Integer)
        {
            Caption = 'Org.System Line No.';
            DataClassification = ToBeClassified;
        }
        field(50007; "Item Type Code"; code[30])
        {
            Caption = 'Item Type Code';
            DataClassification = ToBeClassified;
        }
        // field(50008; "Customer/Supplier Name"; Text[50])
        field(50008; "Customer/Supplier Name"; Text[100])
        {
            Caption = 'Customer/Supplier Name';
            DataClassification = ToBeClassified;
        }
        field(50009; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            DataClassification = ToBeClassified;
        }
        field(50010; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            Description = 'Pradeep@BEG/09.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50011; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'Pradeep@BEG/09.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50012; "Deferred Document No."; Code[30])
        {
            Caption = 'Deferred Document No.';
            Description = 'Pradeep@BEG/09.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50013; "Deferred Doc. Line No."; Integer)
        {
            Caption = 'Deferred Doc. Line No.';
            Description = 'Pradeep@BEG/09.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50014; "Staging Line No."; Integer)
        {
            Caption = 'Staging Line No.';
            Description = 'Pradeep@BEG/09.12.2020';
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