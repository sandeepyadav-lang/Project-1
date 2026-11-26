tableextension 69003 "Customer_Card" extends Customer
{
    fields
    {
        field(69000; "Client ID"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69001; "Client ID Type"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69002; "Client No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(69003; "Arabic Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(69004; "Arabic Address"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(69005; "Arabic Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(69006; "Arabic City"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(69007; "Arabic Country"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(69008; "PO Box"; Code[2020])
        {
            DataClassification = ToBeClassified;
        }
        Field(69009; Type; Enum "Customer Type")
        {
            DataClassification = ToBeClassified;
            Caption = 'Type';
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