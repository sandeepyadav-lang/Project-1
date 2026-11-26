pageextension 50110 "GeneralJournal_DAT" extends "General Journal"
{
    PromotedActionCategories = 'New,Process,Report,Bank,Application,Payroll,Approve,Page,Print,Line,Account,Post';
    layout
    {
        addafter("Account Type")
        {
            field("Due Date"; Rec."Due Date")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the due date on the entry.';
            }
        }
        moveafter("Currency Code"; "Posting Group")

        modify("Posting Group")
        {
            Editable = true;
        }
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        addafter("VAT Prod. Posting Group")
        {
            field("Dimension Set ID"; Rec."Dimension Set ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Dimension Set ID field.';
            }
        }
    }
    actions
    {
        modify(Post)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category12;
        }
        modify(Preview)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category12;
        }
        modify(PostAndPrint)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category12;
        }
        modify("Test Report")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category12;
        }
    }
}