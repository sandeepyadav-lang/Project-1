tableextension 50200 PurchasesPayablesSetupExt extends "Purchases & Payables Setup"
{
    fields
    {
        field(50200; "Payment Allocation No. Series"; Code[20])
        {
            Caption = 'Payment Allocation No. Series';
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(50201; "Default Unallocation Group"; Code[20])
        {
            Caption = 'Default Unallocation Group';
            TableRelation = "Vendor Posting Group";
            DataClassification = ToBeClassified;
        }
        field(50202; "Staging-2 No. Series"; Code[20])
        {
            Caption = 'Staging - 2 No. Series';
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
    }
}