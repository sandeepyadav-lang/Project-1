tableextension 69007 "Company Information" extends "Company Information"
{
    fields
    {
        field(69000; ZATCA; Boolean)
        {
            Caption = 'ZATCA';
            DataClassification = ToBeClassified;
        }
        field(69001; "P.O. Box"; Text[50])
        {
            Caption = 'P.O. Box';
            DataClassification = ToBeClassified;
        }
    }
}