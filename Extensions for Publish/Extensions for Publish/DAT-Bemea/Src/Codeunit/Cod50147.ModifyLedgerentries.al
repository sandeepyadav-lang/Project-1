codeunit 50147 "Modify Ledger entries"
{
    Permissions = tabledata "Cust. Ledger Entry" = rimd, tabledata "Vendor Ledger Entry" = rimd, tabledata "G/L Entry" = rimd, tabledata "Sales Invoice Header" = rimd;

    // DD - Save the values of the fields when moify the cust. ledger entries by edit list. - START
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Cust. Entry-Edit", OnBeforeCustLedgEntryModify, '', false, false)]
    local procedure OnBeforeCustLedgEntryModify(var CustLedgEntry: Record "Cust. Ledger Entry"; FromCustLedgEntry: Record "Cust. Ledger Entry")
    begin
        CustLedgEntry.Validate("Customer Name", FromCustLedgEntry."Customer Name");
        CustLedgEntry.Validate("User Created Name", FromCustLedgEntry."User Created Name");
        CustLedgEntry.Validate("User Created Date", FromCustLedgEntry."User Created Date");
        CustLedgEntry.Validate(Description, FromCustLedgEntry.Description);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Vend. Entry-Edit", OnBeforeVendLedgEntryModify, '', false, false)]
    local procedure OnBeforeVendLedgEntryModify(var VendLedgEntry: Record "Vendor Ledger Entry"; FromVendLedgEntry: Record "Vendor Ledger Entry")
    begin
        VendLedgEntry.Validate("Vendor Name", FromVendLedgEntry."Vendor Name");
        VendLedgEntry.Validate("User Created Name", FromVendLedgEntry."User Created Name");
        VendLedgEntry.Validate("User Created Date", FromVendLedgEntry."User Created Date");
        VendLedgEntry.Validate(Description, FromVendLedgEntry.Description);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"G/L Entry-Edit", OnBeforeGLLedgEntryModify, '', false, false)]
    local procedure OnBeforeGLLedgEntryModify(var GLEntry: Record "G/L Entry"; FromGLEntry: Record "G/L Entry")
    begin
        GLEntry.Validate("Agent Reference", FromGLEntry."Agent Reference");
        GLEntry.Validate("Customer/Supplier Name", FromGLEntry."Customer/Supplier Name");
    end;
    // DD - Save the values of the fields when moify the cust. ledger entries by edit list. - END

    procedure UpdateDescriptionForLedger()
    var
        GLEntry: Record "G/L Entry";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        GLEntry.Reset();
        GLEntry.SetAscending("Entry No.", true);
        GLEntry.SetFilter(Comment, '<>%1', '');
        if GLEntry.FindSet() then
            repeat
                if GLEntry.Comment <> '' then begin
                    CustLedgerEntry.Reset();
                    CustLedgerEntry.SetRange("Entry No.", GLEntry."Entry No.");
                    if CustLedgerEntry.FindFirst() then begin
                        CustLedgerEntry.Validate(Description, GLEntry.Description);
                        CustLedgerEntry.Modify();
                    end;

                    VendorLedgerEntry.Reset();
                    VendorLedgerEntry.SetRange("Entry No.", GLEntry."Entry No.");
                    if VendorLedgerEntry.FindFirst() then begin
                        VendorLedgerEntry.Validate(Description, GLEntry.Description);
                        VendorLedgerEntry.Modify();
                    end;
                end;
            until GLEntry.Next() = 0;
        Message('Records Are Modified.');
    end;

    procedure UpdateCustomer_Supplier_Name()
    var
        GLEntry: Record "G/L Entry";
        Customer: Record Customer;
        Vendor: Record Vendor;
        BankAccount: Record "Bank Account";
        Employee: Record Employee;
        FixedAsset: Record "Fixed Asset";
    begin
        GLEntry.Reset();
        GLEntry.SetAscending("Entry No.", true);
        GLEntry.SetFilter("Customer/Supplier Name", '=%1', '');
        if GLEntry.FindSet() then begin
            repeat
                if GLEntry."Source Type" = GLEntry."Source Type"::Customer then begin
                    Clear(Customer);
                    Customer.Get(GLEntry."Source No.");
                    GLEntry.Validate("Customer/Supplier Name", Customer.Name);
                    GLEntry.Modify();
                end;
                if GLEntry."Source Type" = GLEntry."Source Type"::Vendor then begin
                    Clear(Vendor);
                    Vendor.Get(GLEntry."Source No.");
                    GLEntry.Validate("Customer/Supplier Name", Vendor.Name);
                    GLEntry.Modify();
                end;
            // if GLEntry."Source Type" = GLEntry."Source Type"::"Bank Account" then begin
            //     Clear(BankAccount);
            //     BankAccount.Get(GLEntry."Source No.");
            //     GLEntry.Validate("Customer/Supplier Name", BankAccount.Name);
            //     GLEntry.Modify();
            // end;
            // if GLEntry."Source Type" = GLEntry."Source Type"::Employee then begin
            //     Clear(Employee);
            //     Employee.Get(GLEntry."Source No.");
            //     GLEntry.Validate("Customer/Supplier Name", Employee.);
            //     GLEntry.Modify();
            // end;
            // if GLEntry."Source Type" = GLEntry."Source Type"::"Fixed Asset" then begin
            //     Clear(FixedAsset);
            //     FixedAsset.Get(GLEntry."Source No.");
            //     GLEntry.Validate("Customer/Supplier Name", FixedAsset.Description);
            //     GLEntry.Modify();
            // end;
            until GLEntry.Next() = 0;
            Message('%1 Records are modified.', GLEntry.Count);
        end;
    end;

    procedure GetAgentRefFormLedger()
    var
        GLEntry: Record "G/L Entry";
        CustLedgerEntry: Record "Cust. Ledger Entry";
        VendorLedgerEntry: Record "Vendor Ledger Entry";
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetAscending("Entry No.", true);
        if CustLedgerEntry.FindSet() then
            repeat
                GLEntry.Reset();
                GLEntry.SetRange("Entry No.", CustLedgerEntry."Entry No.");
                if GLEntry.FindFirst() then begin
                    GLEntry.Validate("Agent Reference", CustLedgerEntry."Agent Reference");
                    GLEntry.Modify();
                end;
            until CustLedgerEntry.Next() = 0;

        VendorLedgerEntry.Reset();
        VendorLedgerEntry.SetAscending("Entry No.", true);
        if VendorLedgerEntry.FindSet() then
            repeat
                GLEntry.Reset();
                GLEntry.SetRange("Entry No.", VendorLedgerEntry."Entry No.");
                if GLEntry.FindFirst() then begin
                    GLEntry.Validate("Agent Reference", VendorLedgerEntry."Agent Reference");
                    GLEntry.Modify();
                end;
            until VendorLedgerEntry.Next() = 0;
        Message('Records Are Modified.');
    end;

    // // DD - Document No Validation on the Journals, at the time of posting - START
    [EventSubscriber(ObjectType::Page, Page::"Sales Journal", OnBeforeActionEvent, Post, false, false)]
    local procedure OnBeforeActionEvent_Sales_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_Sales_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Sales_Journal_Post_And_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Cash Receipt Journal", OnBeforeActionEvent, "Post", false, false)]
    local procedure OnBeforeActionEvent_Cash_Receipt_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Cash Receipt Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_Cash_Receipt_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Cash Receipt Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Cash_Receipt_Journal_Post_And_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Purchase Journal", OnBeforeActionEvent, Post, false, false)]
    local procedure OnBeforeActionEvent_Purchase_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Purchase Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_Purchase_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Purchase Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Purchase_Journal_Post_And_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Payment Journal", OnBeforeActionEvent, "Post", false, false)]
    local procedure OnBeforeActionEvent_Payment_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Payment Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_Payment_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Payment Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Payment_Journal_Post_And_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Payment Journal", OnBeforeActionEvent, Custom_Post, false, false)]
    local procedure OnBeforeActionEvent_Payment_Journal_Custom_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Payment Journal", OnBeforeActionEvent, Custom_Post_and_Print, false, false)]
    local procedure OnBeforeActionEvent_Payment_Journal_Custom_Post_and_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Fixed Asset G/L Journal", OnBeforeActionEvent, "P&ost", false, false)]
    local procedure OnBeforeActionEvent_Fixed_Asset_GL_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Fixed Asset G/L Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_Fixed_Asset_GL_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Fixed Asset G/L Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Fixed_Asset_GL_Journal_Post_And_Print(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", OnBeforeActionEvent, Post, false, false)]
    local procedure OnBeforeActionEvent_General_Journal_Post(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", OnBeforeActionEvent, Preview, false, false)]
    local procedure OnBeforeActionEvent_General_Journal_Preview(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", OnBeforeActionEvent, PostAndPrint, false, false)]
    local procedure OnBeforeActionEvent_General_Journal_PostAndPrint(var Rec: Record "Gen. Journal Line")
    begin
        ValidateDocumentNo(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Journal", OnBeforeActionEvent, Post, false, false)]
    local procedure OnBeforeActionEvent_Item_Journal_Post(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Journal", OnBeforeActionEvent, PreviewPosting, false, false)]
    local procedure OnBeforeActionEvent_Item_Journal_PreviewPosting(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Item_Journal_Post_And_Print(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Reclass. Journal", OnBeforeActionEvent, Post, false, false)]
    local procedure OnBeforeActionEvent_Item_Reclass_Journal_Post(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Reclass. Journal", OnBeforeActionEvent, PreviewPosting, false, false)]
    local procedure OnBeforeActionEvent_Item_Reclass_Journal_PreviewPosting(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Item Reclass. Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Item_Reclass_Journal_Post_And_Print(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Phys. Inventory Journal", OnBeforeActionEvent, "P&ost", false, false)]
    local procedure OnBeforeActionEvent_Phys_Inventory_Journal_Post(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Phys. Inventory Journal", OnBeforeActionEvent, PreviewPosting, false, false)]
    local procedure OnBeforeActionEvent_Phys_Inventory_Journal_PreviewPosting(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Phys. Inventory Journal", OnBeforeActionEvent, "Post and &Print", false, false)]
    local procedure OnBeforeActionEvent_Phys_Inventory_Journal_Poste_And_Print(var Rec: Record "Item Journal Line")
    begin
        ValidateDocumentNoForItem(Rec);
    end;

    local procedure ValidateDocumentNo(var Rec: Record "Gen. Journal Line")
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalLine2: Record "Gen. Journal Line";
    begin
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Journal Template Name", Rec."Journal Template Name");
        GenJournalLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        if GenJournalLine.FindSet() then
            repeat
                if (GenJournalLine."Account Type" <> GenJournalLine."Account Type"::"G/L Account") or (GenJournalLine."Bal. Account Type" <> GenJournalLine."Bal. Account Type"::"G/L Account") then
                    if GenJournalLine."Bal. Account No." <> '' then begin
                        GenJournalLine2.Reset();
                        GenJournalLine2.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
                        GenJournalLine2.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
                        GenJournalLine2.SetRange("Document No.", GenJournalLine."Document No.");
                        if GenJournalLine2.FindFirst() then
                            if GenJournalLine2."Line No." <> GenJournalLine."Line No." then
                                Error(Error002Err, GenJournalLine."Document No.");
                    end;

                G_L_Entry.Reset();
                G_L_Entry.SetRange("Document No.", GenJournalLine."Document No.");
                if G_L_Entry.FindFirst() then
                    Error(Error001Err, GenJournalLine."Document No.", GenJournalLine."Line No.");
            until GenJournalLine.Next() = 0;
    end;

    local procedure ValidateDocumentNoForItem(var Rec: Record "Item Journal Line")
    var
        ItemJournalLine: Record "Item Journal Line";
    begin
        ItemJournalLine.Reset();
        ItemJournalLine.SetRange("Journal Template Name", Rec."Journal Template Name");
        ItemJournalLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
        if ItemJournalLine.FindSet() then
            repeat
                G_L_Entry.Reset();
                G_L_Entry.SetRange("Document No.", ItemJournalLine."Document No.");
                if G_L_Entry.FindFirst() then
                    Error(Error001Err, ItemJournalLine."Document No.", ItemJournalLine."Line No.");
            until ItemJournalLine.Next() = 0;
    end;

    var
        G_L_Entry: Record "G/L Entry";
        Error001Err: Label 'The Records with Document No.: %1 is already exists. Line No.: %2', Comment = '%1=GenJournalLine."Document No.";%2=GenJournalLine."Line No."';
        Error002Err: Label 'The Document No. Should be different for all lines. Document No.: %1.', Comment = '%1=GenJournalLine."Document No."';
    // DD - Document No Validation on the Journals, at the time of posting - END
    procedure UpdateGenLedgerentries()
    var
        StagingTable: Record "Staging Table";
        GLEntry: Record "G/L Entry";
        PostedPurchaseLine: Record "Purch. Inv. Line";
        PostedSalesLine: Record "Sales Invoice Line";
        IsModified: Boolean;
        RecordModified: Integer;
    begin
        GLEntry.Reset();
        GLEntry.SetRange("Document Type", GLEntry."Document Type"::Invoice);
        GLEntry.SetAscending("Entry No.", true);
        if GLEntry.FindSet() then
            repeat
                if GLEntry."Source Type" = GLEntry."Source Type"::Customer then begin
                    PostedSalesLine.Reset();
                    PostedSalesLine.SetRange("Document No.", GLEntry."Document No.");
                    if PostedSalesLine.FindFirst() then begin
                        if GLEntry."Global Dimension 1 Code" <> PostedSalesLine."Shortcut Dimension 1 Code" then begin
                            GLEntry."Global Dimension 1 Code" := PostedSalesLine."Shortcut Dimension 1 Code";
                            IsModified := true;
                        end;
                        if GLEntry."Global Dimension 2 Code" <> PostedSalesLine."Shortcut Dimension 2 Code" then begin
                            GLEntry."Global Dimension 2 Code" := PostedSalesLine."Shortcut Dimension 2 Code";
                            IsModified := true;
                        end;
                        if GLEntry."Shortcut Dimension 3 Code" <> PostedSalesLine.BookingRef_ID then begin
                            GLEntry."Shortcut Dimension 3 Code" := PostedSalesLine.BookingRef_ID;
                            IsModified := true;
                        end;
                        if GLEntry."Shortcut Dimension 4 Code" <> PostedSalesLine."Voucher No Filter" then begin
                            GLEntry."Shortcut Dimension 4 Code" := PostedSalesLine."Voucher No Filter";
                            IsModified := true;
                        end;
                        if GLEntry."Booking ID Filter" <> PostedSalesLine.BookingRef_ID then begin
                            GLEntry."Booking ID Filter" := PostedSalesLine.BookingRef_ID;
                            IsModified := true;
                        end;
                        if GLEntry."Voucher No Filter" <> PostedSalesLine."Voucher No Filter" then begin
                            GLEntry."Voucher No Filter" := PostedSalesLine."Voucher No Filter";
                            IsModified := true;
                        end;
                        if GLEntry.SRVDTFRM <> PostedSalesLine.SRVDTFRM then begin
                            GLEntry.SRVDTFRM := PostedSalesLine.SRVDTFRM;
                            IsModified := true;
                        end;
                        if GLEntry.TRX_Date <> PostedSalesLine.TRX_DATE then begin
                            GLEntry.TRX_Date := PostedSalesLine.TRX_DATE;
                            IsModified := true;
                        end;
                    end;
                end;
                if GLEntry."Source Type" = GLEntry."Source Type"::Vendor then begin
                    PostedPurchaseLine.Reset();
                    PostedPurchaseLine.SetRange("Document No.", GLEntry."Document No.");
                    if PostedPurchaseLine.FindFirst() then begin
                        if GLEntry."Global Dimension 1 Code" <> PostedPurchaseLine."Shortcut Dimension 1 Code" then begin
                            GLEntry."Global Dimension 1 Code" := PostedPurchaseLine."Shortcut Dimension 1 Code";
                            IsModified := true;
                        end;
                        if GLEntry."Global Dimension 2 Code" <> PostedPurchaseLine."Shortcut Dimension 2 Code" then begin
                            GLEntry."Global Dimension 2 Code" := PostedPurchaseLine."Shortcut Dimension 2 Code";
                            IsModified := true;
                        end;
                        if GLEntry."Shortcut Dimension 3 Code" <> PostedPurchaseLine."Booking ID Filter" then begin
                            GLEntry."Shortcut Dimension 3 Code" := PostedPurchaseLine."Booking ID Filter";
                            IsModified := true;
                        end;
                        if GLEntry."Shortcut Dimension 4 Code" <> PostedPurchaseLine."Voucher No Filter" then begin
                            GLEntry."Shortcut Dimension 4 Code" := PostedPurchaseLine."Voucher No Filter";
                            IsModified := true;
                        end;
                        if GLEntry."Booking ID Filter" <> PostedPurchaseLine."Booking ID Filter" then begin
                            GLEntry."Booking ID Filter" := PostedPurchaseLine."Booking ID Filter";
                            IsModified := true;
                        end;
                        if GLEntry."Voucher No Filter" <> PostedPurchaseLine."Voucher No Filter" then begin
                            GLEntry."Voucher No Filter" := PostedPurchaseLine."Voucher No Filter";
                            IsModified := true;
                        end;
                        if GLEntry.SRVDTFRM <> PostedPurchaseLine.SRVDTFRM then begin
                            GLEntry.SRVDTFRM := PostedPurchaseLine.SRVDTFRM;
                            IsModified := true;
                        end;
                        if GLEntry.TRX_Date <> PostedPurchaseLine.TRX_DATE then begin
                            GLEntry.TRX_Date := PostedPurchaseLine.TRX_DATE;
                            IsModified := true;
                        end;
                    end;
                end;

                if IsModified then begin
                    RecordModified := RecordModified + 1;
                    GLEntry.Modify();
                end;
            until GLEntry.Next() = 0;
        Message('Total %1 Records are modified.', RecordModified);
    end;

    procedure DeleteBookingIdforPaymentLines()
    var
        StagingTable: Record "Staging Table";
        GLEntry: Record "G/L Entry";
        PostedPurchaseLine: Record "Purch. Inv. Line";
        PostedSalesLine: Record "Sales Invoice Line";
        IsModified: Boolean;
        RecordModified: Integer;
    begin
        RecordModified := 0;
        GLEntry.Reset();
        GLEntry.SetRange("Document Type", GLEntry."Document Type"::Payment);
        GLEntry.SetAscending("Entry No.", true);
        if GLEntry.FindSet() then begin
            repeat
                GLEntry."Booking ID Filter" := '';
                GLEntry."Voucher No Filter" := '';
                GLEntry.SRVDTFRM := 0D;
                GLEntry.TRX_Date := 0D;
                if GLEntry.Modify() then
                    RecordModified := RecordModified + 1;
            until GLEntry.Next() = 0;

            if RecordModified > 0 then
                Message('Total %1 Records are modified.', RecordModified)
            else
                Message('There is no Records to modify.');
        end;
    end;

    procedure UpdateAgentRef()
    var
        SalesInvHeader: Record "Sales Invoice Header";
        GPostCode: Record "Post Code";
        StagingTable: Record "Staging Table";
        StagingTechnoHeaven: Record "Staging Techno Heaven";
    begin
        SalesInvHeader.Reset();
        SalesInvHeader.SetFilter("Booking ID Filter", '<>%1', '');
        SalesInvHeader.SetRange("Agent Reference", '');
        if SalesInvHeader.FindSet() then
            repeat
                if SalesInvHeader."Travel Box" then begin
                    StagingTable.Reset();
                    StagingTable.SetRange(BOOKING_ID, SalesInvHeader."Booking ID Filter");
                    if SalesInvHeader."Voucher No Filter" <> '' then
                        StagingTable.SetRange("Voucher Number", SalesInvHeader."Voucher No Filter");
                    if StagingTable.FindSet() then
                        repeat
                            GPostCode.Reset();
                            GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
                            IF GPostCode.FindFirst() then
                                IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
                                    SalesInvHeader."Agent Reference" := StagingTable.PURCHASE_ORDER;
                                    SalesInvHeader.Modify();
                                end;
                        until StagingTable.Next() = 0;
                end else
                    if (SalesInvHeader."Techno Heaven") Then begin
                        StagingTechnoHeaven.Reset();
                        StagingTechnoHeaven.SetRange(BOOKING_ID, SalesInvHeader."Booking ID Filter");
                        if SalesInvHeader."Voucher No Filter" <> '' then
                            StagingTechnoHeaven.SetRange("Voucher Number", SalesInvHeader."Voucher No Filter");
                        if StagingTechnoHeaven.FindSet() then
                            repeat
                                GPostCode.Reset();
                                GPostCode.SetRange("Branch Code", StagingTechnoHeaven."Branch Code");
                                IF GPostCode.FindFirst() then
                                    IF StagingTechnoHeaven.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
                                        SalesInvHeader."Agent Reference" := StagingTechnoHeaven.PURCHASE_ORDER;
                                        SalesInvHeader.Modify();
                                    end;
                            until StagingTechnoHeaven.Next() = 0;
                    end;
            until SalesInvHeader.Next() = 0;
        Message('Process Completed.');
    end;

    procedure UpdateAgentRefforCustLedgerentries()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        GPostCode: Record "Post Code";
        StagingTable: Record "Staging Table";
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetAscending("Entry No.", true);
        CustLedgerEntry.SetFilter("Booking ID Filter", '<>%1', '');
        CustLedgerEntry.SetFilter("Agent Reference", '=%1', '');
        if CustLedgerEntry.FindSet() then
            repeat
                StagingTable.Reset();
                StagingTable.SetRange(BOOKING_ID, CustLedgerEntry."Booking ID Filter");
                if CustLedgerEntry."Voucher No Filter" <> '' then
                    StagingTable.SetRange("Voucher Number", CustLedgerEntry."Voucher No Filter");
                if StagingTable.FindSet() then
                    repeat
                        GPostCode.Reset();
                        GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
                        IF GPostCode.FindFirst() then
                            IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
                                CustLedgerEntry."Agent Reference" := StagingTable.PURCHASE_ORDER;
                                CustLedgerEntry.Modify();
                            end;
                        IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then begin
                            CustLedgerEntry."Agent Reference" := StagingTable.PURCHASE_ORDER;
                            CustLedgerEntry.Modify();
                        end;
                    until StagingTable.Next() = 0;
            until CustLedgerEntry.Next() = 0;
        Message('Process Completed.');
    end;

    procedure DeleteBookingIdforIncorrectRecords()
    var
        GLEntry: Record "G/L Entry";
        RecordModified: Integer;
    begin
        RecordModified := 0;
        GLEntry.Reset();
        GLEntry.SetRange("Booking ID Filter", 'DA_UAE349524');
        GLEntry.SetAscending("Entry No.", true);
        if GLEntry.FindSet() then begin
            repeat
                GLEntry."Booking ID Filter" := '';
                GLEntry."Voucher No Filter" := '';
                GLEntry.SRVDTFRM := 0D;
                GLEntry.TRX_Date := 0D;
                if GLEntry.Modify() then
                    RecordModified := RecordModified + 1;
            until GLEntry.Next() = 0;

            if RecordModified > 0 then
                Message('Total %1 Records are modified.', RecordModified)
            else
                Message('There is no Records to modify.');
        end;
    end;

    procedure UpdateCustomfieldWhenReversal(SourceGLEntry: Record "G/L Entry")
    var
        ReversedGLEntry: Record "G/L Entry";
    begin
        ReversedGLEntry.Reset();
        ReversedGLEntry.SetRange("Reversed Entry No.", SourceGLEntry."Entry No.");
        if ReversedGLEntry.FindSet() then
            repeat
                ReversedGLEntry.TRX_Date := SourceGLEntry.TRX_Date;
                ReversedGLEntry.SRVDTFRM := SourceGLEntry.SRVDTFRM;
                ReversedGLEntry."Booking ID Filter" := SourceGLEntry."Booking ID Filter";
                ReversedGLEntry."Voucher No Filter" := SourceGLEntry."Voucher No Filter";
                ReversedGLEntry."Customer/Supplier Name" := SourceGLEntry."Customer/Supplier Name";
                ReversedGLEntry."Dimension Set ID" := SourceGLEntry."Dimension Set ID";
                ReversedGLEntry.Modify();
            until ReversedGLEntry.Next() = 0;
    end;
}