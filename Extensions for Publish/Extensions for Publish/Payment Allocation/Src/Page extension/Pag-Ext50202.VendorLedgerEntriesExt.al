pageextension 50202 VendorLedgerEntriesExt extends "Vendor Ledger Entries"
{
    actions
    {
        addafter(AppliedEntries)
        {
            action(AmountAppliedEntries)
            {
                ApplicationArea = all;
                Caption = 'Amount Applied Entries';
                Image = ApplyEntries;
                RunObject = Page "Amount Applied - Vendor";
                RunPageOnRec = true;
                Scope = Repeater;
                ToolTip = 'Executes the Amount Applied Entries action.';
            }
            action("Update Applied Amount")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Update Applied Amount - For All Entries';
                Image = UpdateUnitCost;
                ToolTip = 'Executes the Update Applied Amount action.';

                trigger OnAction()
                var
                    VendorLedgerEntry: Record "Vendor Ledger Entry";
                    UpdateVendorLedgerEntries: Codeunit "Update Vendor Ledger Entries";
                begin
                    VendorLedgerEntry.Reset();
                    if VendorLedgerEntry.FindSet() then
                        repeat
                            UpdateVendorLedgerEntries.UpdateAppliedAmout(VendorLedgerEntry);
                        until VendorLedgerEntry.Next() = 0;
                end;
            }
            action("Update Transection Amount")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Update Transection Amount - For All Entries';
                Image = UpdateUnitCost;
                ToolTip = 'Executes the Update Transection Amount action.';

                trigger OnAction()
                var
                    VendorLedgerEntry: Record "Vendor Ledger Entry";
                    UpdateVendorLedgerEntries: Codeunit "Update Vendor Ledger Entries";
                begin
                    VendorLedgerEntry.Reset();
                    if VendorLedgerEntry.FindSet() then
                        repeat
                            UpdateVendorLedgerEntries.UpdateTransectionAmount(VendorLedgerEntry);
                        until VendorLedgerEntry.Next() = 0;
                end;
            }

        }
        addafter(AppliedEntries_Promoted)
        {
            actionref(AmountAppliedEntries_Promoted; AmountAppliedEntries)
            {
            }
            actionref("Update_Applied_Amount_Promoted"; "Update Applied Amount")
            {
            }
            actionref("Update Transection Amount_Promoted"; "Update Transection Amount")
            {
            }
        }
    }
}