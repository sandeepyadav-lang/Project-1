page 50108 "Receipt Allocation Card"
{
    ApplicationArea = All;
    LinksAllowed = false;
    PageType = Card;
    PopulateAllFields = false;
    RefreshOnActivate = true;
    SourceTable = "Receipt Allocation Header";
    SourceTableView = WHERE(Posted = CONST(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Allocation Type"; Rec."Allocation Type")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Allocation Type field.';

                    trigger OnValidate()
                    begin
                        IF Rec."Allocation Type" = "Allocation Type"::"Apply Unallocated" THEN BEGIN
                            IsApplyUnAllocation := FALSE;
                            VisibleSubForm := TRUE;
                        END ELSE BEGIN
                            IsApplyUnAllocation := TRUE;
                            VisibleSubForm := FALSE;
                        END;
                    end;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the No. field.';

                    trigger OnAssistEdit()
                    begin
                        IF Rec.AssistEdit(xRec) THEN
                            CurrPage.Update();
                    end;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Customer Code"; Rec."Customer Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Code field.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Customer Name field.';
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
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Apply To Amt. - Unallocation field.';
                }
                field("Apply To Amt. - Application"; Rec."Apply To Amt. - Application")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Apply To Amt. - Application field.';
                }
            }
            part("Unallocation Receipt - Sub Form"; "Receipt Allocation Sub Form")
            {
                Caption = 'Unallocation Receipt - Sub Form';
                SubPageLink = "Header No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                SubPageView = WHERE("Document Type" = FILTER(Payment));
                UpdatePropagation = Both;
                ApplicationArea = All;
                Visible = VisibleSubForm;
            }
            part("Application Details - Sub Form"; "Receipt Allocation Sub Form")
            {
                Caption = 'Application Details - Sub Form';
                SubPageLink = "Header No." = FIELD("No."),
                              "Allocation Type" = FIELD("Allocation Type");
                SubPageView = WHERE("Document Type" = FILTER(Invoice));
                ApplicationArea = All;
                UpdatePropagation = SubPart;
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Import Allocation Details")
            {
                Image = ImportExcel;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Executes the Import Allocation Details action.';

                trigger OnAction()
                begin
                    //IF "Allocation Type" = "Allocation Type"::"Allocation Receipts" THEN
                    Rec.ImportAllocationReceipts();
                    //ELSE
                    //ImportUnallocationReceipts;

                    CurrPage.Update();
                end;
            }
            action("Generate Unallocation Receipts")
            {
                Image = CreateDocument;
                Promoted = true;
                ApplicationArea = All;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                ToolTip = 'Executes the Generate Unallocation Receipts action.';

                trigger OnAction()
                var
                    ReceiptAllocationManagement: Codeunit "Receipt Allocation Management";
                begin
                    IF NOT CONFIRM('Are you sure want to Generate Unallocation Receipts') THEN
                        EXIT;
                    Rec.GenerateUnallocationReceipts();

                    MESSAGE('Generated Unallocation receipts');
                    CurrPage.Update();
                end;
            }
            action(Post)
            {
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                PromotedIsBig = true;
                PromotedOnly = true;
                ShortCutKey = 'F9';
                ToolTip = 'Executes the Post action.';

                trigger OnAction()
                var
                    ReceiptAllocationManagement: Codeunit "Receipt Allocation Management";
                begin
                    IF NOT CONFIRM('Are you sure want to Post') THEN
                        EXIT;

                    ReceiptAllocationManagement.Run(Rec);
                    CurrPage.Close();
                    MESSAGE('Posted');
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        IF Rec."Allocation Type" = "Allocation Type"::"Apply Unallocated" THEN BEGIN
            IsApplyUnAllocation := FALSE;
            VisibleSubForm := TRUE;
        END ELSE BEGIN
            IsApplyUnAllocation := TRUE;
            VisibleSubForm := FALSE;
        END;
    end;

    trigger OnOpenPage()
    begin
        IF Rec."Allocation Type" = "Allocation Type"::" " THEN
            Rec."Allocation Type" := "Allocation Type"::"Allocation Receipts";

        IF Rec."Allocation Type" = "Allocation Type"::"Apply Unallocated" THEN BEGIN
            IsApplyUnAllocation := FALSE;
            VisibleSubForm := TRUE;
        END ELSE BEGIN
            IsApplyUnAllocation := TRUE;
            VisibleSubForm := FALSE;
        END;
    end;

    var
        // [InDataSet]
        IsApplyUnAllocation: Boolean;
        // [InDataSet]
        VisibleSubForm: Boolean;
}