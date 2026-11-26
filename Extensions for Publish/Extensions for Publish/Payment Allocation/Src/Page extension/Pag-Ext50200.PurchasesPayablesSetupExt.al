pageextension 50200 PurchasesPayablesSetupExt extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Posted Prepmt. Cr. Memo Nos.")
        {
            field("Payment Allocation No. Series"; Rec."Payment Allocation No. Series")
            {
                ToolTip = 'Specifies the value of the Payment Allocation No. Series field.';
                ApplicationArea = all;
            }
            field("Default Unallocation Group"; Rec."Default Unallocation Group")
            {
                ToolTip = 'Specifies the value of the Default Unallocation Group field.';
                ApplicationArea = all;
            }
        }
        addafter("Staging Purchase Order No.")
        {
            field("Staging-2 No. Series"; Rec."Staging-2 No. Series")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Staging-2 No. Series field.';
            }
        }
    }
}