tableextension 50105 SalesLineExt_DAT extends "Sales Line"
{
    fields
    {
        modify("Tax Area Code")
        {
            trigger OnAfterValidate()
            begin
                AssignVATSetupFields();
            end;
        }
        modify("Tax Group Code")
        {
            trigger OnAfterValidate()
            var
                CustomizedVATSetup: Record "Customized VAT Setup";
            begin
                AssignVATSetupFields();//DAT001

                //BEGNIYAZ
                if ("Tax Group Code" <> '') and ("Tax Area Code" <> '') then begin
                    CustomizedVATSetup.Reset();
                    CustomizedVATSetup.SetRange("Tax Area Code", Rec."Tax Group Code");
                    CustomizedVATSetup.SetRange("Tax Group Code", Rec."Tax Area Code");
                    if CustomizedVATSetup.FindLast() then begin
                        Validate("Reverse VAT Percentage", CustomizedVATSetup."Reverse VAT percentage");
                        Validate("Base Percentage", CustomizedVATSetup."Base Percentage");
                        Validate("Fixed Amount VAT", CustomizedVATSetup."Fixed Amount");
                        Validate("VAT Calculation Based", CustomizedVATSetup.Calculation);
                    end;
                end
                //BEGNIYAZ
            end;
        }
        field(50000; "Check In Date"; Date)
        {
            Caption = 'Check In Date';
            Description = '//PTA';
            DataClassification = ToBeClassified;
        }
        field(50001; "Check Out Date"; Date)
        {
            Caption = 'Check In Date';
            Description = '//PTA';
            DataClassification = ToBeClassified;
        }
        field(50002; "User Defined 1"; Text[50])
        {
            Caption = 'User Defined 1';
            DataClassification = ToBeClassified;
        }
        field(50003; "User Defined 2"; Text[50])
        {
            Caption = 'User Defined 2';
            DataClassification = ToBeClassified;
        }
        field(50004; "User Defined 3"; Text[50])
        {
            Caption = 'User Defined 3';
            DataClassification = ToBeClassified;
        }
        field(50005; "User Defined 4"; Text[50])
        {
            Caption = 'User Defined 4';
            DataClassification = ToBeClassified;
        }
        field(50006; "Cancelled Transcation ID"; Code[20])
        {
            Caption = 'Cancelled Transcation ID';
            DataClassification = ToBeClassified;
        }
        field(50007; "Cancelled Transcation Date"; Date)
        {
            Caption = 'Cancelled Transcation Date';
            DataClassification = ToBeClassified;
        }
        field(50008; "Reverse VAT Percentage"; Decimal)
        {
            Caption = 'Reverse VAT Percentage';
            DataClassification = ToBeClassified;
        }
        field(50009; "Base Percentage"; Decimal)
        {
            Caption = 'Base Percentage';
            Description = 'DAT001';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(50010; "VAT Calculation Based"; Enum "VAT Calculation Based Type")
        {
            Caption = 'VAT Calculation Based';
            Description = 'DAT001';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(50011; "Fixed Amount VAT"; Decimal)
        {
            Caption = 'Fixed Amount VAT';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50012; NO_OF_ADULT; Integer)
        {
            Caption = 'NO_OF_ADULT';
            DataClassification = ToBeClassified;
        }
        field(50013; NO_OF_CHILD; Integer)
        {
            Caption = 'NO_OF_CHILD';
            DataClassification = ToBeClassified;
        }
        field(50014; NO_OF_INFANT; Integer)
        {
            Caption = 'NO_OF_INFANT';
            DataClassification = ToBeClassified;
        }
        field(50015; NO_OF_ROOMS; Integer)
        {
            Caption = 'NO_OF_ROOMS';
            DataClassification = ToBeClassified;
        }
        field(50016; NO_OF_NIGHTS; Integer)
        {
            Caption = 'NO_OF_NIGHTS';
            DataClassification = ToBeClassified;
        }
        field(50017; PAXCNT; Integer)
        {
            Caption = 'PAXCNT';
            DataClassification = ToBeClassified;
        }
        field(50018; "Stag Entry_ID"; Integer)
        {
            Caption = 'Stag Entry_ID';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        field(50019; BookingRef_ID; Code[20])
        {
            Caption = 'BookingRef_ID';
            DataClassification = ToBeClassified;
        }
        field(50020; TRX_Date; date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50021; SRVDTFRM; date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50022; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50023; "Agent Reference"; text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50102; "From Template"; boolean)
        {
            Caption = 'Agent Reference';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
        field(50103; "DAT Description"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //VG [Customer want same as chestertons]
        field(50111; "VAT Amount"; Decimal)
        {
            DataClassification = CustomerContent;
            DecimalPlaces = 2 :;
        }
        field(50112; "Amount_Including_VAT"; Decimal)
        {
            DataClassification = CustomerContent;
            DecimalPlaces = 2 :;
        }
        field(50113; VAT_Difference; Decimal)
        {
            DataClassification = CustomerContent;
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
    }

    procedure AssignVATSetupFields();
    var
        SalesHeader: Record "Sales Header";
        CustomizedVATSetup: Record "Customized VAT Setup";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", Rec."Document Type");
        SalesHeader.SetRange("No.", Rec."Document No.");
        SalesHeader.FindFirst();

        CustomizedVATSetup.Reset();
        CustomizedVATSetup.SetRange("Tax Area Code", "Tax Area Code");
        CustomizedVATSetup.SetRange("Tax Group Code", "Tax Group Code");
        CustomizedVATSetup.SetFilter("From Date", '<=%1', SalesHeader."Posting Date");
        if CustomizedVATSetup.FindFirst() then begin
            "Reverse VAT Percentage" := CustomizedVATSetup."Reverse VAT percentage";
            "Base Percentage" := CustomizedVATSetup."Base Percentage";
            "VAT Calculation Based" := CustomizedVATSetup.Calculation;
            "Fixed Amount VAT" := CustomizedVATSetup."Fixed Amount";
        end;
    end;
}