enum 69000 "E-nvoice Status"
{
    Extensible = true;

    value(0; Pending)
    {
        Caption = 'Pending';
    }
    value(1; Success)
    {
        Caption = 'Success';
    }
    value(2; Failed)
    {
        Caption = 'Failed';
    }
}
