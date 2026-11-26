tableextension 50128 "PurchasesPayablesSetupExt_DAT" extends "Purchases & Payables Setup"
{
    fields
    {
        field(50000; "Staging Purchase Order No."; Code[20])
        {
            Caption = 'Staging Purchase Order No.';
            Description = 'DAT001';
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(50100; "Default Def. G/L "; Code[20])
        {
            Caption = 'Default Def. G/L ';
            TableRelation = "G/L Account";
            DataClassification = ToBeClassified;
        }
        //Added BY VG 25/09/2026
        field(50101; "Purchase Import Staging"; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Purchase Import Staging';
            TableRelation = "No. Series";
        }
        //Added BY VG 25/09/2026
    }
}