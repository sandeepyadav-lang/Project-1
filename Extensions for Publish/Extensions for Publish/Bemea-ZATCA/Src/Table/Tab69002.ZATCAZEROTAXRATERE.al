table 69002 "ZATCA ZERO TAX RATE RE"
{
    Caption = 'ZATCA Zero Tax Rate Reason Codes';
    DataClassification = ToBeClassified;
    DrillDownPageId = "ZATCA ZERO TAX RATE RE";
    LookupPageId = "ZATCA ZERO TAX RATE RE";

    fields
    {
        field(1; "Tax Exemption ReasonCode"; Code[50])
        {
            Caption = 'Tax Exemption ReasonCode';
        }
        field(2; Description; Text[200])
        {
            Caption = 'Description';
        }
        field(3; "Arabic Description"; Text[200])
        {
            Caption = 'Arabic Description';
        }
        field(4; "Tax Category"; Text[50])
        {
            Caption = 'Tax Category';
        }
        Field(5; "Default Tax Category"; Boolean)
        {
            Caption = 'Default Tax Category';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                ZATCAZEROTAXRATERE: Record "ZATCA ZERO TAX RATE RE";
            begin
                if Rec."Default Tax Category" then begin
                    ZATCAZEROTAXRATERE.Reset();
                    ZATCAZEROTAXRATERE.SetRange("Tax Category", Rec."Tax Category");
                    ZATCAZEROTAXRATERE.SetRange("Default Tax Category", true);
                    if ZATCAZEROTAXRATERE.FindFirst() then
                        Error('There can be only one Default Tax Category at a time.');
                end;
            end;
        }
    }

    keys
    {
        key(PK; "Tax Exemption ReasonCode")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Tax Exemption ReasonCode", Description, "Arabic Description", "Tax Category")
        {

        }
    }
}
