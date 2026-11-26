tableextension 50125 "PostCode_Ext_DAT" extends "Post Code"
{
    fields
    {
        field(50000; "Company Name"; Text[50])
        {
            Caption = 'Company Name';
            Description = 'DAT002';
            TableRelation = Company;
            DataClassification = ToBeClassified;
        }
        field(50001; "Branch Code"; Code[10])
        {
            Caption = 'Branch Code';
            Description = 'DAT002';
            DataClassification = ToBeClassified;
        }
        field(50002; "Data Source"; Text[50])
        {
            Caption = 'Data Source (Travel Box)';
            Description = 'DAT002';
            DataClassification = ToBeClassified;
        }
        // DD-31/07/2025- field added for Techno haven - START
        field(50003; "Data Source(Techno Haven)"; Text[50])
        {
            Caption = 'Data Source (Techno Haven)';
            DataClassification = ToBeClassified;
        }
        // DD-31/07/2025- field added for Techno haven - END
    }
}