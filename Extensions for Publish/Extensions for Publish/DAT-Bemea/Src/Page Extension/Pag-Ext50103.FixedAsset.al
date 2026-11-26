//VG [Customer want same as chestertons]
pageextension 50150 FixedAsset extends "Fixed Asset Card"
{
    layout
    {
        addafter(Description)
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