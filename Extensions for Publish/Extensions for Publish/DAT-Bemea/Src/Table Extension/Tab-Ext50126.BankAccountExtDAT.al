tableextension 50126 "BankAccountExt_DAT" extends "Bank Account"
{
    fields
    {
        field(50000; "Account Name"; Text[100])
        {
            Caption = 'Account Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50001; "Account Type"; Text[100])
        {
            Caption = 'Account Type';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50002; "Bank Acccont Name"; Text[100])
        {
            Caption = 'Bank Acccont Name';
            Description = '//BEG';
            DataClassification = ToBeClassified;
        }
    }
}