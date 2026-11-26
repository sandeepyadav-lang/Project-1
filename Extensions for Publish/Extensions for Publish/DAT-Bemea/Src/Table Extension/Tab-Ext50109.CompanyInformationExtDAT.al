tableextension 50109 "CompanyInformationExt_DAT" extends "Company Information"
{
    fields
    {
        field(50000; "Integration Company Code"; Code[20])
        {
            Caption = 'Integration Company Code';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50001; "Staging Data Source"; text[30])
        {
            Caption = 'Staging Data Source';
            Description = 'DAT002';
            DataClassification = ToBeClassified;
        }
        field(50002; "Bank No(LCY)"; Code[30])
        {
            Caption = 'Bank No(LCY)';
            Description = '//BEGSuba';
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50003; "Bank No.(USD)"; Code[30])
        {
            Caption = 'Bank No.(USD)';
            Description = '//BEGSuba';
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50004; "Bank No2(LCY)"; Code[30])
        {
            Caption = 'Bank No2(LCY)';
            Description = '//BEGSuba';
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50005; "Bank No2(USD)"; Code[30])
        {
            Caption = 'Bank No2(USD)';
            Description = '//BEGSuba';
            TableRelation = "Bank Account"."No.";
            DataClassification = ToBeClassified;
        }
        field(50006; "Tax Invoice"; Boolean)
        {
            Caption = 'Bank No2(USD)';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(88000; "Hide Diglog"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Hide Diglog - Config. Packge';
        }
    }
}