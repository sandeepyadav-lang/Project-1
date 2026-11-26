pageextension 50129 "PostedPurchaseInvoices_DAT" extends "Posted Purchase Invoices"
{
    layout
    {
        addafter(Corrective)
        {
            field(TRX_Date; Rec.TRX_Date)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the TRX_Date field.';
            }
            field(SRVDTFRM; Rec.SRVDTFRM)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the SRVDTFRM field.';
            }
        }
    }
}