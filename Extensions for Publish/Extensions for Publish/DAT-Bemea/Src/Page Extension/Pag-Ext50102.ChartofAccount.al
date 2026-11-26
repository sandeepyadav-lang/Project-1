//VG [Customer want same as chestertons]
pageextension 50149 ChartofAccount extends "G/L Account Card"
{
    layout
    {
        addafter(Name)
        {
            field("Arabic Description"; Rec."Arabic Description")
            {
                ApplicationArea = all;
                Caption = 'Arabic Description';
            }
        }
    }

    actions
    {

    }
}
//VG [Customer want same as chestertons]