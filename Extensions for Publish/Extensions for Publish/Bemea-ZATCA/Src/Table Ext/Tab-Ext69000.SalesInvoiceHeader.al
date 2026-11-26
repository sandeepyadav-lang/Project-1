tableextension 69000 "Sales Invoice Header" extends "Sales Invoice Header"
{
    fields
    {
        // field(69000; "Media QR Image"; Media)
        // {
        //     Caption = 'QR Image';
        //     DataClassification = CustomerContent;

        // }

        field(69003; "QR Image"; Media)
        {
            Caption = 'QR Image';
            DataClassification = CustomerContent;

            //VG [Customer want same as chestertons]
        }
        field(69004; "ZATCA E-Invoice ID"; Text[250])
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
        //VG [Customer want same as chestertons]
        field(69005; "QR text"; Text[1000])
        {
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
        field(69006; "Customer PO No."; Code[20])
        {
            Caption = 'Customer PO No.';
            DataClassification = ToBeClassified;
        }
        field(69000; "Error Message"; Text[2048])
        {
            Caption = 'Error Message';
            DataClassification = ToBeClassified;
            Editable = false;
        }
    }
}
