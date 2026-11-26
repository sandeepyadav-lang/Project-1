enum 50100 "VAT Calculation Based Type"
{
    Extensible = true;

    value(0; " ")
    {
    }
    value(1; "Fixed Amount")
    {
        Caption = 'Fixed Amount';
    }
    value(2; Percentage)
    {
        Caption = 'Percentage';
    }
    value(3; Straight)
    {
        Caption = 'Straight';
    }
}