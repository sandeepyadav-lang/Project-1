page 50202 "Payment Allocation Sub Form"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Payment Allocation Lines";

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
                field("Vendor No."; Rec."Vendor No.")
                {
                    Editable = false;
                    Caption = 'Vendor No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor No. field.';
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
                field("Vendor Posting Group"; Rec."Vendor Posting Group")
                {
                    Caption = 'Vendor Posting Group';
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Vendor Posting Group field.';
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
        if (Rec."Allocation Type" = "Payment Allocation Type"::"Apply Unallocated") and (Rec."Document Type" = Rec."Document Type"::Payment) then
            IsEditableAmt := true
        else
            IsEditableAmt := false;
    end;

    trigger OnOpenPage()
    begin
        if (Rec."Allocation Type" = "Payment Allocation Type"::"Apply Unallocated") and (Rec."Document Type" = Rec."Document Type"::Payment) then
            IsEditableAmt := true
        else
            IsEditableAmt := false;
    end;

    local procedure CalcTotalApplyToAmt(): Decimal
    var
        PaymentAllocationLines: Record "Payment Allocation Lines";
        LAmtToApply: Decimal;
    begin
        LAmtToApply := 0;
        PaymentAllocationLines.Reset();
        PaymentAllocationLines.SetRange("Header No.", Rec."Header No.");
        PaymentAllocationLines.SetRange("Allocation Type", Rec."Allocation Type");
        if PaymentAllocationLines.FindSet() then
            repeat
                LAmtToApply += PaymentAllocationLines."Apply to Amount (LCY)";
            until PaymentAllocationLines.Next() = 0;
        exit(LAmtToApply);
    end;

    var
        IsEditableAmt: Boolean;
}
