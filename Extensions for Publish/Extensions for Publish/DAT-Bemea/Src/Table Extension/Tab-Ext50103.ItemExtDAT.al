tableextension 50103 ItemExt_DAT extends Item
{
    fields
    {
        modify("Gen. Prod. Posting Group")
        {
            trigger Onaftervalidate()
            var
                CompanyInformation: Record "Company Information";
            begin
                //BEGNIYAZ
                TestField("Tax Group Code");
                TestField("GL Account No.");
                TestField("Deferred GL Account No.");
                CompanyInformation.Get();
                if CompanyInformation."Integration Company Code" <> 'DA_OMAN' then begin
                    TestField("Tax GL Account No.");
                    TestField("Deferred Tax GL Account No.");
                end;
                //BEGNIYAZ
            end;
        }
        field(50000; "GL Account No."; Code[20])
        {
            Caption = 'GL Account No.';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." WHERE("Direct Posting" = FILTER(true));
        }
        field(50001; "Deferred GL Account No."; Code[20])
        {
            Caption = 'Deferred GL Account No.';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." WHERE("Direct Posting" = FILTER(true));
        }
        field(50002; "Tax GL Account No."; Code[20])
        {
            Caption = 'Tax GL Account No.';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." WHERE("Direct Posting" = FILTER(true));
        }
        field(50003; "Deferred Tax GL Account No."; Code[20])
        {
            Caption = 'Deferred Tax GL Account No.';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No." WHERE("Direct Posting" = FILTER(true));
        }
        field(50004; "Minimum Profit"; Decimal)
        {
            Caption = 'Minimum Profit';
            DataClassification = ToBeClassified;
        }
        field(50005; "Maximum Profit"; Decimal)
        {
            Caption = 'Maximum Profit';
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
        field(50006; "Arabic Description"; Text[1024])
        {
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
    }
}