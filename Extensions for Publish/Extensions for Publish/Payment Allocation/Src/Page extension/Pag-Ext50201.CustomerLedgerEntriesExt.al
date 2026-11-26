pageextension 50201 CustomerLedgerEntriesExt extends "Customer Ledger Entries"
{
    layout
    {
        // modify("Customer Name")
        // {
        //     Visible = true;
        //     Editable = true;
        // }
        // moveafter("Customer No."; "Customer Name")
        // modify(Description)
        // {
        //     Visible = true;
        //     Editable = true;
        // }
        // modify("Agent Reference")
        // {
        //     Visible = true;
        //     Editable = true;
        // }
    }

    actions
    {
        addafter(AppliedEntries)
        {
            action(AmountAppliedEntries)
            {
                ApplicationArea = all;
                Caption = 'Amount Applied Entries';
                Image = ApplyEntries;
                RunObject = Page "Amount Applied - Customer";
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
                    CustLedgerEntry: Record "Cust. Ledger Entry";
                    UpdateCustLedgerEntries: Codeunit "Update Cust. Ledger Entries";
                begin
                    CustLedgerEntry.Reset();
                    if CustLedgerEntry.FindSet() then
                        repeat
                            UpdateCustLedgerEntries.UpdateAppliedAmout(CustLedgerEntry);
                        until CustLedgerEntry.Next() = 0;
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
                    CustLedgerEntry: Record "Cust. Ledger Entry";
                    UpdateCustLedgerEntries: Codeunit "Update Cust. Ledger Entries";
                begin
                    CustLedgerEntry.Reset();
                    if CustLedgerEntry.FindSet() then
                        repeat
                            UpdateCustLedgerEntries.UpdateTransectionAmount(CustLedgerEntry);
                        until CustLedgerEntry.Next() = 0;
                end;
            }
            action("Statement - Standard")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Statement - Excel';
                Image = Report;
                ToolTip = 'Executes the Statement - Standard action.';

                trigger OnAction()
                begin
                    Report.Run(Report::"Statement_DAT - Excel", true, false);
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
            actionref("Statement - Standard_Promoted"; "Statement - Standard")
            {
            }
        }
    }
}