pageextension 50108 "ItemCard_DAT" extends "Item Card"
{
    layout
    {
        modify(GTIN)
        {
            Visible = false;
        }
        modify("Service Item Group")
        {
            Visible = false;
        }
        modify("Automatic Ext. Texts")
        {
            Visible = false;
        }
        moveafter("Automatic Ext. Texts"; "Tax Group Code")
        addafter("Tax Group Code")
        {
            field("Minimum Profit"; Rec."Minimum Profit")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Minimum Profit field.';
            }
            field("Maximum Profit"; Rec."Maximum Profit")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Maximum Profit field.';
            }
        }
        modify("Standard Cost")
        {
            Visible = false;
        }
        modify("Indirect Cost %")
        {
            Visible = false;
        }
        modify("Cost is Adjusted")
        {
            Visible = false;
        }
        modify("Cost is Posted to G/L")
        {
            Visible = false;
        }
        addafter("Inventory Posting Group")
        {
            group(Accrual)
            {
                CaptionML = ENU = 'Accrual';
                field("GL Account No."; Rec."GL Account No.")
                {
                    CaptionML = ENU = 'Expenses A/c';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the GL Account No. field.';
                }
                field("Deferred GL Account No."; Rec."Deferred GL Account No.")
                {
                    CaptionML = ENU = 'Exp. Accrual A/c';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Deferred GL Account No. field.';
                }
                field("Tax GL Account No."; Rec."Tax GL Account No.")
                {
                    CaptionML = ENU = 'Tax A/c';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Tax GL Account No. field.';
                }
                field("Deferred Tax GL Account No."; Rec."Deferred Tax GL Account No.")
                {
                    CaptionML = ENU = 'Tax. Accrual A/c';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Deferred Tax GL Account No. field.';
                }
            }
        }
        //VG [Customer want same as chestertons]
        addafter(Description)
        {
            field("Arabic Description"; Rec."Arabic Description")
            {
                ApplicationArea = All;
            }
        }
        //VG [Customer want same as chestertons]
        modify(ForeignTrade)
        {
            Visible = false;
        }
        modify("Prices & Sales")
        {
            Visible = false;
        }
        modify(CalcUnitPriceExclVAT)
        {
            Visible = false;
        }
        modify("Price Includes VAT")
        {
            Visible = false;
        }
        modify("Allow Invoice Disc.")
        {
            Visible = false;
        }
        modify("Item Disc. Group")
        {
            Visible = false;
        }
        modify(Replenishment)
        {
            Visible = false;
        }
        modify(Replenishment_Production)
        {
            Enabled = false;
        }
        modify(Planning)
        {
            Visible = false;
        }
        modify(LotForLotParameters)
        {
            Visible = false;
        }
        modify(ReorderPointParameters)
        {
            Visible = false;
        }
        modify(Control64)
        {
            Visible = false;
        }
        modify(OrderModifiers)
        {
            Visible = false;
        }
        modify(ItemTracking)
        {
            Visible = false;
        }
        modify(Warehouse)
        {
            Visible = false;
        }
        modify("Tax Group Code")
        {
            ApplicationArea = All;
        }
    }
}