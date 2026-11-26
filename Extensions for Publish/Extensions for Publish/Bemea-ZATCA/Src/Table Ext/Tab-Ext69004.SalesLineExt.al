tableextension 69004 "Sales Line Ext" extends "Sales Line"
{
    fields
    {
        field(69000; "Description 3"; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        field(69001; "ZATCA Tax Exempt. Reason Code"; text[50])
        {
            Caption = 'Tax Exemption Reason Code';
            DataClassification = ToBeClassified;
            TableRelation = "ZATCA ZERO TAX RATE RE";
            ValidateTableRelation = false;
            trigger OnValidate()
            var
                ZatcaTaxZero: Record "ZATCA ZERO TAX RATE RE";
            begin
                TestField("VAT %", 0);
                if ZatcaTaxZero.Get("ZATCA Tax Exempt. Reason Code") then begin
                    "ZATCA Tax Category" := ZatcaTaxZero."Tax Category";
                    "ZATCA Tax Exemption Reason" := ZatcaTaxZero.Description;
                end;
            end;
        }
        field(69003; "ZATCA Tax Exemption Reason"; text[200])
        {
            DataClassification = ToBeClassified;
            Caption = 'Tax Exemption Reason';
        }
        field(69004; "ZATCA Tax Category"; text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Tax Category';
        }
        modify("VAT Prod. Posting Group")
        {
            trigger OnAfterValidate()
            var
                ZATCAZEROTAXRATERE: Record "ZATCA ZERO TAX RATE RE";
                VATProdPostingGroup: Text[21];
            begin
                VATProdPostingGroup := '';
                If Rec."Document Type" = Rec."Document Type"::Invoice then begin
                    VATProdPostingGroup := '@' + Rec."VAT Prod. Posting Group";
                    ZATCAZEROTAXRATERE.Reset();
                    ZATCAZEROTAXRATERE.SetFilter("Tax Category", '%1', VATProdPostingGroup);
                    ZATCAZEROTAXRATERE.SetRange("Default Tax Category", true);
                    if ZATCAZEROTAXRATERE.FindFirst() then begin
                        Rec."ZATCA Tax Exempt. Reason Code" := ZATCAZEROTAXRATERE."Tax Exemption ReasonCode";
                        Rec."ZATCA Tax Exemption Reason" := ZATCAZEROTAXRATERE.Description;
                        Rec."ZATCA Tax Category" := ZATCAZEROTAXRATERE."Tax Category";
                    end else begin
                        Rec."ZATCA Tax Exempt. Reason Code" := '';
                        Rec."ZATCA Tax Exemption Reason" := '';
                        Rec."ZATCA Tax Category" := '';
                    end;
                end;
            end;
        }
    }
}