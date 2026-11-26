page 50206 "Appl. Cust. Ledg. - Update"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    ShowFilter = false;
    SourceTable = "Cust. Ledger Entry";
    SourceTableTemporary = true;
    Caption = 'Applied Cust. Ledger Entries - Update';

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                    Caption = 'Customer No.';
                    Editable = false;
                    ToolTip = 'Specifies the value of the Customer No. field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Caption = 'Posting Date';
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Excess Amount"; Rec."Excess Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Excess Amount';
                    Editable = true;
                    ToolTip = 'Specifies the value of the Excess Amount field.';
                    trigger OnValidate()
                    var
                        ValidateExcessAmountReceipt: Codeunit "Validate Excess Amount-Receipt";
                    begin
                        ValidateExcessAmountReceipt.ValidateExcessAmount(Rec);
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        xCustLedgerEntry := Rec;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        UpdateCustLedgerEntries: Codeunit "Update Cust. Ledger Entries";
    begin
        if CloseAction = ACTION::LookupOK then
            UpdateCustLedgerEntries.RecordChanged(Rec, xCustLedgerEntry)
    end;

    var
        xCustLedgerEntry: Record "Cust. Ledger Entry";

    procedure SetRec(CustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        Rec := CustLedgerEntry;
        Rec.Insert();
    end;
}