tableextension 50104 SalesHeaderExt_DAT extends "Sales Header"
{
    fields
    {
        modify("Tax Area Code")
        {
            trigger OnAfterValidate()
            var
                CustomizedVATSetup: Record "Customized VAT Setup";
                Msg001Err: Label '%1 Does not Exist in Customized VAT Setup.', comment = '%1="Tax Area Code"';
            begin
                TestField(Status, Status::Open);
                ////Beg.viki
                CustomizedVATSetup.Reset();
                if "Tax Area Code" <> '' then
                    CustomizedVATSetup.SetRange("Tax Area Code", "Tax Area Code");
                // if not CustomizedVATSetup.FindSet() then //Old Code
                if CustomizedVATSetup.IsEmpty() then
                    Error(Msg001Err, "Tax Area Code");
                ////Beg.viki
            end;
        }
        field(50000; "Pax Name"; text[50])
        {
            Caption = 'Pax Name';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50001; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                //Pradeep@BEG---09/12/2020---Start
                if not SalesLinesExist() then
                    exit;
                Modify();
                SalesLine.Reset();
                //recSL.LOCKTABLE;
                SalesLine.SetRange("Document Type", "Document Type");
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindSet() then
                    SalesLine.ModifyAll(SalesLine.TRX_Date, TRX_Date);
                //Pradeep@BEG---09/12/2020---End
            end;
        }
        field(50002; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                //Pradeep@BEG---09/12/2020---Start
                if not SalesLinesExist() then
                    exit;
                Modify();
                SalesLine.Reset();
                //recSL.LOCKTABLE;
                SalesLine.SetRange("Document Type", "Document Type");
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindSet() then
                    SalesLine.ModifyAll(SalesLine.SRVDTFRM, SRVDTFRM);
                //Pradeep@BEG---09/12/2020---End
            end;
        }
        field(50003; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                TestField("Tax Area Code");//Beg.viki  1Apr19
                                           //Pradeep@BEG---09/12/2020---Start
                if not SalesLinesExist() then
                    exit;
                Modify();
                SalesLine.Reset();
                //recSL.LOCKTABLE;
                SalesLine.SetRange("Document Type", "Document Type");
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindSet() then
                    SalesLine.ModifyAll(SalesLine.BookingRef_ID, "Booking ID Filter");
                //Pradeep@BEG---09/12/2020---End
            end;
        }
        field(50004; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                //Pradeep@BEG---09/12/2020---Start
                if not SalesLinesExist() then
                    exit;
                Modify();
                SalesLine.Reset();
                //recSL.LOCKTABLE;
                SalesLine.SetRange("Document Type", "Document Type");
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindSet() then
                    SalesLine.ModifyAll(SalesLine."Voucher No Filter", "Voucher No Filter");
                //Pradeep@BEG---09/12/2020---End
            end;
        }
        field(50005; "Agent Reference"; text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            var
                SalesLine: Record "Sales Line";
            begin
                //Pradeep@BEG---09/12/2020---Start
                if not SalesLinesExist() then
                    exit;
                Modify();
                SalesLine.Reset();
                //recSL.LOCKTABLE;
                SalesLine.SetRange("Document Type", "Document Type");
                SalesLine.SetRange("Document No.", "No.");
                if SalesLine.FindSet() then
                    SalesLine.ModifyAll(SalesLine."Agent Reference", "Agent Reference");
                //Pradeep@BEG---09/12/2020---End
            end;
        }
        field(50102; "From Template"; Boolean)
        {
            Caption = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
        // DD_24_07_2025
        field(50149; "Travel Box"; Boolean)
        {
            Caption = 'Travel Box';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50150; "Techno Heaven"; Boolean)
        {
            Caption = 'Techno Heaven';
            DataClassification = CustomerContent;
            Editable = false;
        }
        // DD_24_07_2025
        // DD- Discussed with Jawad - 10-11-2025 - START
        field(50103; "Manual - Credit Memo"; Boolean)
        {
            Caption = 'Stand. VAT Calculation';
            DataClassification = ToBeClassified;
        }
        field(50104; "Manual - Invoice"; Boolean)
        {
            Caption = 'Stand. VAT Calculation';
            DataClassification = ToBeClassified;
        }
        // DD- Discussed with Jawad - 10-11-2025 - END

    }
}