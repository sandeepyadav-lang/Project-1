table 50202 "Purchase Header - Staging2"
{
    Caption = 'Purchase Header - Staging 2';
    DataCaptionFields = "Document Type", "Document No.";
    LookupPageID = "Purchase List";
    DataClassification = ToBeClassified;

    fields
    {
        Field(39; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
        }
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
            trigger onvalidate()
            begin
                if "Document No." <> xRec."Document No." then begin
                    PurchasesPayablesSetup.Get();
                    NoSeries.TestManual(PurchasesPayablesSetup."Staging-2 No. Series");
                    "Document No." := NoSeries.GetNextNo(PurchasesPayablesSetup."Staging-2 No. Series");
                end;
            end;

        }
        field(3; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if (Rec."Buy-from Vendor No." <> '') and (Rec."Pay-to Vendor No." = '') then
                    Rec."Pay-to Vendor No." := Rec."Buy-from Vendor No.";
            end;
        }

        field(4; "Pay-to Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            NotBlank = true;
            DataClassification = ToBeClassified;
            TableRelation = Vendor."No.";
        }

        field(5; "Vendor Invoice No."; Code[35])
        {
            Caption = 'Vendor Invoice No.';
            DataClassification = ToBeClassified;
        }
        field(6; "Vendor Cr. Memo No."; Code[35])
        {
            Caption = 'Vendor Cr. Memo No.';
            DataClassification = ToBeClassified;
        }
        field(7; "Posting Description"; Text[100])
        {
            Caption = 'Posting Description';
            DataClassification = ToBeClassified;
        }
        field(8; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
            DataClassification = ToBeClassified;
        }
        field(9; "Currency Factor"; Decimal)
        {
            Caption = 'Currency Factor';
            DecimalPlaces = 0 : 15;
            MinValue = 0;
            DataClassification = ToBeClassified;
        }
        field(10; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            begin
                if Rec."Due Date" = 0D then
                    Rec."Due Date" := Rec."Posting Date";
            end;
        }
        field(11; "Due Date"; Date)
        {
            Caption = 'Due Date';
            DataClassification = ToBeClassified;
        }
        field(12; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            DataClassification = ToBeClassified;
        }
        field(13; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            DataClassification = ToBeClassified;
        }
        field(14; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                StagingTable: Record "Staging Table";
                StagingTechnoHeaven: Record "Staging Techno Heaven";
            begin
                StagingTable.Reset();
                StagingTable.SetRange(BOOKING_ID, Rec."Booking ID Filter");
                if StagingTable.FindSet() then begin
                    Rec.Validate("Travel Box", true);
                    Rec.Validate("Techno Heaven", false);
                End;

                StagingTechnoHeaven.Reset();
                StagingTechnoHeaven.SetRange(BOOKING_ID, Rec."Booking ID Filter");
                if StagingTechnoHeaven.FindSet() then begin
                    Rec.Validate("Techno Heaven", true);
                    Rec.Validate("Travel Box", false);
                end;
                if Rec."Booking ID Filter" = '' then begin
                    Rec.Validate("Techno Heaven", false);
                    Rec.Validate("Travel Box", false);
                end;
            end;
        }
        field(15; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            DataClassification = ToBeClassified;
        }
        field(16; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1),
                                                          Blocked = const(false));
        }
        field(17; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            DataClassification = ToBeClassified;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2),
                                                          Blocked = const(false));
        }
        field(18; "From Template"; Boolean)
        {
            Caption = 'From Template';
            DataClassification = ToBeClassified;
        }
        field(19; Created; Boolean)
        {
            Caption = 'Created';
            DataClassification = ToBeClassified;
        }
        field(20; Invoiced; Boolean)
        {
            Caption = 'Invoiced';
            DataClassification = ToBeClassified;
        }
        field(22; "Travel Box"; Boolean)
        {
            Caption = 'Travel Box';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(23; "Techno Heaven"; Boolean)
        {
            Caption = 'Techno Heaven';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(24; Status; Enum "Purchase Document Status")
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
        }

        field(25; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            TableRelation = "Dimension Set Entry";
            DataClassification = ToBeClassified;
        }
        field(26; "Your Reference"; Text[35])
        {
            Caption = 'Your Reference';
        }
        field(27; "Order Date"; Date)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Order Date';
        }
        field(28; "Line No."; Integer)
        {
            Caption = 'Line No.';
            DataClassification = ToBeClassified;
        }
        field(29; Type; enum "Purchase Line - Staging Type")
        {
            Caption = 'Type';
            DataClassification = ToBeClassified;
        }
        field(30; "Item No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = ToBeClassified;
            TableRelation = if (Type = CONST(" ")) "Standard Text"
            else if (Type = CONST("G/L Account")) "G/L Account" WHERE("Direct Posting" = CONST(true),
                                                                                          "Account Type" = CONST(Posting),
                                                                                          Blocked = CONST(false))
            else if (Type = CONST("G/L Account")) "G/L Account"
            else if (Type = CONST("Fixed Asset")) "Fixed Asset"
            else if (Type = CONST("Charge (Item)")) "Item Charge"
            else if (Type = CONST(Item)) Item;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Item: Record Item;
                GLAccount: Record "G/L Account";
                FixedAssets: Record "Fixed Asset";
                Resource: Record Resource;
                ItemCharge: Record "Item Charge";
                AllocationAccount: Record "Allocation Account";
            begin
                if Rec.Type = Rec.Type::" " then
                    Error('Please Select a Valid line type.');


                if Rec.Type = Rec.Type::Item then begin
                    Clear(Item);
                    if Item.Get(Rec."Item No.") then begin
                        Rec.Description := Item.Description;
                        Rec."Direct Unit Cost" := Item."Unit Cost";
                        Rec."VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";
                    end;
                end;
                if Rec.Type = Rec.Type::"G/L Account" then begin
                    Clear(GLAccount);
                    if GLAccount.Get(Rec."Item No.") then begin
                        Rec.Description := GLAccount.Name;
                        Rec."Direct Unit Cost" := GLAccount."Net Change";
                        Rec."VAT Prod. Posting Group" := GLAccount."VAT Prod. Posting Group";
                    end;
                end;
                if Rec.Type = Rec.Type::"Fixed Asset" then begin
                    Clear(FixedAssets);
                    if FixedAssets.Get(Rec."Item No.") then begin
                        Rec.Description := FixedAssets.Description;
                    end;
                end;
                if Rec.Type = Rec.Type::Resource then begin
                    Clear(Resource);
                    if Resource.Get(Rec."Item No.") then begin
                        Rec.Description := Resource.Name;
                        Rec."Direct Unit Cost" := Resource."Unit Cost";
                        Rec."VAT Prod. Posting Group" := Resource."VAT Prod. Posting Group";
                    end;
                end;
                if Rec.Type = Rec.Type::"Charge (Item)" then begin
                    Clear(ItemCharge);
                    if ItemCharge.Get(Rec."Item No.") then begin
                        Rec.Description := ItemCharge.Description;
                        Rec."VAT Prod. Posting Group" := ItemCharge."VAT Prod. Posting Group";
                    end;
                end;
                if Rec."Item No." = '' then begin
                    Rec.Description := '';
                    Rec."VAT Prod. Posting Group" := '';
                    Rec.Quantity := 0;
                    Rec."Direct Unit Cost" := 0;
                end;
            end;
        }
        field(31; Description; Text[50])
        {
            Caption = 'Description';
            DataClassification = ToBeClassified;
        }
        field(32; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            DataClassification = ToBeClassified;
        }
        field(33; "Direct Unit Cost"; Decimal)
        {
            AutoFormatType = 2;
            DecimalPlaces = 0 : 5;
            Caption = 'Direct Unit Cost';
            DataClassification = ToBeClassified;
        }
        field(34; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";
            DataClassification = ToBeClassified;
        }
        field(35; "VAT Difference"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'VAT Difference';
            DataClassification = ToBeClassified;
        }
        field(36; "VAT Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'VAT Amount';
            DataClassification = ToBeClassified;
        }
        field(37; "Customised PO No."; Code[10])
        {
            Caption = 'Customised PO No.';
            DataClassification = ToBeClassified;
        }
        field(38; "Customised PO Line No."; Integer)
        {
            Caption = 'Customised PO Line No.';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        PurchasesPayablesSetup.Get();
        PurchasesPayablesSetup.TestField("Staging-2 No. Series");
        "Document No." := NoSeries.GetNextNo(PurchasesPayablesSetup."Staging-2 No. Series");
    end;

    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        NoSeries: Codeunit "No. Series";
}