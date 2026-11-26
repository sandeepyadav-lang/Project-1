pageextension 50148 "FixedAssetGLJournal_DAT" extends "Fixed Asset G/L Journal"
{
    PromotedActionCategories = 'New,Process,Report,Post';
    layout
    {
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
    }
    actions
    {
        modify("P&ost")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
        }
        modify(Preview)
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
        }
        modify("Post and &Print")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
        }
        modify("Test Report")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category4;
        }
    }
}