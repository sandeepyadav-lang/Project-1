xmlport 50101 GLEntry
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("G/L Entry"; "G/L Entry")
            {
                XmlName = 'GLEntry';
                fieldelement(PostingDate; "G/L Entry"."Posting Date")
                {
                }
                fieldelement(GLAcc; "G/L Entry"."G/L Account No.")
                {
                }
                fieldelement(DocumentNo; "G/L Entry"."Document No.")
                {
                }
                fieldelement(Amount; "G/L Entry".Amount)
                {
                }
                fieldelement(BookingRef; "G/L Entry"."Booking ID Filter")
                {
                }
                fieldelement(TRXDATE; "G/L Entry".TRX_Date)
                {
                }
                fieldelement(SRVDTFRM; "G/L Entry".SRVDTFRM)
                {
                }
                fieldelement(GLNAMe; "G/L Entry"."G/L Account Name")
                {
                }
            }
        }
    }
}