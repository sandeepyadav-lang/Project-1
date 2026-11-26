page 50208 "Appl. Vendor Ledg. - Update"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = Card;
    ShowFilter = false;
    SourceTable = "Vendor Ledger Entry";
    SourceTableTemporary = true;
    Caption = 'Applied Vendor Ledger Entries - Update';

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
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Caption = 'Vendor No.';
                    Editable = false;
                    ToolTip = 'Specifies the value of the Vendor No. field.';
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
                        ValidateExcessAmountPayment: Codeunit "Validate Excess Amount-Payment";
                    begin
                        ValidateExcessAmountPayment.ValidateExcessAmount(Rec);
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        xVendorLedgerEntry := Rec;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        UpdateVendorLedgerEntries: Codeunit "Update Vendor Ledger Entries";
    begin
        if CloseAction = ACTION::LookupOK then
            UpdateVendorLedgerEntries.RecordChanged(Rec, xVendorLedgerEntry)
    end;

    var
        xVendorLedgerEntry: Record "Vendor Ledger Entry";

    procedure SetRec(VendorLedgerEntry: Record "Vendor Ledger Entry")
    begin
        Rec := VendorLedgerEntry;
        Rec.Insert();
    end;
}