page 50128 "Purchase Line - Staging"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "Purchase Line - Staging";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document Type"; Rec."Document Type")
                {
                    Caption = 'Document Type';
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    Caption = 'Buy-from Vendor No.';
                    ToolTip = 'Specifies the value of the Buy-from Vendor No. field.';
                }
                field("Document No."; Rec."Document No.")
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Line No."; Rec."Line No.")
                {
                    Caption = 'Line No.';
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field(Type; Rec.Type)
                {
                    Caption = 'Type';
                    ToolTip = 'Specifies the line type.';
                }
                field("No."; Rec."No.")
                {
                    Caption = 'No.';
                    ToolTip = 'Specifies the number of a general ledger account, item, additional cost, or fixed asset, depending on what you selected in the Type field.';
                }
                field(Reversed; Rec.Reversed)
                {
                    Caption = 'Reversed';
                    ToolTip = 'Specifies the value of the Reversed field.', Comment = '%';
                }
                field("Location Code"; Rec."Location Code")
                {
                    Caption = 'Location Code';
                    ToolTip = 'Specifies a code for the location where you want the items to be placed when they are received.';
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Caption = 'Posting Group';
                    ToolTip = 'Specifies the value of the Posting Group field.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    Caption = 'Expected Receipt Date';
                    ToolTip = 'Specifies the date you expect the items to be available in your warehouse. If you leave the field blank, it will be calculated as follows: Planned Receipt Date + Safety Lead Time + Inbound Warehouse Handling Time = Expected Receipt Date.';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    ToolTip = 'Specifies a description of the entry of the product to be purchased. To add a non-transactional text line, fill in the Description field only.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    Caption = 'Description 2';
                    ToolTip = 'Specifies the value of the Description 2 field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ToolTip = 'Specifies the unit of measure.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ToolTip = 'Specifies the number of units of the item specified on the line.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Caption = 'Outstanding Quantity';
                    ToolTip = 'Specifies the value of the Outstanding Quantity field.';
                }
                field("Qty. to Invoice"; Rec."Qty. to Invoice")
                {
                    Caption = 'Qty. to Invoice';
                    ToolTip = 'Specifies the quantity that remains to be invoiced. It is calculated as Quantity - Qty. Invoiced.';
                }
                field("Qty. to Receive"; Rec."Qty. to Receive")
                {
                    Caption = 'Qty. to Receive';
                    ToolTip = 'Specifies the quantity of items that remains to be received.';
                }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    Caption = 'Direct Unit Cost';
                    ToolTip = 'Specifies the cost of one unit of the selected item or resource.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Caption = 'Unit Cost (LCY)';
                    ToolTip = 'Specifies the unit cost of the item on the line.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    Caption = 'VAT %';
                    ToolTip = 'Specifies the value of the VAT % field.';
                }
                field("Line Discount %"; Rec."Line Discount %")
                {
                    Caption = 'Line Discount %';
                    ToolTip = 'Specifies the discount percentage that is granted for the item on the line.';
                }
                field("Line Discount Amount"; Rec."Line Discount Amount")
                {
                    Caption = 'Line Discount Amount';
                    ToolTip = 'Specifies the discount amount that is granted for the item on the line.';
                }
                field(Amount; Rec.Amount)
                {
                    Caption = 'Amount';
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Caption = 'Amount Including VAT';
                    ToolTip = 'Specifies the value of the Amount Including VAT field.';
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    Caption = 'Unit Price (LCY)';
                    ToolTip = 'Specifies the price, in LCY, for one unit of the item.';
                }
                field("Allow Invoice Disc."; Rec."Allow Invoice Disc.")
                {
                    Caption = 'Allow Invoice Disc.';
                    ToolTip = 'Specifies the value of the Allow Invoice Disc. field.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    Caption = 'Gross Weight';
                    ToolTip = 'Specifies the value of the Gross Weight field.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    Caption = 'Net Weight';
                    ToolTip = 'Specifies the value of the Net Weight field.';
                }
                field("Units per Parcel"; Rec."Units per Parcel")
                {
                    Caption = 'Units per Parcel';
                    ToolTip = 'Specifies the value of the Units per Parcel field.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    Caption = 'Unit Volume';
                    ToolTip = 'Specifies the value of the Unit Volume field.';
                }
                field("Appl.-to Item Entry"; Rec."Appl.-to Item Entry")
                {
                    Caption = 'Appl.-to Item Entry';
                    ToolTip = 'Specifies the number of the item ledger entry that the document or journal line is applied -to.';
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'Shortcut Dimension 1 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 1, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'Shortcut Dimension 2 Code';
                    ToolTip = 'Specifies the code for Shortcut Dimension 2, which is one of two global dimension codes that you set up in the General Ledger Setup window.';
                }
                field("Job No."; Rec."Job No.")
                {
                    Caption = 'Job No.';
                    ToolTip = 'Specifies the value of the Job No. field.';
                }
                field("Indirect Cost %"; Rec."Indirect Cost %")
                {
                    Caption = 'Indirect Cost %';
                    ToolTip = 'Specifies the percentage of the item''s last purchase cost that includes indirect costs, such as freight that is associated with the purchase of the item.';
                }
                field("Recalculate Invoice Disc."; Rec."Recalculate Invoice Disc.")
                {
                    Caption = 'Recalculate Invoice Disc.';
                    ToolTip = 'Specifies the value of the Recalculate Invoice Disc. field.';
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    Caption = 'Outstanding Amount';
                    ToolTip = 'Specifies the value of the Outstanding Amount field.';
                }
                field("Qty. Rcd. Not Invoiced"; Rec."Qty. Rcd. Not Invoiced")
                {
                    Caption = 'Qty. Rcd. Not Invoiced';
                    ToolTip = 'Specifies the value of the Qty. Rcd. Not Invoiced field.';
                }
                field("Amt. Rcd. Not Invoiced"; Rec."Amt. Rcd. Not Invoiced")
                {
                    Caption = 'Amt. Rcd. Not Invoiced';
                    ToolTip = 'Specifies the value of the Amt. Rcd. Not Invoiced field.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    Caption = 'Quantity Received';
                    ToolTip = 'Specifies how many units of the item on the line have been posted as received.';
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    Caption = 'Quantity Invoiced';
                    ToolTip = 'Specifies how many units of the item on the line have been posted as invoiced.';
                }
                field("Receipt No."; Rec."Receipt No.")
                {
                    Caption = 'Receipt No.';
                    ToolTip = 'Specifies the value of the Receipt No. field.';
                }
                field("Receipt Line No."; Rec."Receipt Line No.")
                {
                    Caption = 'Receipt Line No.';
                    ToolTip = 'Specifies the value of the Receipt Line No. field.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    Caption = 'Profit %';
                    ToolTip = 'Specifies the value of the Profit % field.';
                }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    Caption = 'Pay-to Vendor No.';
                    ToolTip = 'Specifies the value of the Pay-to Vendor No. field.';
                }
                field("Inv. Discount Amount"; Rec."Inv. Discount Amount")
                {
                    Caption = 'Inv. Discount Amount';
                    ToolTip = 'Specifies the value of the Inv. Discount Amount field.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    Caption = 'Vendor Item No.';
                    ToolTip = 'Specifies the value of the Vendor Item No. field.';
                }
                field("Sales Order No."; Rec."Sales Order No.")
                {
                    Caption = 'Sales Order No.';
                    ToolTip = 'Specifies the value of the Sales Order No. field.';
                }
                field("Sales Order Line No."; Rec."Sales Order Line No.")
                {
                    Caption = 'Sales Order Line No.';
                    ToolTip = 'Specifies the value of the Sales Order Line No. field.';
                }
                field("Drop Shipment"; Rec."Drop Shipment")
                {
                    Caption = 'Drop Shipment';
                    ToolTip = 'Specifies the value of the Drop Shipment field.';
                }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Caption = 'Gen. Bus. Posting Group';
                    ToolTip = 'Specifies the value of the Gen. Bus. Posting Group field.';
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    Caption = 'Gen. Prod. Posting Group';
                    ToolTip = 'Specifies the value of the Gen. Prod. Posting Group field.';
                }
                field("VAT Calculation Type"; Rec."VAT Calculation Type")
                {
                    Caption = 'VAT Calculation Type';
                    ToolTip = 'Specifies the value of the VAT Calculation Type field.';
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Caption = 'Transaction Type';
                    ToolTip = 'Specifies the value of the Transaction Type field.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    Caption = 'Transport Method';
                    ToolTip = 'Specifies the value of the Transport Method field.';
                }
                field("Attached to Line No."; Rec."Attached to Line No.")
                {
                    Caption = 'Attached to Line No.';
                    ToolTip = 'Specifies the value of the Attached to Line No. field.';
                }
                field("Entry Point"; Rec."Entry Point")
                {
                    Caption = 'Entry Point';
                    ToolTip = 'Specifies the value of the Entry Point field.';
                }
                field("Area"; Rec."Area")
                {
                    Caption = 'Area';
                    ToolTip = 'Specifies the value of the  field.';
                }
                field("Transaction Specification"; Rec."Transaction Specification")
                {
                    Caption = 'Transaction Specification';
                    ToolTip = 'Specifies the value of the Transaction Specification field.';
                }
                field("Tax Area Code"; Rec."Tax Area Code")
                {
                    Caption = 'Tax Area Code';
                    ToolTip = 'Specifies the value of the Tax Area Code field.';
                }
                field("Tax Liable"; Rec."Tax Liable")
                {
                    Caption = 'Tax Liable';
                    ToolTip = 'Specifies the value of the Tax Liable field.';
                }
                field("Tax Group Code"; Rec."Tax Group Code")
                {
                    Caption = 'Tax Group Code';
                    ToolTip = 'Specifies the value of the Tax Group Code field.';
                }
                field("Use Tax"; Rec."Use Tax")
                {
                    Caption = 'Use Tax';
                    ToolTip = 'Specifies the value of the Use Tax field.';
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                    ToolTip = 'Specifies the value of the VAT Bus. Posting Group field.';
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                    ToolTip = 'Specifies the VAT product posting group. Links business transactions made for the item, resource, or G/L account with the general ledger, to account for VAT amounts resulting from trade with that record.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Caption = 'Currency Code';
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                    Caption = 'Outstanding Amount (LCY)';
                    ToolTip = 'Specifies the value of the Outstanding Amount (LCY) field.';
                }
                field("Amt. Rcd. Not Invoiced (LCY)"; Rec."Amt. Rcd. Not Invoiced (LCY)")
                {
                    Caption = 'Amt. Rcd. Not Invoiced (LCY)';
                    ToolTip = 'Specifies the value of the Amt. Rcd. Not Invoiced (LCY) field.';
                }
                field("Reserved Quantity"; Rec."Reserved Quantity")
                {
                    Caption = 'Reserved Quantity';
                    ToolTip = 'Specifies the value of the Reserved Quantity field.';
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    Caption = 'Blanket Order No.';
                    ToolTip = 'Specifies the number of the blanket order that the record originates from.';
                }
                field("Blanket Order Line No."; Rec."Blanket Order Line No.")
                {
                    Caption = 'Blanket Order Line No.';
                    ToolTip = 'Specifies the number of the blanket order line that the record originates from.';
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    Caption = 'VAT Base Amount';
                    ToolTip = 'Specifies the value of the VAT Base Amount field.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                    ToolTip = 'Specifies the value of the Unit Cost field.';
                }
                field("System-Created Entry"; Rec."System-Created Entry")
                {
                    Caption = 'System-Created Entry';
                    ToolTip = 'Specifies the value of the System-Created Entry field.';
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    Caption = 'Line Amount';
                    ToolTip = 'Specifies the net amount, excluding any invoice discount amount, that must be paid for products on the line.';
                }
                field("VAT Difference"; Rec."VAT Difference")
                {
                    Caption = 'VAT Difference';
                    ToolTip = 'Specifies the value of the VAT Difference field.';
                }
                field("Inv. Disc. Amount to Invoice"; Rec."Inv. Disc. Amount to Invoice")
                {
                    Caption = 'Inv. Disc. Amount to Invoice';
                    ToolTip = 'Specifies the actual invoice discount amount that will be posted for the line on the invoice.';
                }
                field("VAT Identifier"; Rec."VAT Identifier")
                {
                    Caption = 'VAT Identifier';
                    ToolTip = 'Specifies the value of the VAT Identifier field.';
                }
                field("IC Partner Ref. Type"; Rec."IC Partner Ref. Type")
                {
                    Caption = 'IC Partner Ref. Type';
                    ToolTip = 'Specifies the value of the IC Partner Ref. Type field.';
                }
                field("IC Partner Reference"; Rec."IC Partner Reference")
                {
                    Caption = 'IC Partner Reference';
                    ToolTip = 'Specifies the value of the IC Partner Reference field.';
                }
                field("Prepayment %"; Rec."Prepayment %")
                {
                    Caption = 'Prepayment %';
                    ToolTip = 'Specifies the value of the Prepayment % field.';
                }
                field("Prepmt. Line Amount"; Rec."Prepmt. Line Amount")
                {
                    Caption = 'Prepmt. Line Amount';
                    ToolTip = 'Specifies the value of the Prepmt. Line Amount field.';
                }
                field("Prepmt. Amt. Inv."; Rec."Prepmt. Amt. Inv.")
                {
                    Caption = 'Prepmt. Amt. Inv.';
                    ToolTip = 'Specifies the value of the Prepmt. Amt. Inv. field.';
                }
                field("Prepmt. Amt. Incl. VAT"; Rec."Prepmt. Amt. Incl. VAT")
                {
                    Caption = 'Prepmt. Amt. Incl. VAT';
                    ToolTip = 'Specifies the value of the Prepmt. Amt. Incl. VAT field.';
                }
                field("Prepayment Amount"; Rec."Prepayment Amount")
                {
                    Caption = 'Prepayment Amount';
                    ToolTip = 'Specifies the value of the Prepayment Amount field.';
                }
                field("Prepmt. VAT Base Amt."; Rec."Prepmt. VAT Base Amt.")
                {
                    Caption = 'Prepmt. VAT Base Amt.';
                    ToolTip = 'Specifies the value of the Prepmt. VAT Base Amt. field.';
                }
                field("Prepayment VAT %"; Rec."Prepayment VAT %")
                {
                    Caption = 'Prepayment VAT %';
                    ToolTip = 'Specifies the value of the Prepayment VAT % field.';
                }
                field("Prepmt. VAT Calc. Type"; Rec."Prepmt. VAT Calc. Type")
                {
                    Caption = 'Prepmt. VAT Calc. Type';
                    ToolTip = 'Specifies the value of the Prepmt. VAT Calc. Type field.';
                }
                field("Prepayment VAT Identifier"; Rec."Prepayment VAT Identifier")
                {
                    Caption = 'Prepayment VAT Identifier';
                    ToolTip = 'Specifies the value of the Prepayment VAT Identifier field.';
                }
                field("Prepayment Tax Area Code"; Rec."Prepayment Tax Area Code")
                {
                    Caption = 'Prepayment Tax Area Code';
                    ToolTip = 'Specifies the value of the Prepayment Tax Area Code field.';
                }
                field("Prepayment Tax Liable"; Rec."Prepayment Tax Liable")
                {
                    Caption = 'Prepayment Tax Liable';
                    ToolTip = 'Specifies the value of the Prepayment Tax Liable field.';
                }
                field("Prepayment Tax Group Code"; Rec."Prepayment Tax Group Code")
                {
                    Caption = 'Prepayment Tax Group Code';
                    ToolTip = 'Specifies the value of the Prepayment Tax Group Code field.';
                }
                field("Prepmt Amt to Deduct"; Rec."Prepmt Amt to Deduct")
                {
                    Caption = 'Prepmt Amt to Deduct';
                    ToolTip = 'Specifies the value of the Prepmt Amt to Deduct field.';
                }
                field("Prepmt Amt Deducted"; Rec."Prepmt Amt Deducted")
                {
                    Caption = 'Prepmt Amt Deducted';
                    ToolTip = 'Specifies the value of the Prepmt Amt Deducted field.';
                }
                field("Prepayment Line"; Rec."Prepayment Line")
                {
                    Caption = 'Prepayment Line';
                    ToolTip = 'Specifies the value of the Prepayment Line field.';
                }
                field("Prepmt. Amount Inv. Incl. VAT"; Rec."Prepmt. Amount Inv. Incl. VAT")
                {
                    Caption = 'Prepmt. Amount Inv. Incl. VAT';
                    ToolTip = 'Specifies the value of the Prepmt. Amount Inv. Incl. VAT field.';
                }
                field("Prepmt. Amount Inv. (LCY)"; Rec."Prepmt. Amount Inv. (LCY)")
                {
                    Caption = 'Prepmt. Amount Inv. (LCY)';
                    ToolTip = 'Specifies the value of the Prepmt. Amount Inv. (LCY) field.';
                }
                field("IC Partner Code"; Rec."IC Partner Code")
                {
                    Caption = 'IC Partner Code';
                    ToolTip = 'Specifies the value of the IC Partner Code field.';
                }
                field("Prepmt. VAT Amount Inv. (LCY)"; Rec."Prepmt. VAT Amount Inv. (LCY)")
                {
                    Caption = 'Prepmt. VAT Amount Inv. (LCY)';
                    ToolTip = 'Specifies the value of the Prepmt. VAT Amount Inv. (LCY) field.';
                }
                field("Prepayment VAT Difference"; Rec."Prepayment VAT Difference")
                {
                    Caption = 'Prepayment VAT Difference';
                    ToolTip = 'Specifies the value of the Prepayment VAT Difference field.';
                }
                field("Prepmt VAT Diff. to Deduct"; Rec."Prepmt VAT Diff. to Deduct")
                {
                    Caption = 'Prepmt VAT Diff. to Deduct';
                    ToolTip = 'Specifies the value of the Prepmt VAT Diff. to Deduct field.';
                }
                field("Prepmt VAT Diff. Deducted"; Rec."Prepmt VAT Diff. Deducted")
                {
                    Caption = 'Prepmt VAT Diff. Deducted';
                    ToolTip = 'Specifies the value of the Prepmt VAT Diff. Deducted field.';
                }
                field("Outstanding Amt. Ex. VAT (LCY)"; Rec."Outstanding Amt. Ex. VAT (LCY)")
                {
                    Caption = 'Outstanding Amt. Ex. VAT (LCY)';
                    ToolTip = 'Specifies the value of the Outstanding Amt. Ex. VAT (LCY) field.';
                }
                field("A. Rcd. Not Inv. Ex. VAT (LCY)"; Rec."A. Rcd. Not Inv. Ex. VAT (LCY)")
                {
                    Caption = 'A. Rcd. Not Inv. Ex. VAT (LCY)';
                    ToolTip = 'Specifies the value of the A. Rcd. Not Inv. Ex. VAT (LCY) field.';
                }
                field("Dimension Set ID"; Rec."Dimension Set ID")
                {
                    Caption = 'Dimension Set ID';
                    ToolTip = 'Specifies the value of the Dimension Set ID field.';
                }
                field("Job Task No."; Rec."Job Task No.")
                {
                    Caption = 'Job Task No.';
                    ToolTip = 'Specifies the value of the Job Task No. field.';
                }
                field("Job Line Type"; Rec."Job Line Type")
                {
                    Caption = 'Job Line Type';
                    ToolTip = 'Specifies the value of the Job Line Type field.';
                }
                field("Job Unit Price"; Rec."Job Unit Price")
                {
                    Caption = 'Job Unit Price';
                    ToolTip = 'Specifies the value of the Job Unit Price field.';
                }
                field("Job Total Price"; Rec."Job Total Price")
                {
                    Caption = 'Job Total Price';
                    ToolTip = 'Specifies the value of the Job Total Price field.';
                }
                field("Job Line Amount"; Rec."Job Line Amount")
                {
                    Caption = 'Job Line Amount';
                    ToolTip = 'Specifies the value of the Job Line Amount field.';
                }
                field("Job Line Discount Amount"; Rec."Job Line Discount Amount")
                {
                    Caption = 'Job Line Discount Amount';
                    ToolTip = 'Specifies the value of the Job Line Discount Amount field.';
                }
                field("Job Line Discount %"; Rec."Job Line Discount %")
                {
                    Caption = 'Job Line Discount %';
                    ToolTip = 'Specifies the value of the Job Line Discount % field.';
                }
                field("Job Unit Price (LCY)"; Rec."Job Unit Price (LCY)")
                {
                    Caption = 'Job Unit Price (LCY)';
                    ToolTip = 'Specifies the value of the Job Unit Price (LCY) field.';
                }
                field("Job Total Price (LCY)"; Rec."Job Total Price (LCY)")
                {
                    Caption = 'Job Total Price (LCY)';
                    ToolTip = 'Specifies the value of the Job Total Price (LCY) field.';
                }
                field("Job Line Amount (LCY)"; Rec."Job Line Amount (LCY)")
                {
                    Caption = 'Job Line Amount (LCY)';
                    ToolTip = 'Specifies the value of the Job Line Amount (LCY) field.';
                }
                field("Job Line Disc. Amount (LCY)"; Rec."Job Line Disc. Amount (LCY)")
                {
                    Caption = 'Job Line Disc. Amount (LCY)';
                    ToolTip = 'Specifies the value of the Job Line Disc. Amount (LCY) field.';
                }
                field("Job Currency Factor"; Rec."Job Currency Factor")
                {
                    Caption = 'Job Currency Factor';
                    ToolTip = 'Specifies the value of the Job Currency Factor field.';
                }
                field("Job Currency Code"; Rec."Job Currency Code")
                {
                    Caption = 'Job Currency Code';
                    ToolTip = 'Specifies the value of the Job Currency Code field.';
                }
                field("Job Planning Line No."; Rec."Job Planning Line No.")
                {
                    Caption = 'Job Planning Line No.';
                    ToolTip = 'Specifies the value of the Job Planning Line No. field.';
                }
                field("Job Remaining Qty."; Rec."Job Remaining Qty.")
                {
                    Caption = 'Job Remaining Qty.';
                    ToolTip = 'Specifies the value of the Job Remaining Qty. field.';
                }
                field("Job Remaining Qty. (Base)"; Rec."Job Remaining Qty. (Base)")
                {
                    Caption = 'Job Remaining Qty. (Base)';
                    ToolTip = 'Specifies the value of the Job Remaining Qty. (Base) field.';
                }
                field("Deferral Code"; Rec."Deferral Code")
                {
                    Caption = 'Deferral Code';
                    ToolTip = 'Specifies the value of the Deferral Code field.';
                }
                field("Returns Deferral Start Date"; Rec."Returns Deferral Start Date")
                {
                    Caption = 'Returns Deferral Start Date';
                    ToolTip = 'Specifies the value of the Returns Deferral Start Date field.';
                }
                field("Prod. Order No."; Rec."Prod. Order No.")
                {
                    Caption = 'Prod. Order No.';
                    ToolTip = 'Specifies the value of the Prod. Order No. field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Caption = 'Variant Code';
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    Caption = 'Bin Code';
                    ToolTip = 'Specifies the value of the Bin Code field.';
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Caption = 'Qty. per Unit of Measure';
                    ToolTip = 'Specifies the value of the Qty. per Unit of Measure field.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Caption = 'Unit of Measure Code';
                    ToolTip = 'Specifies the value of the Unit of Measure Code field.';
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    Caption = 'Quantity (Base)';
                    ToolTip = 'Specifies the value of the Quantity (Base) field.';
                }
                field("Outstanding Qty. (Base)"; Rec."Outstanding Qty. (Base)")
                {
                    Caption = 'Outstanding Qty. (Base)';
                    ToolTip = 'Specifies the value of the Outstanding Qty. (Base) field.';
                }
                field("Qty. to Invoice (Base)"; Rec."Qty. to Invoice (Base)")
                {
                    Caption = 'Qty. to Invoice (Base)';
                    ToolTip = 'Specifies the value of the Qty. to Invoice (Base) field.';
                }
                field("Qty. to Receive (Base)"; Rec."Qty. to Receive (Base)")
                {
                    Caption = 'Qty. to Receive (Base)';
                    ToolTip = 'Specifies the value of the Qty. to Receive (Base) field.';
                }
                field("Qty. Rcd. Not Invoiced (Base)"; Rec."Qty. Rcd. Not Invoiced (Base)")
                {
                    Caption = 'Qty. Rcd. Not Invoiced (Base)';
                    ToolTip = 'Specifies the value of the Qty. Rcd. Not Invoiced (Base) field.';
                }
                field("Qty. Received (Base)"; Rec."Qty. Received (Base)")
                {
                    Caption = 'Qty. Received (Base)';
                    ToolTip = 'Specifies the value of the Qty. Received (Base) field.';
                }
                field("Qty. Invoiced (Base)"; Rec."Qty. Invoiced (Base)")
                {
                    Caption = 'Qty. Invoiced (Base)';
                    ToolTip = 'Specifies the value of the Qty. Invoiced (Base) field.';
                }
                field("Reserved Qty. (Base)"; Rec."Reserved Qty. (Base)")
                {
                    Caption = 'Reserved Qty. (Base)';
                    ToolTip = 'Specifies the value of the Reserved Qty. (Base) field.';
                }
                field("FA Posting Date"; Rec."FA Posting Date")
                {
                    Caption = 'FA Posting Date';
                    ToolTip = 'Specifies the value of the FA Posting Date field.';
                }
                field("FA Posting Type"; Rec."FA Posting Type")
                {
                    Caption = 'FA Posting Type';
                    ToolTip = 'Specifies the value of the FA Posting Type field.';
                }
                field("Depreciation Book Code"; Rec."Depreciation Book Code")
                {
                    Caption = 'Depreciation Book Code';
                    ToolTip = 'Specifies the value of the Depreciation Book Code field.';
                }
                field("Salvage Value"; Rec."Salvage Value")
                {
                    Caption = 'Salvage Value';
                    ToolTip = 'Specifies the value of the Salvage Value field.';
                }
                field("Depr. until FA Posting Date"; Rec."Depr. until FA Posting Date")
                {
                    Caption = 'Depr. until FA Posting Date';
                    ToolTip = 'Specifies the value of the Depr. until FA Posting Date field.';
                }
                field("Depr. Acquisition Cost"; Rec."Depr. Acquisition Cost")
                {
                    Caption = 'Depr. Acquisition Cost';
                    ToolTip = 'Specifies the value of the Depr. Acquisition Cost field.';
                }
                field("Maintenance Code"; Rec."Maintenance Code")
                {
                    Caption = 'Maintenance Code';
                    ToolTip = 'Specifies the value of the Maintenance Code field.';
                }
                field("Insurance No."; Rec."Insurance No.")
                {
                    Caption = 'Insurance No.';
                    ToolTip = 'Specifies the value of the Insurance No. field.';
                }
                field("Budgeted FA No."; Rec."Budgeted FA No.")
                {
                    Caption = 'Budgeted FA No.';
                    ToolTip = 'Specifies the value of the Budgeted FA No. field.';
                }
                field("Duplicate in Depreciation Book"; Rec."Duplicate in Depreciation Book")
                {
                    Caption = 'Duplicate in Depreciation Book';
                    ToolTip = 'Specifies the value of the Duplicate in Depreciation Book field.';
                }
                field("Use Duplication List"; Rec."Use Duplication List")
                {
                    Caption = 'Use Duplication List';
                    ToolTip = 'Specifies the value of the Use Duplication List field.';
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Caption = 'Responsibility Center';
                    ToolTip = 'Specifies the value of the Responsibility Center field.';
                }
                field("Cross-Reference No."; Rec."Cross-Reference No.")
                {
                    Caption = 'Cross-Reference No.';
                    ToolTip = 'Specifies the value of the Cross-Reference No. field.';
                }
                field("Unit of Measure (Cross Ref.)"; Rec."Unit of Measure (Cross Ref.)")
                {
                    Caption = 'Unit of Measure (Cross Ref.)';
                    ToolTip = 'Specifies the value of the Unit of Measure (Cross Ref.) field.';
                }
                field("Cross-Reference Type"; Rec."Cross-Reference Type")
                {
                    Caption = 'Cross-Reference Type';
                    ToolTip = 'Specifies the value of the Cross-Reference Type field.';
                }
                field("Cross-Reference Type No."; Rec."Cross-Reference Type No.")
                {
                    Caption = 'Cross-Reference Type No.';
                    ToolTip = 'Specifies the value of the Cross-Reference Type No. field.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Caption = 'Item Category Code';
                    ToolTip = 'Specifies the value of the Item Category Code field.';
                }
                field(Nonstock; Rec.Nonstock)
                {
                    Caption = 'Nonstock';
                    ToolTip = 'Specifies the value of the Nonstock field.';
                }
                field("Purchasing Code"; Rec."Purchasing Code")
                {
                    Caption = 'Purchasing Code';
                    ToolTip = 'Specifies the value of the Purchasing Code field.';
                }
