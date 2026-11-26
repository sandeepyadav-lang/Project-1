tableextension 69005 "Sales Inv. Line Ext" extends "Sales Invoice Line"
{
    fields
    {
        // Add changes to table fields here

        field(69001; "ZATCA Tax Exempt. Reason Code"; text[50])
        {
            Caption = 'Tax Exemption Reason Code';
            DataClassification = ToBeClassified;
            TableRelation = "ZATCA ZERO TAX RATE RE";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                ZatcaTaxZero: Record "ZATCA ZERO TAX RATE RE";
            begin
                if ZatcaTaxZero.Get("ZATCA Tax Exempt. Reason Code") then begin
                    "ZATCA Tax Category" := ZatcaTaxZero."Tax Category";
                    "ZATCA Tax Exemption Reason" := ZatcaTaxZero.Description;
                end;
            end;
        }
        field(69003; "ZATCA Tax Exemption Reason"; text[200])
        {
            DataClassification = ToBeClassified;
            Caption = 'Tax Exemption Reason';
        }
        field(69004; "ZATCA Tax Category"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Tax Category';
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
}