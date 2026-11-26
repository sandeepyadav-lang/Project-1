pageextension 50132 "CashReceiptJournal_DAT" extends "Cash Receipt Journal"
{
    PromotedActionCategories = 'New,Process,Report,Approve,Page,Print,Line,Account,Post';
    layout
    {
        modify("Posting Group")
        {
            Visible = true;
            Editable = true;
        }
        moveafter(Description; "Posting Group")
    }
    actions
    {
        modify(Post)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category9;
        }
        modify(Preview)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category9;
        }
        modify("Post and &Print")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category9;
        }
        modify("Test Report")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category9;
        }
    }
}