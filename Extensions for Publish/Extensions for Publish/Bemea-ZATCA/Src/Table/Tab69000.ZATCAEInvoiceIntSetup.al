table 69000 "ZATCA E-Invoice Int. Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Primary Key"; code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "URL"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Username"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Password"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "E-Invoice Start From"; Date)
        {
            DataClassification = ToBeClassified;
        }
        //Added By VG 19/01/2026
        field(6; "Default Tax Category"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "VAT Product Posting Group";
        }
        //Added By VG 19/01/2026
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }



    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}