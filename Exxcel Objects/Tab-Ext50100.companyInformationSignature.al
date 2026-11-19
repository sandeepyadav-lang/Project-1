tableextension 50100 "Company Information Signature" extends "Company Information"
{
    fields
    {
        field(50100; "Company Signature"; Blob)
        {
            Caption = 'Company Signature';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }
    }
}
