pageextension 50138 "PurchasesPayablesSetup_DAT" extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Posted Prepmt. Cr. Memo Nos.")
        {
            field("Staging Purchase Order No."; Rec."Staging Purchase Order No.")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Staging Purchase Order No. field.';
            }
            //Added BY VG 25/09/2026
            field("Purchase Import Staging"; Rec."Purchase Import Staging")
            {
                ApplicationArea = All;
            }
            //Added BY VG 25/09/2026
        }
        addafter("Default Posting Date")
        {
            field("Default Def. G/L "; Rec."Default Def. G/L ")
            {
                ApplicationArea = All;
            }
        }
    }
}