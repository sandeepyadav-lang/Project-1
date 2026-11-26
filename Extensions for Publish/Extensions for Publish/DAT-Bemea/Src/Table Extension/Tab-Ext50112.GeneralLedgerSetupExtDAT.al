tableextension 50112 "GeneralLedgerSetupExt_DAT" extends "General Ledger Setup"
{
    fields
    {
        field(50000; "Salesperson Code"; code[20])
        {
            Caption = 'Salesperson Code';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50001; "Booking ID"; code[20])
        {
            Caption = 'Booking ID';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50002; "Voucher No"; code[20])
        {
            Caption = 'Voucher No';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50003; "Branch Code"; code[20])
        {
            Caption = 'Branch Code';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50004; "Department Code"; code[20])
        {
            Caption = 'Department Code';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50005; "Media Code"; code[20])
        {
            Caption = 'Media Code';
            Description = 'DAT001';
            TableRelation = Dimension;
            DataClassification = ToBeClassified;
        }
        field(50006; "Default Deferral Code"; code[10])
        {
            Caption = 'Default Deferral Code';
            Description = 'DAT001';
            TableRelation = "Deferral Template"."Deferral Code";
            DataClassification = ToBeClassified;
        }
        field(50007; "Currency Conversion Value-USD"; Decimal)
        {
            Caption = 'Currency Conversion Value-USD';
            DecimalPlaces = 1 : 6;
            DataClassification = ToBeClassified;
        }
    }
}