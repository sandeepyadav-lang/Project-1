reportextension 50100 "CustomerDetailedAging_DAT" extends "Customer Detailed Aging"
{
    RDLCLayout = './Src/Report/Standard Reports/Layouts/CustomerDetailedAging.rdl';

    dataset
    {
        add("Cust. Ledger Entry")
        {
            column(Cust_Ledger_Entry_TRX_DATE_; TRX_Date) { }
            column(Cust_Ledger_Entry_SRVDTFRM_; SRVDTFRM) { }
            column(Cust_Ledger_Entry_BOOKING_ID_; "Booking ID Filter") { }
            column(Cust_Ledger_Entry_AGENT_REFERENCE_; "Agent Reference") { }
        }
    }
}