tableextension 50127 "SalesReceivablesSetupExt_DAT" extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "Booking Reference"; Code[20])
        {
            Caption = 'Booking Reference';
            Description = '//PTA';
            TableRelation = Dimension.Code;
            DataClassification = ToBeClassified;
        }
        field(50001; "Voucher No."; Code[20])
        {
            Caption = 'Voucher No.';
            Description = '//PTA';
            TableRelation = Dimension.Code;
            DataClassification = ToBeClassified;
        }
        field(50002; "Receipt Allocation No. Series"; Code[20])
        {
            Caption = 'Receipt Allocation No. Series';
            Description = 'DAT001';
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(50003; "Default Unallocation Group"; Code[20])
        {
            Caption = 'Default Unallocation Group';
            Description = 'DAT001';
            TableRelation = "Customer Posting Group";
            DataClassification = ToBeClassified;
        }
    }
}