pageextension 50140 "DimensionSetEntries_DAT" extends "Dimension Set Entries"
{
    layout
    {
        addbefore("Dimension Code")
        {
            field("Dimension Set ID"; Rec."Dimension Set ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Dimension Set ID field.';
            }
        }
    }
}