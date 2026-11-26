page 69001 "ZATCA E-Invoice Int. Log"
{
    ApplicationArea = All;
    Caption = 'ZATCA E-Invoice Integration Log';
    PageType = Card;
    SourceTable = "Zatca E-Invoice Int. Logs";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Type; Rec.Type)
                {
                    ToolTip = 'Specifies the value of the Type field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field("Error Details"; Rec."Error Details")
                {
                    ToolTip = 'Specifies the value of the Error Details field.';
                }
                field("QR Picture"; Rec."QR Picture")
                {
                    ToolTip = 'Specifies the value of the QR Picture field.';


                }
            }
            group(Request_)
            {
                Caption = 'Request';
                field(Request; Rec.GetRequest())
                {
                    ToolTip = 'Specifies the value of the Request field.';
                    MultiLine = true;
                }
                field("Request DateTime"; Rec."Request DateTime")
                {
                    ToolTip = 'Specifies the value of the Request DateTime field.';

                }
            }
            group(Response_)
            {
                Caption = 'Response';
                field(Response; Rec.GetResponse())
                {
                    ToolTip = 'Specifies the value of the Response field.';
                    MultiLine = true;
                }
                field("Response DateTime"; Rec."Response DateTime")
                {
                    ToolTip = 'Specifies the value of the Response DateTime field.';
                }
            }
        }
    }
}
