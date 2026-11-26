pageextension 50142 "AccPayablesActivities_DAT" extends "Acc. Payables Activities"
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
            cuegroup(Vouchers)
            {
                CaptionML = ENU = 'Vouchers';
                field("Open Vouchers"; Rec."Open Vouchers")
                {
                    DrillDownPageID = "Posted Deferred Lines - Open";
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Open Vouchers field.';
                }
                field("Closed Vouchers"; Rec."Closed Vouchers")
                {
                    DrillDownPageID = "Posted Deferred Lines - Closed";
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Closed Vouchers field.';
                }
            }
        }
    }
}