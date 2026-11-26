xmlport 50100 "Staging Lines"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Purchase Line - Staging"; "Purchase Line - Staging")
            {
                XmlName = 'StagingRecords';
                fieldelement(DocumentType; "Purchase Line - Staging"."Document Type")
                {
                }
                fieldelement(LineNo; "Purchase Line - Staging"."Line No.")
                {
                }
                fieldelement(DocumentNo; "Purchase Line - Staging"."Document No.")
                {
                }
                fieldelement(VendorNo; "Purchase Line - Staging"."Buy-from Vendor No.")
                {
                }
                fieldelement(Service; "Purchase Line - Staging"."No.")
                {
                }
                fieldelement(StagingAmount; "Purchase Line - Staging".Amount)
                {
                }
                fieldelement(InvoicedAmount; "Purchase Line - Staging"."Invoiced Amount")
                {
                }
                fieldelement(AmtDeferredNotInvoiced; "Purchase Line - Staging"."Amt. Deferred Not Invoiced")
                {
                }
                fieldelement(SRVDTFRM; "Purchase Line - Staging".SRVDTFRM)
                {
                }
                fieldelement(BookingReference; "Purchase Line - Staging".BookingRef_ID)
                {
                }
                fieldelement(VoucherNo; "Purchase Line - Staging"."Voucher No Filter")
                {
                }
                fieldelement(AgentReference; "Purchase Line - Staging"."Agent Reference")
                {
                }
                fieldelement(TRXDate; "Purchase Line - Staging".TRX_Date)
                {
                }
            }
        }
    }
}