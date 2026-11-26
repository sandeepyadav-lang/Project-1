page 50109 "Receipt Allocation Sub Form"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Receipt Allocation Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Selected; Rec.Selected)
                {
                    Caption = 'Selected';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Selected field.';
                }
                field("Header No."; Rec."Header No.")
                {
                    Caption = 'Header No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Header No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    Caption = 'Allocation Type';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Allocation Type field.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    Editable = false;
                    Caption = 'Customer No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                    Caption = 'Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Due Date"; Rec."Due Date")
                {
                    Editable = false;
                    Caption = 'Due Date';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Due Date field.';
                }
                field("Remaning Amount (LCY)"; Rec."Remaning Amount (LCY)")
                {
                    Caption = 'Remaning Amount (LCY)';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Remaning Amount (LCY) field.';
                }
                field("Apply to Amount (LCY)"; Rec."Apply to Amount (LCY)")
                {
                    Caption = 'Apply to Amount (LCY)';
                    ApplicationArea = All;
                    Editable = IsEditableAmt;
                    ToolTip = 'Specifies the value of the Apply to Amount (LCY) field.';
                }
                field("Customer Posting Group"; Rec."Customer Posting Group")
                {
                    Caption = 'Customer Posting Group';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Customer Posting Group field.';
                }
                field("External Doc. No."; Rec."External Doc. No.")
                {
                    Caption = 'External Doc. No.';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the External Doc. No. field.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
            }
        }
    }
    trigger OnAfterGetCurrRecord()
    begin
        //TotalAmtToApply += "Apply to Amount (LCY)";
        //TotalAmtToApply := CalcTotalApplyToAmt;
        if (Rec."Allocation Type" = "Allocation Type"::"Apply Unallocated") and (Rec."Document Type" = "Document Type"::Payment) then
            IsEditableAmt := true
        else
            IsEditableAmt := false;
    end;

    trigger OnInit()
    begin
        //TotalAmtToApply := 0;
    end;

    trigger OnOpenPage()
    begin
        if (Rec."Allocation Type" = "Allocation Type"::"Apply Unallocated") and (Rec."Document Type" = "Document Type"::Payment) then
            IsEditableAmt := true
        else
            IsEditableAmt := false;
    end;

    local procedure CalcTotalApplyToAmt(): Decimal
    var
        ReceiptAllocationLines: Record "Receipt Allocation Lines";
        LAmtToApply: Decimal;
    begin
        //MESSAGE("Header No.");
        LAmtToApply := 0;
        ReceiptAllocationLines.Reset();
        ReceiptAllocationLines.SetRange("Header No.", Rec."Header No.");
        ReceiptAllocationLines.SetRange("Allocation Type", Rec."Allocation Type");
        if ReceiptAllocationLines.FindSet() then
            repeat
                LAmtToApply += ReceiptAllocationLines."Apply to Amount (LCY)";
            until ReceiptAllocationLines.Next() = 0;
        exit(LAmtToApply);
    end;

    var
        IsEditableAmt: Boolean;
}
