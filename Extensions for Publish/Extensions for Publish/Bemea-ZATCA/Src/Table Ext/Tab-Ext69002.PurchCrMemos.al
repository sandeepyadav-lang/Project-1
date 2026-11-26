tableextension 69002 "PurchCrMemos" extends "Purch. Cr. Memo Hdr."
{
    fields
    {
        field(69000; "ZATCA E-Invoice ID"; Text[250])
        {
            Caption = 'ZATCA E-Invoice ID';
            DataClassification = ToBeClassified;
        }
        field(69001; "ZATCA E-Invoice QR Code"; Blob)
        {
            Caption = 'ZATCA E-Invoice QR Code';
            DataClassification = ToBeClassified;
            Subtype = Bitmap;
        }
        field(69002; "ZATCA E-Inv Generated DateTime"; DateTime)
        {
            Caption = 'ZATCA E-Invoice Generated DateTime';
            DataClassification = ToBeClassified;
        }
    }
}
