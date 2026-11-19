pageextension 50102 "Company Information Signature" extends "Company Information"
{
    layout
    {
        addafter(Picture)
        {
            field("Company Signature"; Rec."Company Signature")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the company signature image used on quotations.';

                trigger OnValidate()
                begin
                    CurrPage.SaveRecord();
                end;
            }
        }
    }
}
