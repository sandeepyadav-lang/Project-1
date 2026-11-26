reportextension 50101 "AgedAccountsReceivable_DAT" extends "Aged Accounts Receivable"
{
    RDLCLayout = './Src/Report/Standard Reports/Layouts/AgedAccountsReceivable.rdl';
    dataset
    {
        add("Cust. Ledger Entry")
        {
            column(CLETRXDATE; TRX_Date) { }
            column(CLESRVDTFRM; SRVDTFRM) { }
            column(CLEBOOKINGID; "Booking ID Filter") { }
            column(CLEAGENTREF; "Agent Reference") { }
        }
    }
}