tableextension 50202 VendorLedgerEntryExt extends "Vendor Ledger Entry"
{
    fields
    {
        field(50200; "Amount Applied (LCY)"; Decimal)
        {
            Caption = 'Amount Applied (LCY)';
            DataClassification = ToBeClassified;
        }
        field(50201; "Excess Amount"; Decimal)
        {
            Caption = 'Excess Amount';
            DataClassification = ToBeClassified;
        }
        field(50202; "Applied Date"; Date)
        {
            Caption = 'Applied Date';
            DataClassification = ToBeClassified;
        }
        field(50203; "Applied Entry No."; Integer)
        {
            Caption = 'Applied Entry No.';
            DataClassification = ToBeClassified;
        }
        field(50204; "Transection Amount"; Decimal)
        {
            Caption = 'Transection Amount';
            DataClassification = ToBeClassified;
        }
    }
}