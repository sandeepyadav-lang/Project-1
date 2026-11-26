pageextension 50106 "VendorList_DAT" extends "Vendor List"
{
    layout
    {
        addafter(Contact)
        {
            field("VAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the vendor''s VAT registration number.';

            }
        }
        addafter("Balance Due (LCY)")
        {
            field("Tax Area Code"; Rec."Tax Area Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies a tax area code for the company.';

            }
        }
    }
    actions
    {
        addafter("&Purchases")
        {
            // action(DeleteContacts)
            // {
            //     ApplicationArea = All;
            //     Caption = 'Delete Contact';
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     Image = Delete;

            //     trigger OnAction()
            //     var
            //         ContactBusinessRelation: Record "Contact Business Relation";
            //     begin
            //         ContactBusinessRelation.Reset();
            //         ContactBusinessRelation.SetFilter("Contact No.", '>%1', 'CT004454');
            //         if ContactBusinessRelation.FindSet() then
            //             repeat
            //                 ContactBusinessRelation.Delete();
            //             until ContactBusinessRelation.Next() = 0;
            //         Message('%1 Records are deleted.', ContactBusinessRelation.Count);
            //     end;
            // }
        }
    }
}