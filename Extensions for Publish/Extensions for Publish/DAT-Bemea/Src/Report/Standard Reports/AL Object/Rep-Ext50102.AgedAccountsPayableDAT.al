reportextension 50102 "AgedAccountsPayable_DAT" extends "Aged Accounts Payable"
{
    RDLCLayout = './Src/Report/Standard Reports/Layouts/AgedAccountsPayable.rdl';

    dataset
    {
        add(Vendor)
        {
            column(VendorInvNoCaption; TempVendorLedgEntry."External Document No.") { }
        }
        add(TempVendortLedgEntryLoop)
        {
            // column(VendLedgEntryExtDocNo; VendorLedgEntryEndingDate."External Document No.") { }
        }
    }
}