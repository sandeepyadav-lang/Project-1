table 69001 "ZATCA E-Invoice Int. Logs"
{
    Caption = 'ZATCA E-Invoice Int. Logs';
    DataClassification = ToBeClassified;

    fields
    {

        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Access Token,Invoice,Credit Memo';
            OptionMembers = "Access Token",Invoice,"Credit Memo";
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "QR Picture"; Blob)
        {
            Caption = 'QR Picture';
            Subtype = Bitmap;
        }
        field(5; Request; Blob)
        {
            Caption = 'Request';
        }
        field(6; "Request DateTime"; DateTime)
        {
            Caption = 'Request DateTime';
        }
        field(7; Response; Blob)
        {
            Caption = 'Response';
        }
        field(8; "Response DateTime"; DateTime)
        {
            Caption = 'Response DateTime';
        }
        field(9; Status; Enum "E-nvoice Status")
        {
            Caption = 'Status';
        }
        field(10; "Error Details"; Text[2048])
        {
            Caption = 'Error Details';
        }
        field(11; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(12; "Request/Response Code"; Text[250])
        {
            Caption = 'Request/Response Code';
            Editable = false;
        }
        field(13; "Type"; Enum "E-Invoice Type")
        {
            DataClassification = ToBeClassified;
        }
        field(14; "B2B"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure SetRequest(Request_p: Text)
    var
        OutStream: OutStream;
    begin
        Clear(Request);
        Request.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(Request_p);
        Modify();
    end;

    procedure GetRequest() Request_p: Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields(Request);
        Request.CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName(Request)));
    end;

    procedure SetResponse(Response_p: Text)
    var
        OutStream: OutStream;
    begin
        Clear(Response);
        Response.CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(Response_p);
        Modify();
    end;

    procedure GetResponse() Response_p: Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields(Response);
        Response.CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName(Response)));
    end;
}
