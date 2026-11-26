pageextension 50120 "GeneralLedgerSetup_DAT" extends "General Ledger Setup"
{
    layout
    {
        addafter("Show Amounts")
        {
            field("Currency Conversion Value-USD"; Rec."Currency Conversion Value-USD")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Currency Conversion Value-USD field.';
            }
        }
        // addafter("Payroll Trans. Import Format")
        addafter(Application)
        {
            group(Integration)
            {
                CaptionML = ENU = 'Integration';
                Visible = true;
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Salesperson Code field.';
                }
                field("Booking ID"; Rec."Booking ID")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Booking ID field.';
                }
                field("Voucher No"; Rec."Voucher No")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Voucher No field.';
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Branch Code field.';
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Department Code field.';
                }
                field("Media Code"; Rec."Media Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Media Code field.';
                }
                field("Default Deferral Code"; Rec."Default Deferral Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Default Deferral Code field.';
                }
            }
        }
    }
}