pageextension 50152 "SalesJournal_DAT" extends "Sales Journal"
{
    PromotedActionCategories = 'New,Process,Report,Page,Post/Print,Line,Account,Approve,Post';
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