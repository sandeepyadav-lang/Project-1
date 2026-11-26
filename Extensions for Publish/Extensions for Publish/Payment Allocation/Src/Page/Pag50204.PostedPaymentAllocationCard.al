page 50204 "Posted Payment Allocation Card"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "Payment Allocation Header";
    SourceTableView = WHERE(Posted = CONST(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.';

                    trigger OnAssistEdit()
                    begin
                        IF Rec.AssistEdit(xRec) THEN
                            CurrPage.Update();
                    end;
                }
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Allocation Type field.';

                    trigger OnValidate()
                    begin
                        IF Rec."Allocation Type" = "Payment Allocation Type"::"Apply Unallocated" THEN BEGIN
                            IsApplyUnAllocation := FALSE;
                            VisibleSubForm := TRUE;
                        END ELSE BEGIN
                            IsApplyUnAllocation := TRUE;
                            VisibleSubForm := FALSE;
                        END;
                    end;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Vendor Code"; Rec."Vendor Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Code field.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Vendor Name field.';
                }
                field("External Doc. No."; Rec."External Doc. No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the External Doc. No. field.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Comment field.';
                }
                field("Bal. A/C Type"; Rec."Bal. A/C Type")
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bal. A/C Type field.';
                }
                field("Bal. A/C No."; Rec."Bal. A/C No.")
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Bal. A/C No. field.';
                }
                field("Cheque No."; Rec."Cheque No.")
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cheque No. field.';
                }
                field("Cheque Date"; Rec."Cheque Date")
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cheque Date field.';
                }
                field(Amount; Rec.Amount)
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Editable = IsApplyUnAllocation;
                    Enabled = IsApplyUnAllocation;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Currency Factor field.';
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount (LCY) field.';
                }
                field("Apply To Amt. - Unallocation"; Rec."Apply To Amt. - Unallocation")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Apply To Amt. - Unallocation field.';
                }
                field("Apply To Amt. - Application"; Rec."Apply To Amt. - Application")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Apply To Amt. - Application field.';
                }
            }
            part("Unallocation Payment - Sub Form"; "Payment Allocation Sub Form")
            {
                Caption = 'Unallocation Payment - Sub Form';
                ApplicationArea = All;
                SubPageLink = "Header No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                SubPageView = WHERE("Document Type" = FILTER(Payment));
                UpdatePropagation = Both;
                Visible = VisibleSubForm;
            }
            part("Application Details - Sub Form"; "Payment Allocation Sub Form")
            {
                Caption = 'Application Details - Sub Form';
                ApplicationArea = All;
                SubPageLink = "Header No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                SubPageView = WHERE("Document Type" = FILTER(Invoice));
                UpdatePropagation = Both;
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("&Navigate")
            {
                ApplicationArea = Basic, Suite;
                Caption = '&Navigate';
                Image = Navigate;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Find all entries and documents that exist for the document number and posting date on the selected entry or document.';
                Visible = true;

                trigger OnAction()
                begin
                    Rec.Navigate();
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF Rec."Allocation Type" = "Payment Allocation Type"::"Apply Unallocated" THEN BEGIN
            IsApplyUnAllocation := FALSE;
            VisibleSubForm := TRUE;
        END ELSE BEGIN
            IsApplyUnAllocation := TRUE;
            VisibleSubForm := FALSE;
        END;
    end;

    trigger OnOpenPage()
    begin
        IF Rec."Allocation Type" = "Payment Allocation Type"::"Apply Unallocated" THEN BEGIN
            IsApplyUnAllocation := FALSE;
            VisibleSubForm := TRUE;
        END ELSE BEGIN
            IsApplyUnAllocation := TRUE;
            VisibleSubForm := FALSE;
        END;
    end;

    var
        IsApplyUnAllocation: Boolean;
        VisibleSubForm: Boolean;
}