#pragma warning disable AL0432
                field("Product Group Code"; Rec."Product Group Code")
#pragma warning restore AL0432
                {
                    Caption = 'Product Group Code';
                    ToolTip = 'Specifies the value of the Product Group Code field.';
                }
                field("Special Order"; Rec."Special Order")
                {
                    Caption = 'Special Order';
                    ToolTip = 'Specifies the value of the Special Order field.';
                }
                field("Special Order Sales No."; Rec."Special Order Sales No.")
                {
                    Caption = 'Special Order Sales No.';
                    ToolTip = 'Specifies the value of the Special Order Sales No. field.';
                }
                field("Special Order Sales Line No."; Rec."Special Order Sales Line No.")
                {
                    Caption = 'Special Order Sales Line No.';
                    ToolTip = 'Specifies the value of the Special Order Sales Line No. field.';
                }
                field("Whse. Outstanding Qty. (Base)"; Rec."Whse. Outstanding Qty. (Base)")
                {
                    Caption = 'Whse. Outstanding Qty. (Base)';
                    ToolTip = 'Specifies the value of the Whse. Outstanding Qty. (Base) field.';
                }
                field("Completely Received"; Rec."Completely Received")
                {
                    Caption = 'Completely Received';
                    ToolTip = 'Specifies the value of the Completely Received field.';
                }
                field("Requested Receipt Date"; Rec."Requested Receipt Date")
                {
                    Caption = 'Requested Receipt Date';
                    ToolTip = 'Specifies the value of the Requested Receipt Date field.';
                }
                field("Promised Receipt Date"; Rec."Promised Receipt Date")
                {
                    Caption = 'Promised Receipt Date';
                    ToolTip = 'Specifies the value of the Promised Receipt Date field.';
                }
                field("Lead Time Calculation"; Rec."Lead Time Calculation")
                {
                    Caption = 'Lead Time Calculation';
                    ToolTip = 'Specifies the value of the Lead Time Calculation field.';
                }
                field("Inbound Whse. Handling Time"; Rec."Inbound Whse. Handling Time")
                {
                    Caption = 'Inbound Whse. Handling Time';
                    ToolTip = 'Specifies the value of the Inbound Whse. Handling Time field.';
                }
                field("Planned Receipt Date"; Rec."Planned Receipt Date")
                {
                    Caption = 'Planned Receipt Date';
                    ToolTip = 'Specifies the value of the Planned Receipt Date field.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    Caption = 'Order Date';
                    ToolTip = 'Specifies the value of the Order Date field.';
                }
                field("Allow Item Charge Assignment"; Rec."Allow Item Charge Assignment")
                {
                    Caption = 'Allow Item Charge Assignment';
                    ToolTip = 'Specifies the value of the Allow Item Charge Assignment field.';
                }
                field("Qty. to Assign"; Rec."Qty. to Assign")
                {
                    Caption = 'Qty. to Assign';
                    ToolTip = 'Specifies the value of the Qty. to Assign field.';
                }
                field("Qty. Assigned"; Rec."Qty. Assigned")
                {
                    Caption = 'Qty. Assigned';
                    ToolTip = 'Specifies the value of the Qty. Assigned field.';
                }
                field("Return Qty. to Ship"; Rec."Return Qty. to Ship")
                {
                    Caption = 'Return Qty. to Ship';
                    ToolTip = 'Specifies the value of the Return Qty. to Ship field.';
                }
                field("Return Qty. to Ship (Base)"; Rec."Return Qty. to Ship (Base)")
                {
                    Caption = 'Return Qty. to Ship (Base)';
                    ToolTip = 'Specifies the value of the Return Qty. to Ship (Base) field.';
                }
                field("Return Qty. Shipped Not Invd."; Rec."Return Qty. Shipped Not Invd.")
                {
                    Caption = 'Return Qty. Shipped Not Invd.';
                    ToolTip = 'Specifies the value of the Return Qty. Shipped Not Invd. field.';
                }
                field("Ret. Qty. Shpd Not Invd.(Base)"; Rec."Ret. Qty. Shpd Not Invd.(Base)")
                {
                    Caption = 'Ret. Qty. Shpd Not Invd.(Base)';
                    ToolTip = 'Specifies the value of the Ret. Qty. Shpd Not Invd.(Base) field.';
                }
                field("Return Shpd. Not Invd."; Rec."Return Shpd. Not Invd.")
                {
                    Caption = 'Return Shpd. Not Invd.';
                    ToolTip = 'Specifies the value of the Return Shpd. Not Invd. field.';
                }
                field("Return Shpd. Not Invd. (LCY)"; Rec."Return Shpd. Not Invd. (LCY)")
                {
                    Caption = 'Return Shpd. Not Invd. (LCY)';
                    ToolTip = 'Specifies the value of the Return Shpd. Not Invd. (LCY) field.';
                }
                field("Return Qty. Shipped"; Rec."Return Qty. Shipped")
                {
                    Caption = 'Return Qty. Shipped';
                    ToolTip = 'Specifies the value of the Return Qty. Shipped field.';
                }
                field("Return Qty. Shipped (Base)"; Rec."Return Qty. Shipped (Base)")
                {
                    Caption = 'Return Qty. Shipped (Base)';
                    ToolTip = 'Specifies the value of the Return Qty. Shipped (Base) field.';
                }
                field("Return Shipment No."; Rec."Return Shipment No.")
                {
                    Caption = 'Return Shipment No.';
                    ToolTip = 'Specifies the value of the Return Shipment No. field.';
                }
                field("Return Shipment Line No."; Rec."Return Shipment Line No.")
                {
                    Caption = 'Return Shipment Line No.';
                    ToolTip = 'Specifies the value of the Return Shipment Line No. field.';
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    Caption = 'Return Reason Code';
                    ToolTip = 'Specifies the value of the Return Reason Code field.';
                }
                field(Subtype; Rec.Subtype)
                {
                    Caption = 'Subtype';
                    ToolTip = 'Specifies the value of the Subtype field.';
                }
                field("Reverse VAT Percentage"; Rec."Reverse VAT Percentage")
                {
                    Caption = 'Reverse VAT Percentage';
                    ToolTip = 'Specifies the value of the Reverse VAT Percentage field.';
                }
                field("Base Percentage"; Rec."Base Percentage")
                {
                    Caption = 'Base Percentage';
                    ToolTip = 'Specifies the value of the Base Percentage field.';
                }
                field("VAT Calculation Based"; Rec."VAT Calculation Based")
                {
                    Caption = 'VAT Calculation Based';
                    ToolTip = 'Specifies the value of the VAT Calculation Based field.';
                }
                field("Staging Amount"; Rec."Staging Amount")
                {
                    Caption = 'Staging Amount';
                    ToolTip = 'Specifies the value of the Staging Amount field.';
                }
                field("Fixed Amount VAT"; Rec."Fixed Amount VAT")
                {
                    Caption = 'Fixed Amount VAT';
                    ToolTip = 'Specifies the value of the Fixed Amount VAT field.';
                }
                field("Customised VAT %"; Rec."Customised VAT %")
                {
                    Caption = 'Customised VAT %';
                    ToolTip = 'Specifies the value of the Customised VAT % field.';
                }
                field("Customised Tax Amount"; Rec."Customised Tax Amount")
                {
                    Caption = 'Customised Tax Amount';
                    ToolTip = 'Specifies the value of the Customised Tax Amount field.';
                }
                field(Posted; Rec.Posted)
                {
                    Caption = 'Posted';
                    ToolTip = 'Specifies the value of the Posted field.';
                }
                field(Invoiced; Rec.Invoiced)
                {
                    Caption = 'Invoiced';
                    ToolTip = 'Specifies the value of the Invoiced field.';
                }
                field("Invoiced Amount"; Rec."Invoiced Amount")
                {
                    Caption = 'Invoiced Amount';
                    ToolTip = 'Specifies the value of the Invoiced Amount field.';
                }
                field("Stag Entry_ID"; Rec."Stag Entry_ID")
                {
                    Caption = 'Stag Entry_ID';
                    ToolTip = 'Specifies the value of the Stag Entry_ID field.';
                }
                field("Booking Reference Filter"; Rec."Booking Reference Filter")
                {
                    Caption = 'Booking Reference Filter';
                    ToolTip = 'Specifies the value of the Booking Reference Filter field.';
                }
                field("Check In Date"; Rec."Check In Date")
                {
                    Caption = 'Check In Date';
                    ToolTip = 'Specifies the value of the Check In Date field.';
                }
                field("Check Out Date"; Rec."Check Out Date")
                {
                    Caption = 'Check Out Date';
                    ToolTip = 'Specifies the value of the Check Out Date field.';
                }
                field("Amt. Deferred Not Invoiced"; Rec."Amt. Deferred Not Invoiced")
                {
                    Caption = 'Amt. Deferred Not Invoiced';
                    ToolTip = 'Specifies the value of the Amt. Deferred Not Invoiced field.';
                }
                field(BookingRef_ID; Rec.BookingRef_ID)
                {
                    Caption = 'BookingRef_ID';
                    ToolTip = 'Specifies the value of the BookingRef_ID field.';
                }
                field(TRX_Date; Rec.TRX_Date)
                {
                    Caption = 'TRX_Date';
                    ToolTip = 'Specifies the value of the TRX_Date field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Voucher No Filter"; Rec."Voucher No Filter")
                {
                    Caption = 'Voucher No Filter';
                    ToolTip = 'Specifies the value of the Voucher No Filter field.';
                }
                field("Agent Reference"; Rec."Agent Reference")
                {
                    Caption = 'Agent Reference';
                    ToolTip = 'Specifies the value of the Agent Reference field.';
                }
                field("Routing No."; Rec."Routing No.")
                {
                    Caption = 'Routing No.';
                    ToolTip = 'Specifies the value of the Routing No. field.';
                }
                field("Operation No."; Rec."Operation No.")
                {
                    Caption = 'Operation No.';
                    ToolTip = 'Specifies the value of the Operation No. field.';
                }
                field("Work Center No."; Rec."Work Center No.")
                {
                    Caption = 'Work Center No.';
                    ToolTip = 'Specifies the value of the Work Center No. field.';
                }
                field(Finished; Rec.Finished)
                {
                    Caption = 'Finished';
                    ToolTip = 'Specifies the value of the Finished field.';
                }
                field("Prod. Order Line No."; Rec."Prod. Order Line No.")
                {
                    Caption = 'Prod. Order Line No.';
                    ToolTip = 'Specifies the value of the Prod. Order Line No. field.';
                }
                field("Overhead Rate"; Rec."Overhead Rate")
                {
                    Caption = 'Overhead Rate';
                    ToolTip = 'Specifies the value of the Overhead Rate field.';
                }
                field("MPS Order"; Rec."MPS Order")
                {
                    Caption = 'MPS Order';
                    ToolTip = 'Specifies the value of the MPS Order field.';
                }
                field("Planning Flexibility"; Rec."Planning Flexibility")
                {
                    Caption = 'Planning Flexibility';
                    ToolTip = 'Specifies the value of the Planning Flexibility field.';
                }
                field("Safety Lead Time"; Rec."Safety Lead Time")
                {
                    Caption = 'Safety Lead Time';
                    ToolTip = 'Specifies the value of the Safety Lead Time field.';
                }
                field("Routing Reference No."; Rec."Routing Reference No.")
                {
                    Caption = 'Routing Reference No.';
                    ToolTip = 'Specifies the value of the Routing Reference No. field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(ReverseRelatedGLEntries)
            {
                ApplicationArea = All;
                Caption = 'Reverse Related G/L Entries';
                Image = ReverseRegister;
                Scope = Repeater;
                ToolTip = 'Reverses the complete G/L transactions matching the selected staging lines.';

                trigger OnAction()
                var
                    SelectedLines: Record "Purchase Line - Staging";
                    ReversalManagement: Codeunit "Staging Reversal Management";
                begin
                    CurrPage.SetSelectionFilter(SelectedLines);
                    ReversalManagement.ReverseSelected(SelectedLines);
                    CurrPage.Update(false);
                end;
            }
        }

        area(Promoted)
        {
            actionref(ReverseRelatedGLEntries_Promoted; ReverseRelatedGLEntries)
            {

            }
        }

    }
}