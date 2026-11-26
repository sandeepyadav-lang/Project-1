tableextension 50131 "FinanceCueExt_DAT" extends "Finance Cue"
{
    fields
    {
        field(50000; "Staging Records - Error"; Integer)
        {
            Caption = 'Staging Records - Error';
            Description = 'BEGNIYAZ';
            FieldClass = FlowField;
            CalcFormula = Count("Staging Table" WHERE(Sucess = FILTER(False), ErrorDesc = FILTER(<> '')));
        }
        field(50001; "Open Vouchers"; Integer)
        {
            Caption = 'Open Vouchers';
            Description = 'BEGNIYAZ';
            FieldClass = FlowField;
            CalcFormula = Count("Purchase Line - Staging" WHERE("Amt. Deferred Not Invoiced" = FILTER('<> 0')));
        }
        field(50002; "Closed Vouchers"; Integer)
        {
            Caption = 'Closed Vouchers';
            Description = 'BEGNIYAZ';
            FieldClass = FlowField;
            CalcFormula = Count("Purchase Line - Staging" WHERE("Amt. Deferred Not Invoiced" = FILTER(0)));
        }
        field(50003; "Staging Records -Not Processed"; Integer)
        {
            Caption = 'Staging Records -Not Processed';
            Description = 'BEGNIYAZ';
            FieldClass = FlowField;
            CalcFormula = Count("Staging Table" WHERE(Sucess = FILTER(False)));
        }
        // DD- Techno Heavan Customization - START
        field(50004; "Stag. Tech. Heav. Rec. - Error"; Integer)
        {
            Caption = 'Staging Techno Heaven Records - Error';
            FieldClass = FlowField;
            CalcFormula = Count("Staging Techno Heaven" WHERE(Sucess = FILTER(False), ErrorDesc = FILTER(<> '')));
        }
        field(50005; "Stag. Tech. Heav.-NotProcessed"; Integer)
        {
            Caption = 'Staging Techno Heaven Records - Not Processed';
            FieldClass = FlowField;
            CalcFormula = Count("Staging Techno Heaven" WHERE(Sucess = FILTER(False)));
        }
        // DD- Techno Heavan Customization - END
    }
}