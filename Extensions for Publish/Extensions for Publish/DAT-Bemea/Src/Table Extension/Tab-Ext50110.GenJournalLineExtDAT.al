tableextension 50110 "GenJournalLineExt_DAT" extends "Gen. Journal Line"
{
    fields
    {
        field(50001; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50002; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50003; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50004; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50005; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50006; "Deferred Document No."; Code[30])
        {
            Caption = 'Deferred Document No.';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50007; "Deferred Doc. Line No."; Integer)
        {
            Caption = 'Deferred Doc. Line No.';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50008; "Staging Line No."; Integer)
        {
            Caption = 'Staging Line No.';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        // field(50009; "Customer/Supplier Name"; Text[50])
        field(50009; "Customer/Supplier Name"; Text[100])
        {
            Caption = 'Customer/Supplier Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50011; "Item Type Code"; Code[30])
        {
            Caption = 'Item Type Code';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50012; "Org.System Line No."; Integer)
        {
            Caption = 'Org.System Line No.';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50099; "User Id"; Code[50])
        {
            Caption = 'User Id';
            Description = '//BEGSuba';
            FieldClass = FlowField;
            CalcFormula = Lookup("Vendor Ledger Entry"."User ID" WHERE("Document No." = FIELD("Document No.")));
        }
        field(50100; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50101; "User Created Date"; DateTime)
        {
            Caption = 'User Created Date';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50102; "From Template"; Boolean)
        {
            Caption = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
        //VG start

    }

    //     field(50103; "Shortcut Dimension 3"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 3';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var

    //         begin
    //             if rec."Shortcut Dimension 3" <> '' then
    //                 UpdateDimension(Rec);

    //         end;
    //     }
    //     field(50104; "Shortcut Dimension 4"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 4';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var
    //         begin
    //             if rec."Shortcut Dimension 4" <> '' then
    //                 UpdateDimension(Rec);
    //         end;
    //     }
    //     field(50105; "Shortcut Dimension 5"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 5';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var
    //         begin
    //             if rec."Shortcut Dimension 5" <> '' then
    //                 UpdateDimension(Rec);
    //         end;
    //     }
    //     field(50106; "Shortcut Dimension 6"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 6';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var
    //         begin
    //             if rec."Shortcut Dimension 6" <> '' then
    //                 UpdateDimension(Rec);
    //         end;
    //     }
    //     field(60256; "Shortcut Dimension 7"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 7';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var
    //         begin
    //             if Rec."Shortcut Dimension 7" <> '' then
    //                 UpdateDimension(Rec);
    //         end;
    //     }
    //     field(50107; "Shortcut Dimension 8"; Code[20])
    //     {
    //         Caption = 'Shortcut Dimension 8';
    //         DataClassification = ToBeClassified;
    //         TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8),
    //                                                       Blocked = const(false));
    //         trigger Onvalidate()
    //         var
    //         begin
    //             if rec."Shortcut Dimension 8" <> '' then
    //                 UpdateDimension(Rec);
    //         end;
    //     }

    // }


    // local procedure UpdateDimension(var Rec: Record "Gen. Journal Line")
    // var
    //     TempDimSetEntry: Record "Dimension Set Entry" temporary;
    //     GLSetup: record "General Ledger Setup";
    //     Dimensionmanagement: Codeunit DimensionManagement;
    // begin
    //     GLSetup.Get();
    //     TempDimSetEntry.Reset();
    //     TempDimSetEntry.DeleteAll();

    //     // if rec."Shortcut Dimension 1" <> '' then begin
    //     //     TempDimSetEntry.Init();
    //     //     TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
    //     //     TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 1");
    //     //     TempDimSetEntry.Insert();
    //     // end;
    //     // if rec."Shortcut Dimension 2" <> '' then begin
    //     //     TempDimSetEntry.Init();
    //     //     TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
    //     //     TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 2");
    //     //     TempDimSetEntry.Insert();
    //     // end;
    //     if rec."Shortcut Dimension 3" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 3");
    //         TempDimSetEntry.Insert();
    //     end;
    //     if rec."Shortcut Dimension 4" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 4");
    //         TempDimSetEntry.Insert();
    //     end;
    //     if rec."Shortcut Dimension 5" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 5 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 5");
    //         TempDimSetEntry.Insert();
    //     end;
    //     if rec."Shortcut Dimension 6" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 6 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 6");
    //         TempDimSetEntry.Insert();
    //     end;
    //     if rec."Shortcut Dimension 7" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 7 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 7");
    //         TempDimSetEntry.Insert();
    //     end;
    //     if rec."Shortcut Dimension 8" <> '' then begin
    //         TempDimSetEntry.Init();
    //         TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 8 Code");
    //         TempDimSetEntry.Validate("Dimension Value Code", rec."Shortcut Dimension 8");
    //         TempDimSetEntry.Insert();
    //     end;
    //     // Rec."Shortcut Dimension 1 Code" := rec."Shortcut Dimension 1";
    //     // Rec."Shortcut Dimension 2 Code" := rec."Shortcut Dimension 2";
    //     Rec.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
    // end;
    // //VG start
    // DD- START - 04/07/2025
    procedure ValidateAmounts(Var GenJournalLine: Record "Gen. Journal Line")
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        Error01Err: Label 'The amount and amount(LCY) must be same for Line no. = %1', Comment = '%1=GenJournalLine."Line No."';
    begin
        Clear(GeneralLedgerSetup);
        GeneralLedgerSetup.Get();

        if GenJournalLine."Currency Code" = GeneralLedgerSetup."LCY Code" then
            if (GenJournalLine.Amount <> GenJournalLine."Amount (LCY)") or (GenJournalLine."Currency Code" = '') then
                Error(Error01Err, GenJournalLine."Line No.");
    end;
    // DD- END - 04/07/2025
}