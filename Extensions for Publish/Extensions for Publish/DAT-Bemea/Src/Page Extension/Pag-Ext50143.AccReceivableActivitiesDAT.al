pageextension 50143 "AccReceivableActivities_DAT" extends "Acc. Receivable Activities"
{
    layout
    {
        addbefore(Payments)
        {
            cuegroup("Staging Control")
            {
                CaptionML = ENU = 'Staging Control';
                field("Staging Records - Error"; Rec."Staging Records - Error")
                {
                    DrillDownPageID = "Staging Records";
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Staging Records - Error field.';
                }
                field("Staging Records -Not Processed"; Rec."Staging Records -Not Processed")
                {
                    DrillDownPageID = "Staging Records";
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Staging Records -Not Processed field.';
                }
            }
        }
    }
}