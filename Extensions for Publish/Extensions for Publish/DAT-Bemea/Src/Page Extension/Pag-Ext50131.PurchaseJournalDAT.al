pageextension 50131 "PurchaseJournal_DAT" extends "Purchase Journal"
{
    PromotedActionCategories = 'New,Process,Report,Page,Print,Line,Account,Approve,Post';
    layout
    {
        moveafter(Comment; "VAT Difference")
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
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