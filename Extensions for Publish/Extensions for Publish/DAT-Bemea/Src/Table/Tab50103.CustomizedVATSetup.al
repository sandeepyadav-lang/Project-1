table 50103 "Customized VAT Setup"
{
    fields
    {
        field(1; "Tax Area Code"; Code[10])
        {
            Caption = 'Tax Area Code';
            TableRelation = "Tax Area";
            DataClassification = ToBeClassified;
        }
        field(2; "Tax Group Code"; Code[10])
        {
            Caption = 'Tax Group Code';
            TableRelation = "Tax Group";
            DataClassification = ToBeClassified;
        }
        field(3; "From Date"; Date)
        {
            Caption = 'From Date';
            DataClassification = ToBeClassified;
        }
        field(4; "Reverse VAT percentage"; Decimal)
        {
            Caption = 'Reverse VAT percentage';
            DecimalPlaces = 5 : 5;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if (Calculation = Calculation::" ") or (Calculation = Calculation::"Fixed Amount") then
                    Error('Calcualtion should be either %1 or %2. Current Value is %3', Calculation::Percentage, Calculation::Straight, Calculation);
            end;
        }
        field(5; "Base Percentage"; Decimal)
        {
            Caption = 'Base Percentage';
            DecimalPlaces = 5 : 5;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //TESTFIELD(Calculation,Calculation::Percentage);
                if (Calculation = Calculation::" ") or (Calculation = Calculation::"Fixed Amount") then
                    Error('Calcualtion should be either %1 or %2. Current Value is %3', Calculation::Percentage, Calculation::Straight, Calculation);
            end;
        }
        field(6; Calculation; Enum "VAT Calculation Based Type")
        {
            Caption = 'Calculation';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if "Fixed Amount" <> 0 then
                    TestField(Calculation, Calculation::"Fixed Amount");
                if ("Reverse VAT percentage" <> 0) or ("Base Percentage" <> 0) then
                    if (Calculation = Calculation::"Fixed Amount") or (Calculation = Calculation::" ") then
                        Error('Calcualtion should be either %1 or %2. Current Value is %3', Calculation::Percentage, Calculation::Straight, Calculation);
            end;
        }
        field(7; "Fixed Amount"; Decimal)
        {
            Caption = 'Fixed Amount';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                TestField(Calculation, Calculation::"Fixed Amount");
            end;
        }
    }

    keys
    {
        key(Key1; "Tax Area Code", "Tax Group Code", "From Date", "Reverse VAT percentage", "Base Percentage", Calculation, "Fixed Amount")
        {
            Clustered = true;
        }
    }
}