tableextension 50130 "ReturnReceiptLineExt_DAT" extends "Return Receipt Line"
{
    fields
    {
        field(50012; NO_OF_ADULT; Integer)
        {
            Caption = 'NO_OF_ADULT';
            DataClassification = ToBeClassified;
        }
        field(50013; "NO_OF_CHILD"; Integer)
        {
            Caption = 'NO_OF_CHILD';
            DataClassification = ToBeClassified;
        }
        field(50014; "NO_OF_INFANT"; Integer)
        {
            Caption = 'NO_OF_INFANT';
            DataClassification = ToBeClassified;
        }
        field(50015; "NO_OF_ROOMS"; Integer)
        {
            Caption = 'NO_OF_ROOMS';
            DataClassification = ToBeClassified;
        }
        field(50016; "NO_OF_NIGHTS"; Integer)
        {
            Caption = 'NO_OF_NIGHTS';
            DataClassification = ToBeClassified;
        }
        field(50017; "PAXCNT"; Integer)
        {
            Caption = 'PAXCNT';
            DataClassification = ToBeClassified;
        }
    }
}