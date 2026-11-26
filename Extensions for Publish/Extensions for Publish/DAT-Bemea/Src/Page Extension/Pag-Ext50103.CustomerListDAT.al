pageextension 50103 "CustomerList_DAT" extends "Customer List"
{
    layout
    {
        moveafter("No."; "Name 2")
        addafter("Name 2")
        {
            field(Address; Rec.Address)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the customer''s address. This address will appear on all sales documents for the customer.';
            }
            field(City; Rec.City)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the customer''s city.';
            }
        }
        moveafter("Country/Region Code"; "Post Code")
        moveafter("Post Code"; "Phone No.")
        addafter("Currency Code")
        {
            field("E-Mail"; Rec."E-Mail")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the customer''s email address.';
            }
        }
        addafter(Blocked)
        {
            field("Tax Area Code"; Rec."Tax Area Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the tax area that is used to calculate and post sales tax.';
            }
        }
        moveafter("Tax Area Code"; "VAT Bus. Posting Group")
        addlast(Control1)
        {
            field(CalcAvailableCreditUI; Rec.CalcAvailableCreditUI())
            {
                ApplicationArea = Suite;
                Caption = 'Available Credit (LCY)';
                ToolTip = 'Specifies a customer''s available credit. If the available credit is 0 and the customer''s credit limit is also 0, then the customer has unlimited credit because no credit limit has been defined.';
            }
        }
    }
    actions
    {
        modify(Statement)
        {
            Visible = false;
        }
        addafter(Statement)
        {
            action(CustomerStatement)
            {
                Caption = 'Customer Statement';
                ApplicationArea = all;
                Image = Report;
                ToolTip = 'Executes the Customer Statement action.';
                trigger OnAction()
                var
                    Customer: Record Customer;
                begin
                    Customer.Reset();
                    Customer.SetRange("No.", Rec."No.");
                    if Customer.FindSet() then
                        Report.RunModal(Report::Statement, true, false, Customer)
                end;
            }
        }

        addafter(Reports)
        {
            action("Statement DAT - PDF")
            {
                Caption = 'Statement - PDF';
                ApplicationArea = All;
                Image = SalesTaxStatement;
                RunObject = report "Statement_DAT - PDF";
            }
            action("Statement DAT - Excel")
            {
                Caption = 'Statement - Excel';
                ApplicationArea = All;
                Image = SalesTaxStatement;
                RunObject = report "Statement_DAT - Excel";
            }

        }
        addafter(CustomerLedgerEntries)
        {
            action("Customer Ledger Entries")
            {
                Caption = 'Customer Ledger Entries';
                ApplicationArea = All;
                Image = LedgerEntries;
                RunObject = page "Customer Ledger Entries";
            }
        }

        addafter(Statement_Promoted)
        {
            actionref("Statement DAT - PDF_Promoted"; "Statement DAT - PDF")
            {
            }
            actionref("Statement DAT - Excel_Promoted"; "Statement DAT - Excel")
            {
            }
        }
        addafter(CustomerLedgerEntries_Promoted)
        {
            actionref("Customer Ledger Entries_Promoted"; "Customer Ledger Entries")
            {
            }
        }
    }
}