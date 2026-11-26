pageextension 50134 "PostCodes_DAT" extends "Post Codes"
{
    layout
    {
        addafter(County)
        {
            field("Company Name"; Rec."Company Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Company Name field.';
            }
            field("Branch Code"; Rec."Branch Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Branch Code field.';
            }
            field("Data Source"; Rec."Data Source")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Data Source (Travel Box) field.';
            }
            // DD-31/07/2025- field added for Techno haven - START
            field("Data Source(Techno Haven)"; Rec."Data Source(Techno Haven)")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Data Source (Techno Haven) field.';
            }
            // DD-31/07/2025- field added for Techno haven - END
        }
    }
}