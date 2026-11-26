codeunit 50149 "Event Management_DAT"
{
    Permissions = tabledata "Dimension Set Entry" = rimd, tabledata "G/L Entry" = rimd, tabledata "Cust. Ledger Entry" = rimd, tabledata "Vendor Ledger Entry" = rimd;


    //START G/L Entry Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertGLEntry(var Rec: Record "G/L Entry"; RunTrigger: Boolean)
    var
        User: Record User;
    begin
        Rec."User ID" := CopyStr(UserId, 1, 50);    //Pradeep@BEG---12/04/2020
                                                    //Pradeep@BEG----07/12/2020---Start
        User.Reset();
        User.SetRange("User Name", UserId);
        User.SetFilter("Full Name", '<>%1', '');
        if User.FindFirst() then begin
            Rec."User Created Name" := CopyStr(User."Full Name", 1, 50);
            Rec."User Created Date" := CurrentDateTime;
            Rec.Modify();
        end;

        //Pradeep@BEG----07/12/2020---End
    end;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterModifyEvent', '', false, false)]
    local procedure OnAfterModifyGLEntry(var Rec: Record "G/L Entry"; var xRec: Record "G/L Entry"; RunTrigger: Boolean)
    begin
        Rec."User ID" := CopyStr(UserId, 1, 50);    //Pradeep@BEG---12/04/2020
    end;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterRenameEvent', '', false, false)]
    local procedure OnAfterRenameGLEntry(var Rec: Record "G/L Entry"; var xRec: Record "G/L Entry"; RunTrigger: Boolean)
    begin
        Rec."User ID" := CopyStr(UserId, 1, 50);    //Pradeep@BEG---12/04/2020
    end;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", 'OnAfterCopyGLEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyGLEntryFromGenJnlLine(var GLEntry: Record "G/L Entry"; var GenJournalLine: Record "Gen. Journal Line")
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
        StagingTable: Record "Staging Table";
    begin

        //Pradeep@BEG---12/12/2020----Start
        //BEGNIYAZ
        if GenJournalLine."From Template" = true then
            GLEntry."From Template" := GenJournalLine."From Template";
        GLEntry.TRX_Date := GenJournalLine.TRX_Date;
        GLEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
        GLEntry."Agent Reference" := GenJournalLine."Agent Reference";
        GLEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter";
        GLEntry."Staging Line No." := GenJournalLine."Staging Line No.";
        GLEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";

        //BEGNIYAZ
        GLEntry."Org.System Line no." := GenJournalLine."Org.System Line no.";
        // DD - RUN -2
        if GenJournalLine."Customer/Supplier Name" = '' then begin
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Customer then begin
                Customer.Reset();
                Customer.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Customer.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Customer.Name;
                    GenJournalLine."Customer/Supplier Name" := Customer.Name;
                end;
            end;
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Vendor then begin
                Vendor.Reset();
                Vendor.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Vendor.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Vendor.Name;
                    GenJournalLine."Customer/Supplier Name" := Vendor.Name;
                    // GLEntry."Customer/Supplier Name" := CopyStr(Vendor.Name, 1, 50);
                end;
            end;
        end
        else
            GLEntry."Customer/Supplier Name" := GenJournalLine."Customer/Supplier Name";
        if GLEntry."Customer/Supplier Name" = '' then
            GLEntry."Customer/Supplier Name" := GenJournalLine.Description;
        // GLEntry."Customer/Supplier Name" := CopyStr(GenJournalLine.Description, 1, 50);
        GLEntry."Item Type Code" := GenJournalLine."Item Type Code";
        if GenJournalLine."Customer/Supplier Name" = '' then begin
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Customer then begin
                Customer.Reset();
                Customer.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Customer.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Customer.Name;
                    GenJournalLine."Customer/Supplier Name" := Customer.Name;
                    // GLEntry."Customer/Supplier Name" := CopyStr(Customer.Name, 1, 50);
                end;
            end;
            if GenJournalLine."Bal. Account Type" = GenJournalLine."Bal. Account Type"::Vendor then begin
                Vendor.Reset();
                Vendor.SetRange("No.", GenJournalLine."Bal. Account No.");
                if Vendor.FindFirst() then begin
                    GLEntry."Customer/Supplier Name" := Vendor.Name;
                    GenJournalLine."Customer/Supplier Name" := Vendor.Name;
                    // GLEntry."Customer/Supplier Name" := CopyStr(Vendor.Name, 1, 50);
                end;
            end;
        end;

        GLEntry."Tax Area Code" := GenJournalLine."Tax Area Code";
        //Pradeep@BEG---12/12/2020----end
        //   {
        //Pradeep@BEG---22/12/2020----Start
        if GenJournalLine."Booking ID Filter" = '' then
            GLEntry."Booking ID Filter" := CopyStr(GLEntry.UpdateGLentriesBookingIDValue(GenJournalLine), 1, 20);
        if GenJournalLine.TRX_Date = 0D then
            GLEntry.TRX_Date := GLEntry.UpdateGLentriesTRXDateValue(GenJournalLine);
        if GenJournalLine.SRVDTFRM = 0D then
            GLEntry.SRVDTFRM := GLEntry.UpdateGLentriesSRVdateValue(GenJournalLine);
        if GenJournalLine."Voucher No Filter" = '' then
            GLEntry."Voucher No Filter" := CopyStr(GLEntry.UpdateGLentriesVoucherValue(GenJournalLine), 1, 20);
        if GenJournalLine."Agent Reference" = '' then
            GLEntry."Agent Reference" := CopyStr(GLEntry.UpdateGLentriesAgentRefValue(GenJournalLine), 1, 50);
        if GenJournalLine."Customer/Supplier Name" = '' then
            GLEntry."Customer/Supplier Name" := GLEntry.UpdateGLentriesCustSuppValue(GenJournalLine);
        // GLEntry."Customer/Supplier Name" := CopyStr(GLEntry.UpdateGLentriesCustSuppValue(GenJournalLine), 1, 50);
        if GLEntry."Tax Area Code" = '' then
            GLEntry."Tax Area Code" := GLEntry.UpdateGLentriesTaxAreCode(GenJournalLine);
        //Pradeep@BEG---22/12/2020----End

        if GLEntry."Document Type" = GLEntry."Document Type"::Invoice then begin
            StagingTable.Reset();
            StagingTable.SetRange(BOOKING_ID, GLEntry."Booking ID Filter");
            if StagingTable.FindFirst() then begin
                if GLEntry."Global Dimension 1 Code" = '' then
                    GLEntry."Global Dimension 1 Code" := StagingTable."Branch Code";
                if GLEntry."Global Dimension 2 Code" = '' then
                    GLEntry."Global Dimension 2 Code" := StagingTable."Department Code";
                if GLEntry."Shortcut Dimension 3 Code" = '' then
                    GLEntry."Shortcut Dimension 3 Code" := StagingTable.BOOKING_ID;
                if GLEntry."Shortcut Dimension 4 Code" = '' then
                    GLEntry."Shortcut Dimension 4 Code" := StagingTable."Voucher Number";
                if GLEntry."Booking ID Filter" = '' then
                    GLEntry."Booking ID Filter" := StagingTable.BOOKING_ID;
                if GLEntry."Voucher No Filter" = '' then
                    GLEntry."Voucher No Filter" := StagingTable."Voucher Number";
                if GLEntry.SRVDTFRM = 0D then
                    GLEntry.SRVDTFRM := StagingTable.SRVDTFRM;
                if GLEntry.TRX_Date = 0D then
                    GLEntry.TRX_Date := StagingTable.TRX_DATE;
            end;
        end;
    end;
    //END "G/L Entry" Customization - DAT upgrade Dhaval Dangar

    //START Customer Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterValidateEvent', "Gen. Bus. Posting Group", false, false)]
    local procedure OnAfterValidateCustomerGenBusPostingGroup(var Rec: Record Customer; var xRec: Record Customer; CurrFieldNo: Integer)
    begin
        //BEGNIYAZ
        Rec.TestField("Tax Area Code");
        //BEGNIYAZ
    end;
    //END Customer Customization - DAT upgrade Dhaval Dangar

    //START "Cust. Ledger Entry" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertCustLedgerEntry(var Rec: Record "Cust. Ledger Entry"; RunTrigger: Boolean)
    var
        User: Record User;
        Customer: Record Customer;
    begin
        Rec."User ID" := CopyStr(UserId, 1, 50);  //Pradeep@BEG---09122020
                                                  //Pradeep@BEG----07/12/2020---Start
        User.Reset();
        User.SetRange("User Name", UserId);
        User.SetFilter("Full Name", '<>%1', '');
        if User.FindFirst() then begin
            Clear(Customer);
            if Customer.Get(Rec."Customer No.") then
                Rec.Validate("Customer Name", Customer.Name);
            Rec."User Created Name" := CopyStr(User."Full Name", 1, 50);
            Rec."User Created Date" := CurrentDateTime;
            Rec.Modify();
        end;
        //Pradeep@BEG----07/12/2020---End
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterCopyCustLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyCustLedgerEntryFromGenJnlLine(var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    begin
        //BEGNIYAZ
        CustLedgerEntry.TRX_Date := GenJournalLine.TRX_Date;
        CustLedgerEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
        CustLedgerEntry."Agent Reference" := GenJournalLine."Agent Reference";
        CustLedgerEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter";
        //BEGNIYAZ
        CustLedgerEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";  //Pradeep@BEG---07/12/2020
        CustLedgerEntry."From Template" := GenJournalLine."From Template";  //Pradeep@BEG---24/12/2020
    end;
    //END "G/L Entry" Customization - DAT upgrade Dhaval dangar

    //START Vendor Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterValidateEvent', "Gen. Bus. Posting Group", false, false)]
    local procedure OnAfterValidateVendorGenBusPostingGroup(var Rec: Record Vendor; var xRec: Record Vendor; CurrFieldNo: Integer)
    begin
        //BEGNIYAZ
        Rec.TestField("Tax Area Code");
        //BEGNIYAZ
    end;
    //END Vendor Customization - DAT upgrade Dhaval Dangar

    //START "Vendor Ledger Entry" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertVendorLedgerEntry(var Rec: Record "Vendor Ledger Entry"; RunTrigger: Boolean)
    var
        User: Record User;
        Vendor: Record Vendor;
    begin
        Rec."User ID" := CopyStr(UserId, 1, 50);  //Pradeep@BEG---09122020
                                                  //Pradeep@BEG----07/12/2020---Start
        User.Reset();
        User.SetRange("User Name", UserId);
        User.SetFilter("Full Name", '<>%1', '');
        if User.FindFirst() then begin
            Clear(Vendor);
            if Vendor.Get(Rec."Vendor No.") then
                Rec.Validate("Vendor Name", Vendor.Name);
            Rec."User Created Name" := CopyStr(User."Full Name", 1, 50);
            Rec."User Created Date" := CurrentDateTime;
            Rec.Modify();
        end;
        //Pradeep@BEG----07/12/2020---End
    end;

    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", 'OnAfterCopyVendLedgerEntryFromGenJnlLine', '', false, false)]
    local procedure OnAfterCopyVendLedgerEntryFromGenJnlLine(var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    var
        GLSetup: Record "General Ledger Setup";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        Dimensionmanagement: Codeunit DimensionManagement;
    begin
        //BEGNIYAZ
        VendorLedgerEntry.TRX_Date := GenJournalLine.TRX_Date;
        VendorLedgerEntry.SRVDTFRM := GenJournalLine.SRVDTFRM;
        VendorLedgerEntry."Booking ID Filter" := GenJournalLine."Booking ID Filter"; //BEGSuba
        VendorLedgerEntry."Agent Reference" := GenJournalLine."Agent Reference";
        //BEGNIYAZ
        VendorLedgerEntry."Voucher No Filter" := GenJournalLine."Voucher No Filter";   //Pradeep@BEG---07/12/2020
        VendorLedgerEntry."From Template" := GenJournalLine."From Template";          //Pradeep@BEG---24/12/2020

        GLSetup.Get();
        TempDimSetEntry.Reset();
        TempDimSetEntry.DeleteAll();
        if GenJournalLine."Shortcut Dimension 1 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
            TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Shortcut Dimension 1 Code");
            TempDimSetEntry.Insert();
        end;
        if GenJournalLine."ShortCut Dimension 2 Code" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
            TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Shortcut Dimension 2 Code");
            TempDimSetEntry.Insert();
        end;
        if GenJournalLine."Booking ID Filter" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
            TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Booking ID Filter");
            TempDimSetEntry.Insert();
        end;
        if GenJournalLine."Voucher No Filter" <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
            TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Voucher No Filter");
            TempDimSetEntry.Insert();
        end;
        VendorLedgerEntry.Validate("Dimension Set ID", (Dimensionmanagement.GetDimensionSetID(TempDimSetEntry)));
    end;

    //END "Vendor Ledger Entry" Customization - DAT upgrade Dhaval Dangar

    //START "Sales Header" Customization - DAT upgrade Dhaval Dangar
    // This is used for Ignor the commented codeon the procedure InitRecord() In NAV.
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeInitPostingDescription', '', false, false)]
    local procedure OnBeforeInitPostingDescription(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;
    //End "Sales Line" Customization - DAT upgrade Dhaval Dangar

    //START "Sales Line" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateNoOnBeforeUpdateDates', '', false, false)]
    local procedure OnValidateNoOnBeforeUpdateDates(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; CallingFieldNo: Integer; var IsHandled: Boolean; var TempSalesLine: Record "Sales Line" temporary)
    begin
        //Pradeep@BEG---Start---09/12/2020
        SalesLine.TRX_Date := SalesHeader.TRX_Date;
        SalesLine.SRVDTFRM := SalesHeader.SRVDTFRM;
        SalesLine.BookingRef_ID := SalesHeader."Booking ID Filter";
        SalesLine."Voucher No Filter" := SalesHeader."Voucher No Filter";
        SalesLine."Agent Reference" := SalesHeader."Agent Reference";
        //Pradeep@BEG---End---09/12/2020
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnValidateNoOnBeforeCheckPostingSetups', '', false, false)]
    local procedure OnValidateNoOnBeforeCheckPostingSetups(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    var
        SalesHeader: Record "Sales Header";
        PostingSetupMgt: Codeunit PostingSetupManagement;
    begin
        IsHandled := true;
        if SalesLine.Type <> SalesLine.Type::" " then
            if not SalesLine.IsTemporary() then begin
                PostingSetupMgt.CheckGenPostingSetupSalesAccount(SalesLine."Gen. Bus. Posting Group", SalesLine."Gen. Prod. Posting Group");
                PostingSetupMgt.CheckGenPostingSetupCOGSAccount(SalesLine."Gen. Bus. Posting Group", SalesLine."Gen. Prod. Posting Group");
                PostingSetupMgt.CheckVATPostingSetupSalesAccount(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group");

                //BEGNiyAZ
                SalesHeader.Reset();
                SalesHeader.SetRange("No.", SalesLine."Document No.");
                if SalesHeader.FindSet() then
                    repeat
                        if SalesHeader."Tax Area Code" <> '' then
                            SalesLine.Validate("Tax Area Code", SalesHeader."Tax Area Code");
                        //BEGNIYAZ

                        SalesLine.AssignVATSetupFields();//DAT001
                    until SalesHeader.Next() = 0;
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", 'OnGetDeferralPostDate', '', false, false)]
    local procedure OnGetDeferralPostDate(SalesHeader: Record "Sales Header"; var DeferralPostingDate: Date; SalesLine: Record "Sales Line")
    begin
        //SKS 121018
        DeferralPostingDate := SalesLine."Requested Delivery Date";
    end;
    //END "Sales Line" Customization - DAT upgrade Dhaval Dangar

    //START "Purchase Line" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterInitHeaderDefaults', '', false, false)]
    local procedure OnAfterInitHeaderDefaults(var PurchLine: Record "Purchase Line"; PurchHeader: Record "Purchase Header"; var TempPurchLine: record "Purchase Line" temporary)
    begin
        //Pradeep@BEG---09/12/2020---Start
        PurchLine.TRX_Date := PurchHeader.TRX_Date;
        PurchLine.SRVDTFRM := PurchHeader.SRVDTFRM;
        PurchLine."Booking ID Filter" := PurchHeader."Booking ID Filter";
        PurchLine."Voucher No Filter" := PurchHeader."Voucher No Filter";
        PurchLine."Agent Reference" := PurchHeader."Agent Reference";
        //Pradeep@BEG---09/12/2020---End
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnBeforeValidateVATProdPostingGroup', '', false, false)]
    local procedure OnBeforeValidateVATProdPostingGroup(var PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        //Beg.viki 25Sep19 gl acc change deleting po nos
        if (PurchaseLine."No." <> xPurchaseLine."No.") and (PurchaseLine."Customised PO No." = '') and (xPurchaseLine."Customised PO Line No." = 0) then begin
            PurchaseLine."Customised PO No." := xPurchaseLine."Customised PO No.";
            PurchaseLine."Customised PO Line No." := xPurchaseLine."Customised PO Line No.";
        end;
        //Beg.viki 25Sep19 gl acc change deleting po nos

        if xPurchaseLine."No." <> '' then  //BEGSuba 09262019
            if xPurchaseLine."No." <> PurchaseLine."No." then begin
                PurchaseLine.Validate(Quantity, xPurchaseLine.Quantity);
                PurchaseLine.Validate("Unit of Measure Code", xPurchaseLine."Unit of Measure Code");
                PurchaseLine.Validate("Direct Unit Cost", xPurchaseLine."Direct Unit Cost");
                PurchaseLine.Validate("Line Amount", xPurchaseLine."Line Amount");
                PurchaseLine.Validate("Voucher No Filter", xPurchaseLine."Voucher No Filter");
                PurchaseLine.Validate("Booking ID Filter", xPurchaseLine."Booking ID Filter");
                PurchaseLine.Validate("Line Discount %", xPurchaseLine."Line Discount %");
                PurchaseLine.Validate("Tax Deferred Not Invoiced", xPurchaseLine."Tax Deferred Not Invoiced");
            end;
    end;
    //END "Purchase Line" Customization - DAT upgrade Dhaval Dangar



    //START "Gen. Journal Line" Customization - DAT upgrade Dhaval Dangar

    // The custom Fields are not available in the table "Prepayment Inv. Line Buffer".
    //  [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPrepmtInvBuffer', '', false, false)]
    //  local procedure OnAfterCopyGenJnlLineFromPrepmtInvBuffer(PrepmtInvLineBuffer: Record "Prepayment Inv. Line Buffer"; var GenJournalLine: Record "Gen. Journal Line")
    //  begin
    //      //Pradeep@BEG---09/12/2020---Start
    //      GenJournalLine.SRVDTFRM := PrepmtInvLineBuffer.SRVDTFRM;
    //      GenJournalLine."Voucher No Filter" := PrepmtInvLineBuffer."Voucher No Filter";
    //      GenJournalLine."Org.System Line No." := PrepmtInvLineBuffer."Org.System Line No.";
    //      GenJournalLine."Item Type Code" := PrepmtInvLineBuffer."Item Type Code";
    //      GenJournalLine."Customer/Supplier Name" := PrepmtInvLineBuffer."Customer/Supplier Name";
    //      GenJournalLine."Booking ID Filter" := PrepmtInvLineBuffer."Booking ID Filter";
    //      GenJournalLine.TRX_Date := PrepmtInvLineBuffer.TRX_Date;
    //      GenJournalLine."Agent Reference" := PrepmtInvLineBuffer."Agent Reference";
    //      GenJournalLine."Deferred Document No." := PrepmtInvLineBuffer."Deferred Document No";
    //      GenJournalLine."Deferred Doc. Line No." := PrepmtInvLineBuffer."Deferred Doc. Line No.";
    //      GenJournalLine."Staging Line No." := PrepmtInvLineBuffer."Staging Line No.";
    //      //Pradeep@BEG---09/12/2020---End
    //  end;


    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPurchHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromPurchHeader(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        //Pradeep@BEG---09/12/2020---Start
        GenJournalLine."From Template" := PurchaseHeader."From Template";
        GenJournalLine."Tax Area Code" := PurchaseHeader."Tax Area Code";
        GenJournalLine.SRVDTFRM := PurchaseHeader.SRVDTFRM;
        GenJournalLine."Voucher No Filter" := PurchaseHeader."Voucher No Filter";
        // GenJournalLine."Customer/Supplier Name" := CopyStr(PurchaseHeader."Buy-from Vendor Name", 1, 50);
        GenJournalLine."Customer/Supplier Name" := PurchaseHeader."Buy-from Vendor Name";
        GenJournalLine."Booking ID Filter" := PurchaseHeader."Booking ID Filter";
        GenJournalLine.TRX_Date := PurchaseHeader.TRX_Date;
        GenJournalLine."Agent Reference" := PurchaseHeader."Agent Reference";
        //Pradeep@BEG---09/12/2020---End
    end;


    // There is not Referance for table "Prepayment Inv. Line Buffer". Also The custom Fields are not available in the table "Prepayment Inv. Line Buffer".
    // [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPurchHeaderPrepmt', '', false, false)]
    // local procedure OnAfterCopyGenJnlLineFromPurchHeaderPrepmt(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    // begin
    //     //Pradeep@BEG---09/12/2020---Start
    //     GenJournalLine.SRVDTFRM := InvoicePostBuffer.SRVDTFRM;
    //     GenJournalLine."Voucher No Filter" := InvoicePostBuffer."Voucher No Filter";
    //     GenJournalLine."Org.System Line No." := InvoicePostBuffer."Org.System Line No.";
    //     GenJournalLine."Item Type Code" := InvoicePostBuffer."Item Type Code";
    //     GenJournalLine."Customer/Supplier Name" := InvoicePostBuffer."Customer/Supplier Name";
    //     GenJournalLine."Booking ID Filter" := InvoicePostBuffer."Booking ID Filter";
    //     GenJournalLine.TRX_Date := InvoicePostBuffer.TRX_Date;
    //     GenJournalLine."Agent Reference" := InvoicePostBuffer."Agent Reference";
    //     GenJournalLine."Deferred Document No." := InvoicePostBuffer."Deferred Document No";
    //     GenJournalLine."Deferred Doc. Line No." := InvoicePostBuffer."Deferred Doc. Line No.";
    //     GenJournalLine."Staging Line No." := InvoicePostBuffer."Staging Line No.";
    //     //Pradeep@BEG---09/12/2020---End
    // end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromPurchHeaderPrepmtPost', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromPurchHeaderPrepmtPost(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line"; UsePmtDisc: Boolean)
    begin
        //Pradeep@BEG---09/12/2020---Start
        GenJournalLine."From Template" := PurchaseHeader."From Template";
        GenJournalLine.SRVDTFRM := PurchaseHeader.SRVDTFRM;
        GenJournalLine."Voucher No Filter" := PurchaseHeader."Voucher No Filter";
        GenJournalLine."Customer/Supplier Name" := PurchaseHeader."Buy-from Vendor Name";
        // GenJournalLine."Customer/Supplier Name" := CopyStr(PurchaseHeader."Buy-from Vendor Name", 1, 50);
        GenJournalLine."Booking ID Filter" := PurchaseHeader."Booking ID Filter";
        GenJournalLine.TRX_Date := PurchaseHeader.TRX_Date;
        GenJournalLine."Agent Reference" := PurchaseHeader."Agent Reference";
        //Pradeep@BEG---09/12/2020---End
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", 'OnAfterCopyGenJnlLineFromSalesHeader', '', false, false)]
    local procedure OnAfterCopyGenJnlLineFromSalesHeader(SalesHeader: Record "Sales Header"; var GenJournalLine: Record "Gen. Journal Line")
    begin
        //Pradeep@BEG---09/12/2020---Start
        GenJournalLine."From Template" := SalesHeader."From Template";
        GenJournalLine."Tax Area Code" := SalesHeader."Tax Area Code";
        GenJournalLine.SRVDTFRM := SalesHeader.SRVDTFRM;
        GenJournalLine."Voucher No Filter" := SalesHeader."Voucher No Filter";
        // GenJournalLine."Customer/Supplier Name" := CopyStr(SalesHeader."Sell-to Customer Name", 1, 50);
        // DD - RUN -2
        GenJournalLine."Customer/Supplier Name" := SalesHeader."Sell-to Customer Name";
        GenJournalLine."Booking ID Filter" := SalesHeader."Booking ID Filter";
        GenJournalLine.TRX_Date := SalesHeader.TRX_Date;
        GenJournalLine."Agent Reference" := SalesHeader."Agent Reference";
        //Pradeep@BEG---09/12/2020---End
    end;
    //END "Gen. Journal Line" Customization - DAT upgrade Dhaval Dangar


    //START "Sales Invoice Line" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Sales Invoice Line", 'OnAfterInitFromSalesLine', '', false, false)]
    local procedure OnAfterInitFromSalesLineToSalesInvoiceLine(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line")
    var
        User: Record User;
    begin
        //BEGSuba 10282019
        SalesInvLine."User Id" := CopyStr(UserId, 1, 50);
        User.SetRange(User."User Name", UserId);
        if User.FindFirst() then;
        SalesInvLine."User Created Date" := CreateDateTime(WorkDate(), Time);
        SalesInvLine."User Created Name" := CopyStr(User."Full Name", 1, 50);
    end;
    //END "Sales Invoice Line" Customization - DAT upgrade Dhaval Dangar


    //START "Sales Cr.Memo Line" Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Table, Database::"Sales Cr.Memo Line", 'OnAfterInitFromSalesLine', '', false, false)]
    local procedure OnAfterInitFromSalesLineToSalesCrMemoLine(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesLine: Record "Sales Line")
    var
        User: Record User;
    begin
        //BEGSuba 10282019
        User.Reset();
        User.SetRange("User Name", UserId);
        if User.FindFirst() then;
        SalesCrMemoLine."User ID" := CopyStr(User."Full Name", 1, 50);
        SalesCrMemoLine."User Created Date" := CreateDateTime(WorkDate(), Time);
        SalesCrMemoLine."User Created Name" := CopyStr(User."Full Name", 1, 50);
        SalesCrMemoLine.SRVDTFRM := SalesLine.SRVDTFRM;
        SalesCrMemoLine.TRX_Date := SalesLine.TRX_Date;
        SalesCrMemoLine.BookingRef_ID := SalesLine.BookingRef_ID;
        SalesCrMemoLine."Voucher No Filter" := SalesLine."Voucher No Filter";
        SalesCrMemoLine."Tax Area Code" := SalesLine."Tax Area Code";
        //BEGSuba 10282019
    end;
    //END "Sales Cr.Memo Line" Customization - DAT upgrade Dhaval Dangar


    //START "Purchase Statistics" Page Customization - DAT upgrade Dhaval Dangar
    [EventSubscriber(ObjectType::Page, Page::"Purchase Statistics", 'OnAfterCalculateTotals', '', false, false)]
    local procedure OnAfterCalculateTotals(var PurchHeader: Record "Purchase Header"; var TotalPurchLine: Record "Purchase Line"; var TotalPurchLineLCY: Record "Purchase Line"; var TotalAmt1: Decimal; var TotalAmt2: Decimal)
    begin
        //BEGSuba
        IF TotalPurchLine."VAT Difference" < 0 THEN
            TotalPurchLine."Tax Deferred Not Invoiced" := (TotalPurchLine."Amount Including VAT" - TotalPurchLine."Line Amount") - ABS(TotalPurchLine."VAT Difference")
        ELSE
            TotalPurchLine."Tax Deferred Not Invoiced" := (TotalPurchLine."Amount Including VAT" - TotalPurchLine."Line Amount") + TotalPurchLine."VAT Difference";
    end;
    //END "Purchase Statistics" Page Customization - DAT upgrade Dhaval Dangar

    //START "Invoice Post. Buffer" Page Customization - DAT upgrade Dhaval Dangar

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Post Invoice Events", 'OnAfterPrepareInvoicePostingBuffer', '', false, false)]
    local procedure OnAfterPrepareInvoicePostingBuffer(var SalesLine: Record "Sales Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer")
    VAR
        User: Record User;
        Customer: Record Customer;
    begin
        //Pradeep@BEG---09122020---End
        InvoicePostingBuffer."From Template" := SalesLine."From Template";
        InvoicePostingBuffer.SRVDTFRM := SalesLine.SRVDTFRM;
        InvoicePostingBuffer."Booking ID Filter" := SalesLine.BookingRef_ID;
        InvoicePostingBuffer."Voucher No Filter" := SalesLine."Voucher No Filter";
        InvoicePostingBuffer."Org.System Line No." := SalesLine."Line No.";
        InvoicePostingBuffer."User Id" := UserId;
        InvoicePostingBuffer."User Created Date" := WorkDate();
        User.Reset();
        User.SetRange("User Name", UserId);
        if User.FindSet() then;
        InvoicePostingBuffer."User Created Name" := User."Full Name";
        InvoicePostingBuffer."Item Type Code" := SalesLine."No.";
        InvoicePostingBuffer."Tax Area Code" := SalesLine."Tax Area Code";
        InvoicePostingBuffer.TRX_Date := SalesLine.TRX_Date;
        InvoicePostingBuffer."Agent Reference" := SalesLine."Agent Reference";
        Customer.SetRange("No.", SalesLine."Sell-to Customer No.");
        if Customer.FindSet() then;
        // DD - RUN -1
        InvoicePostingBuffer."Customer/Supplier Name" := Customer.Name;
        //Pradeep@BEG---09122020---End
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch. Post Invoice Events", 'OnAfterPrepareInvoicePostingBuffer', '', false, false)]
    local procedure OnAfterPrepareInvoicePostingBufferPurchase(var PurchaseLine: Record "Purchase Line"; var InvoicePostingBuffer: Record "Invoice Posting Buffer")
    VAR
        User: Record User;
        Vendor: Record Vendor;
    begin
        //Pradeep@BEG---09/12/2020---Start
        InvoicePostingBuffer."From Template" := PurchaseLine."From Template";
        InvoicePostingBuffer."Booking ID Filter" := PurchaseLine."Booking ID Filter";
        InvoicePostingBuffer."Voucher No Filter" := PurchaseLine."Voucher No Filter";
        InvoicePostingBuffer.SRVDTFRM := PurchaseLine.SRVDTFRM;
        InvoicePostingBuffer.TRX_Date := PurchaseLine.TRX_Date;
        InvoicePostingBuffer."Agent Reference" := PurchaseLine."Agent Reference";
        Vendor.Reset();
        Vendor.SetRange("No.", PurchaseLine."Buy-from Vendor No.");
        if Vendor.FindSet() then;
        InvoicePostingBuffer."Customer/Supplier Name" := Vendor.Name;
        InvoicePostingBuffer."Tax Area Code" := PurchaseLine."Tax Area Code";
        InvoicePostingBuffer."Item Type Code" := PurchaseLine."No.";
        InvoicePostingBuffer."Org.System Line No." := PurchaseLine."Line No.";
        User.Reset();
        User.SetRange("User Name", UserId);
        if User.FindSet() then;
        InvoicePostingBuffer."User Id" := UserId;
        InvoicePostingBuffer."User Created Date" := WorkDate();
        InvoicePostingBuffer."User Created Name" := User."Full Name";
        //Pradeep@BEG---09/12/2020---Start
    end;
    //End "Invoice Post. Buffer" Page Customization - DAT upgrade Dhaval Dangar

    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEvent(var Rec: Record Customer)
    begin
        Rec.Validate("Currency Code", 'AED');
    end;

    [EventSubscriber(ObjectType::Table, Database::Vendor, 'OnAfterInsertEvent', '', false, false)]
    local procedure OnAfterInsertEventVendor(var Rec: Record Vendor)
    begin
        Rec.Validate("Currency Code", 'AED');
    end;

    // DD- START - 04/07/2025
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeValidateEvent, "Amount (LCY)", false, false)]
    local procedure OnBeforeValidateAmountLCYEvent(var Rec: Record "Gen. Journal Line")
    begin
        Rec.ValidateAmounts(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Employee, OnAfterInsertEvent, '', false, false)]
    local procedure OnAfterInsertEmployee(var Rec: Record Employee)
    var
        DimensionValue: Record "Dimension Value";
        DefaultDimension: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Dimension: Record Dimension;
    begin
        Clear(GeneralLedgerSetup);
        GeneralLedgerSetup.Get();

        Dimension.Reset();
        Dimension.SetRange(Code, GeneralLedgerSetup."Shortcut Dimension 6 Code");
        if Dimension.FindFirst() then;

        Clear(DimensionValue);
        DimensionValue.Init();
        DimensionValue."Dimension Code" := GeneralLedgerSetup."Shortcut Dimension 6 Code";
        DimensionValue.Code := Rec."No.";
        DimensionValue.Name := Rec."Search Name";
        DimensionValue."Dimension Value Type" := DimensionValue."Dimension Value Type"::Standard;
        DimensionValue.Blocked := false;
        DimensionValue.Indentation := 0;
        DimensionValue."Global Dimension No." := 6;
        DimensionValue."Dimension Value ID" := GetDimensionValueID();
        DimensionValue."Last Modified Date Time" := CurrentDateTime;
        DimensionValue."Dimension Id" := Dimension.SystemId;
        DimensionValue.Insert();

        Clear(DefaultDimension);
        DefaultDimension.Init();
        DefaultDimension."Table ID" := Database::Employee;
        DefaultDimension."No." := Rec."No.";
        DefaultDimension."Dimension Code" := GeneralLedgerSetup."Shortcut Dimension 6 Code";
        DefaultDimension."Dimension Value Code" := Rec."No.";
        DefaultDimension."Table Caption" := Rec.TableCaption;
        DefaultDimension."Dimension Value Name" := Rec."Search Name";
        DefaultDimension.DimensionId := Dimension.SystemId;
        DefaultDimension.Insert();
    end;

    local procedure GetDimensionValueID(): Integer
    var
        DimensionValue: Record "Dimension Value";
    begin
        DimensionValue.Reset();
        DimensionValue.SetCurrentKey("Dimension Value ID");
        DimensionValue.FindLast();
        exit(DimensionValue."Dimension Value ID" + 1);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Employee", 'OnAfterModifyEvent', '', true, true)]
    local procedure OnAfterModifyEmployee(var Rec: Record Employee)
    var
        DimensionValue: Record "Dimension Value";
        DefaultDimension: Record "Default Dimension";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        Clear(GeneralLedgerSetup);
        GeneralLedgerSetup.Get();

        DimensionValue.Reset();
        DimensionValue.SetRange("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 6 Code");
        DimensionValue.SetRange(Code, Rec."No.");
        if DimensionValue.FindFirst() then
            if DimensionValue.Name <> Rec."Search Name" then begin
                DimensionValue.Name := Rec."Search Name";
                DimensionValue.Modify();
            end;

        DefaultDimension.Reset();
        DefaultDimension.SetRange("Table ID", Database::Employee);
        DefaultDimension.SetRange("No.", Rec."No.");
        DefaultDimension.SetRange("Dimension Code", GeneralLedgerSetup."Shortcut Dimension 6 Code");
        if DefaultDimension.FindFirst() then
            if DefaultDimension."Dimension Value Name" <> Rec."Search Name" then begin
                DefaultDimension."Dimension Value Name" := Rec."Search Name";
                DefaultDimension.Modify();
            end;
    end;
    // DD- END - 04/07/2025

    // VAT Diffrances Releted Modification - DD - START
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnUpdateVATOnLinesOnAfterCalculateAmounts, '', false, false)]
    local procedure OnUpdateVATOnLinesOnAfterCalculateAmounts(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header")
    begin
        if SalesLine."Document Type" = SalesLine."Document Type"::Invoice then begin
            if SalesLine."Travel Box" then
                UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Travel_Box(SalesLine, SalesHeader, false);

            if SalesLine."Techno Heaven" then
                UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Techno_Haven(SalesLine, SalesHeader, false);
        end;

        if SalesLine."Document Type" = SalesLine."Document Type"::"Credit Memo" then begin
            if SalesLine."Travel Box" then
                UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Travel_Box(SalesLine, SalesHeader, false);

            if SalesLine."Techno Heaven" then
                UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Techno_Haven(SalesLine, SalesHeader, false);
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Invoice", OnAfterActionEvent, 'Release', false, false)]
    local procedure OnAfterActionEvent(var Rec: Record "Sales Header")
    var
        Salesline: Record "Sales Line";
    begin
        Salesline.Reset();
        Salesline.SetRange("Document Type", Rec."Document Type");
        Salesline.SetRange("Document No.", Rec."No.");
        if Salesline.FindSet() then
            repeat
                if Salesline."Travel Box" then
                    UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Travel_Box(Salesline, Rec, True);
                if Salesline."Techno Heaven" then
                    UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Techno_Haven(Salesline, Rec, true);
            until Salesline.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Credit Memo", OnAfterActionEvent, 'Release', false, false)]
    local procedure OnAfterActionEvent_Sales_Credit_Memo(var Rec: Record "Sales Header")
    var
        Salesline: Record "Sales Line";
    begin
        Salesline.Reset();
        Salesline.SetRange("Document Type", Rec."Document Type");
        Salesline.SetRange("Document No.", Rec."No.");
        if Salesline.FindSet() then
            repeat
                if Salesline."Travel Box" then
                    UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Travel_Box(Salesline, Rec, True);
                if Salesline."Techno Heaven" then
                    UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Techno_Haven(Salesline, Rec, true);
            until Salesline.Next() = 0;
    end;

    local procedure UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Travel_Box(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsDocumentRelease: Boolean)
    var
        StageRec2: Record "Staging Table";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GPostCode: Record "Post Code";
        // VATDifference: Decimal;
        // UnitPrice: Decimal;
        CalculatedAmt: Decimal;
        IsLineModified: Boolean;

        // Added By DD - 20/04/2026
        GeneralLedgerSetup: Record "General Ledger Setup";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        UpdatedSalesPrice: Decimal;
    // Added By DD - 20/04/2026
    begin
        IsLineModified := false;

        GPostCode.Reset();
        // GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
        GPostCode.SetRange("Branch Code", SalesLine."Shortcut Dimension 1 Code");
        IF GPostCode.FindFirst() then
            GPostCode.TestField("Data Source");

        StageRec2.Reset();
        // StageRec2.SetRange(CUSTOMER_NO, StagingTable.CUSTOMER_NO);
        // StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        // StageRec2.SetRange(BOOKING_ID, StagingTable.BOOKING_ID);
        StageRec2.SetRange(CUSTOMER_NO, SalesHeader."Sell-to Customer No.");
        // StageRec2.SetRange(TRX_DATE, StagingTable.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, SalesHeader."Booking ID Filter");
        StageRec2.SetRange(ORIG_SYSTEM_REF_LINE_ID, SalesLine."Line No.");
        StageRec2.SetRange(ENTRY_ID, SalesLine."Stag Entry_ID");//Added akhil
        if not IsDocumentRelease then
            StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SETFILTER("Sales Price incl all Taxes", '<>%1', 0);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_INV');
        IF StageRec2.FindFirst() then
            REPEAT
                // Added By DD - 20/04/2026
                OriginalSalesPrice := 0;
                UpdatedSalesPrice := 0;

                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StageRec2.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST() then;

                OriginalSalesPrice := StageRec2."Sales Price incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    UpdatedSalesPrice := StageRec2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StageRec2."Sales Price incl all Taxes" := UpdatedSalesPrice;
                // Added By DD - 20/04/2026


                CalculatedAmt := 0;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            // SalesLine.VALIDATE("Unit Price", ((SalesLine."Fixed Amount VAT" + CalculatedAmt)));
                            // SalesLine.VALIDATE("VAT Difference", -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity);

                            SalesLine."Unit Price" := ((SalesLine."Fixed Amount VAT" + CalculatedAmt));
                            SalesLine.VAT_Difference := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            // SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity));
                            // SalesLine.VALIDATE("VAT Difference", (StageRec2."Sales Price incl all Taxes" - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");

                            SalesLine."Unit Price" := (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity);
                            SalesLine."VAT Difference" := (Round(StageRec2."Sales Price incl all Taxes", 0.01) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC21
                            SalesLine.VAT_Difference := (Round(StageRec2."Sales Price incl all Taxes", 0.01) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC21

                            // UnitPrice := (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity);
                            // VATDifference := (StageRec2."Sales Price incl all Taxes" - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";
                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                // SalesLine.VALIDATE("Unit Price",
                                // (StageRec2."Sales Price incl all Taxes" - ((StageRec2."Sales Price incl all Taxes" / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                                // (((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") - ((StageRec2."Purchase Cost incl all Taxes" *
                                // CurrencyExchangeRate."Relational Exch. Rate Amount") /
                                // (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity);
                                // SalesLine.VALIDATE("VAT Difference", (StageRec2."Sales Price incl all Taxes" - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)));


                                SalesLine."Unit Price" :=
                               (StageRec2."Sales Price incl all Taxes" - ((StageRec2."Sales Price incl all Taxes" / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                               (((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") - ((StageRec2."Purchase Cost incl all Taxes" *
                               CurrencyExchangeRate."Relational Exch. Rate Amount") /
                               (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity;
                                SalesLine.VAT_Difference := (Round(StageRec2."Sales Price incl all Taxes", 0.01) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100));

                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine."Unit Price" := (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity);
                    // SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity));

                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine."Unit Price" := (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) - ((StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage");
                // SalesLine.VALIDATE("Unit Price", (StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) - ((StageRec2."Sales Price incl all Taxes" / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage"));
                end;

                if SalesLine."VAT Difference" <> SalesLine.VAT_Difference then Begin
                    SalesLine."VAT Difference" := SalesLine.VAT_Difference;
                    IsLineModified := true;
                end;
                SalesLine.Modify();
            until StageRec2.Next() = 0;
    end;

    local procedure UpdateUnitPriceAndVATDifferenceForsalesline_Invoice_Techno_Haven(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsDocumentRelease: Boolean)
    var
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GPostCode: Record "Post Code";
        VATDifference: Decimal;
        UnitPrice: Decimal;
        CalculatedAmt: Decimal;
        IsLineModified: Boolean;

        // Added By DD - 20/04/2026
        GeneralLedgerSetup: Record "General Ledger Setup";
        OriginalSalesPrice: Decimal;
        CurrencyFactor: Decimal;
        UpdatedSalesPrice: Decimal;
    // Added By DD - 20/04/2026
    begin
        IsLineModified := false;

        GPostCode.Reset();
        GPostCode.SetRange("Branch Code", SalesLine."Shortcut Dimension 1 Code");
        IF GPostCode.FindFirst() then
            GPostCode.TestField("Data Source(Techno Haven)");

        StagingTechnoHeaven.Reset();
        StagingTechnoHeaven.SetRange(CUSTOMER_NO, SalesHeader."Sell-to Customer No.");
        StagingTechnoHeaven.SetRange(BOOKING_ID, SalesHeader."Booking ID Filter");
        StagingTechnoHeaven.SetRange(ORIG_SYSTEM_REF_LINE_ID, SalesLine."Line No.");
        StagingTechnoHeaven.SetRange(ENTRY_ID, SalesLine."Stag Entry_ID");//akhil Added
        if not IsDocumentRelease then
            StagingTechnoHeaven.SetRange(Sucess, FALSE);
        StagingTechnoHeaven.SETFILTER("Sales Price incl all Taxes", '<>%1', 0);
        StagingTechnoHeaven.SetRange(DATA_SOURCE, GPostCode."Data Source(Techno Haven)" + '_AR_INV');
        IF StagingTechnoHeaven.FindFirst() then
            REPEAT
                // Added By DD - 20/04/2026
                OriginalSalesPrice := 0;
                UpdatedSalesPrice := 0;

                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StagingTechnoHeaven.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST() then;

                OriginalSalesPrice := StagingTechnoHeaven."Sales Price incl all Taxes";
                IF GeneralLedgerSetup."LCY Code" <> StagingTechnoHeaven.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StagingTechnoHeaven.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    UpdatedSalesPrice := StagingTechnoHeaven."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                IF UpdatedSalesPrice <> 0 then
                    StagingTechnoHeaven."Sales Price incl all Taxes" := UpdatedSalesPrice;
                // Added By DD - 20/04/2026

                CalculatedAmt := 0;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := ((StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine."Unit Price" := ((SalesLine."Fixed Amount VAT" + CalculatedAmt));
                            SalesLine.VAT_Difference := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            // SalesLine."Unit Price" := (StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity);
                            // SalesLine.VAT_Difference := (StagingTechnoHeaven."Sales Price incl all Taxes" - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";

                            SalesLine."Unit Price" := (StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity);
                            SalesLine."VAT Difference" := (Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC21
                            SalesLine.VAT_Difference := (Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC21

                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                SalesLine."Unit Price" :=
                               (StagingTechnoHeaven."Sales Price incl all Taxes" - ((StagingTechnoHeaven."Sales Price incl all Taxes" / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                               (((StagingTechnoHeaven."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") - ((StagingTechnoHeaven."Purchase Cost incl all Taxes" *
                               CurrencyExchangeRate."Relational Exch. Rate Amount") /
                               (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity;
                                SalesLine.VAT_Difference := (Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100));

                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine."Unit Price" := (StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity);
                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine."Unit Price" := (StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity) - ((StagingTechnoHeaven."Sales Price incl all Taxes" / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage");
                end;

                if SalesLine."VAT Difference" <> SalesLine.VAT_Difference then Begin
                    SalesLine."VAT Difference" := SalesLine.VAT_Difference;
                    IsLineModified := true;
                end;
                if IsLineModified then
                    SalesLine.Modify();
            until StagingTechnoHeaven.Next() = 0;
    end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeCode, '', false, false)]
    // local procedure OnBeforeCode(var GenJnlLine: Record "Gen. Journal Line"; CheckLine: Boolean; var IsPosted: Boolean; var GLReg: Record "G/L Register"; var GLEntryNo: Integer)
    // var
    //     SalesHeader: Record "Sales invoice Header";
    //     Salesline: Record "Sales invoice Line";
    // begin
    //     SalesHeader.Reset();
    //     SalesHeader.SetRange("No.", GenJnlLine."Document No.");
    //     if SalesHeader.FindFirst() then begin
    //         Salesline.Reset();
    //         Salesline.SetRange("Document No.", SalesHeader."No.");
    //         Salesline.SetRange("Line No.", GenJnlLine."Org.System Line No.");
    //         if Salesline.FindFirst() then begin
    //             GenJnlLine."VAT Difference" := Salesline."VAT Difference";
    //             GenJnlLine."VAT Amount" := Round((Salesline."Line Amount" * (Salesline."VAT %" / 100)) + Salesline."VAT Difference", 0.01);
    //             Commit();
    //         end;

    //         Message('VAT Difference := %1 | VAT Amount := %2', GenJnlLine."VAT Difference", GenJnlLine."VAT Amount");
    //     end;
    // end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnBeforeCopySalesInvLinesToBuffer, '', false, false)]
    local procedure OnBeforeCopySalesInvLinesToBuffer(var FromSalesLine: Record "Sales Line"; var FromSalesInvLine: Record "Sales Invoice Line"; var ToSalesHeader: Record "Sales Header")
    begin
        FromSalesLine.VAT_Difference := FromSalesLine."VAT Difference";
    end;

    // VAT Diffrances Releted Modification - DD - END

    // DD-To Skip Bank Modification at the time of modify the customer Detils - START
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustVendBank-Update", OnBeforeUpdateBankAccount, '', false, false)]
    local procedure OnBeforeUpdateBankAccount(var BankAccount: Record "Bank Account"; var Contact: Record Contact; var ContactBusinessRelation: Record "Contact Business Relation"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustVendBank-Update", OnBeforeUpdateCustomer, '', false, false)]
    local procedure OnBeforeUpdateCustomer(var Customer: Record Customer; var Contact: Record Contact; var ContactBusinessRelation: Record "Contact Business Relation"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustVendBank-Update", OnBeforeUpdateVendor, '', false, false)]
    local procedure OnBeforeUpdateVendor(var Vendor: Record Vendor; var Contact: Record Contact; var ContactBusinessRelation: Record "Contact Business Relation"; var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;
    // DD-To Skip Bank Modification at the time of modify the customer Detils - END

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeInsertGLEntryBuffer, '', false, false)]
    local procedure OnBeforeInsertGLEntryBuffer(var TempGLEntryBuf: Record "G/L Entry" temporary; var GenJournalLine: Record "Gen. Journal Line"; var BalanceCheckAmount: Decimal; var BalanceCheckAmount2: Decimal; var BalanceCheckAddCurrAmount: Decimal; var BalanceCheckAddCurrAmount2: Decimal; var NextEntryNo: Integer; var TotalAmount: Decimal; var TotalAddCurrAmount: Decimal; var GLEntry: Record "G/L Entry")
    var
        GLSetup: Record "General Ledger Setup";
        StagingTable: Record "Staging Table";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        Dimensionmanagement: Codeunit DimensionManagement;
    begin
        if TempGLEntryBuf."Document Type" <> TempGLEntryBuf."Document Type"::Payment then begin
            StagingTable.Reset();
            StagingTable.SetRange(BOOKING_ID, TempGLEntryBuf."Booking ID Filter");
            StagingTable.SetRange("Voucher Number", TempGLEntryBuf."Voucher No Filter");
            if StagingTable.FindFirst() then begin
                if TempGLEntryBuf."Voucher No Filter" = '' then
                    TempGLEntryBuf."Voucher No Filter" := StagingTable."Voucher Number";
                if TempGLEntryBuf."Booking ID Filter" = '' then
                    TempGLEntryBuf."Booking ID Filter" := StagingTable.BOOKING_ID;
                GLSetup.Get();
                TempDimSetEntry.Reset();
                TempDimSetEntry.DeleteAll();
                if GenJournalLine."Shortcut Dimension 1 Code" <> '' then begin
                    TempDimSetEntry.Init();
                    TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 1 Code");
                    TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Shortcut Dimension 1 Code");
                    TempDimSetEntry.Insert();
                end;
                if GenJournalLine."ShortCut Dimension 2 Code" <> '' then begin
                    TempDimSetEntry.Init();
                    TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 2 Code");
                    TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Shortcut Dimension 2 Code");
                    TempDimSetEntry.Insert();
                end;
                if GenJournalLine."Booking ID Filter" <> '' then begin
                    TempDimSetEntry.Init();
                    TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 3 Code");
                    TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Booking ID Filter");
                    TempDimSetEntry.Insert();
                end;
                if GenJournalLine."Voucher No Filter" <> '' then begin
                    TempDimSetEntry.Init();
                    TempDimSetEntry.Validate("Dimension Code", GLsetup."Shortcut Dimension 4 Code");
                    TempDimSetEntry.Validate("Dimension Value Code", GenJournalLine."Voucher No Filter");
                    TempDimSetEntry.Insert();
                end;
                if GenJournalLine.SRVDTFRM <> 0D then
                    TempGLEntryBuf.SRVDTFRM := GenJournalLine.SRVDTFRM
                else
                    TempGLEntryBuf.SRVDTFRM := StagingTable.SRVDTFRM;

                if GenJournalLine.TRX_Date <> 0D then
                    TempGLEntryBuf.TRX_Date := GenJournalLine.TRX_Date
                else
                    TempGLEntryBuf.TRX_Date := StagingTable.TRX_Date;

                TempGLEntryBuf."Dimension Set ID" := Dimensionmanagement.GetDimensionSetID(TempDimSetEntry);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeSkipRenumberDocumentNo, '', false, false)]
    local procedure OnBeforeSkipRenumberDocumentNo(GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean; var IsHandled: Boolean)
    begin
        IsHandled := true;
        Result := false;
    end;

    [EventSubscriber(ObjectType::Table, Database::"G/L Entry", OnbeforeInsertEvent, '', false, false)]
    local procedure OnAfterInsertEvent_GLEntry(var Rec: Record "G/L Entry")
    var
        GLEntry: Record "G/L Entry";
    begin
        if (Rec.Reversed) and (Rec."Reversed Entry No." <> 0) then begin
            GLEntry.Reset();
            GLEntry.SetRange("Entry No.", Rec."Reversed Entry No.");
            if GLEntry.FindFirst() then
                if Rec."Dimension Set ID" <> GLEntry."Dimension Set ID" then begin
                    Rec.Validate("Dimension Set ID", GLEntry."Dimension Set ID");
                end;
        end;
    end;

    // DD- Discussed with Jawad - 10-11-2025 - START
    // [EventSubscriber(ObjectType::Page, Page::"Pstd. Sales Cr. Memo - Update", OnAfterRecordChanged, '', false, false)]
    // local procedure OnAfterRecordChanged(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; xSalesCrMemoHeader: Record "Sales Cr.Memo Header"; var IsChanged: Boolean)
    // begin
    //     IsChanged := (SalesCrMemoHeader."Manual - Credit Memo" <> xSalesCrMemoHeader."Manual - Credit Memo");
    // end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales Credit Memo Hdr. - Edit", OnBeforeSalesCrMemoHeaderModify, '', false, false)]
    // procedure OnBeforeSalesCrMemoHeaderModify(var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; FromSalesCrMemoHeader: Record "Sales Cr.Memo Header")
    // begin
    //     SalesCrMemoHeader."Manual - Credit Memo" := FromSalesCrMemoHeader."Manual - Credit Memo";
    // end;

    // Code Commented becaus the same event is used in the ZATCA extension and that code overwrite this coundations, 
    // so, added this code in the ZATCA extension.
    // DD- Discussed with Jawad - 10-11-2025 - END
    local procedure UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Travel_Box(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsDocumentRelease: Boolean)
    var
        StageRec2: Record "Staging Table";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GPostCode: Record "Post Code";
        // VATDifference: Decimal;
        // UnitPrice: Decimal;
        CalculatedAmt: Decimal;
        //SDY begin
        CurrencyFactor: Decimal;
        GeneralLedgerSetup: Record "General Ledger Setup";
        //SDY end
        IsLineModified: Boolean;
    begin
        IsLineModified := false;

        GPostCode.Reset();
        // GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
        GPostCode.SetRange("Branch Code", SalesLine."Shortcut Dimension 1 Code");
        IF GPostCode.FindFirst() then
            GPostCode.TestField("Data Source");

        StageRec2.Reset();
        StageRec2.SetRange(CUSTOMER_NO, SalesHeader."Sell-to Customer No.");
        StageRec2.SetRange(TRX_DATE, SalesHeader.TRX_DATE);
        StageRec2.SetRange(BOOKING_ID, SalesHeader."Booking ID Filter");
        StageRec2.SetRange(ORIG_SYSTEM_REF_LINE_ID, SalesLine."Line No.");
        StageRec2.SetRange(ENTRY_ID, SalesLine."Stag Entry_ID");//akhil Added
        // if not IsDocumentRelease then
        // StageRec2.SetRange(Sucess, FALSE);
        StageRec2.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_CR');
        IF StageRec2.FindSet() then
            REPEAT
                CalculatedAmt := 0;
                //SDY begin
                GeneralLedgerSetup.Get();
                IF GeneralLedgerSetup."LCY Code" <> StageRec2.CURRENCY_CODE_SH then begin
                    CurrencyFactor := CurrencyExchangeRate.GetCurrentCurrencyFactor(StageRec2.CURRENCY_CODE_SH);
                    //Error(FORMAT(StageRec2."Sales Price incl all Taxes"*CurrencyFactor));
                    StageRec2."Sales Price incl all Taxes" := StageRec2."Sales Price incl all Taxes" / CurrencyFactor;
                end;
                //SDY end
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StageRec2.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST then;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine."Unit Price" := ((SalesLine."Fixed Amount VAT" + CalculatedAmt));
                            //SalesLine.VALIDATE("VAT Difference",-((SalesLine."Fixed Amount VAT"*SalesLine."VAT %")/100) * SalesLine.Quantity);//BEGPRAVIN_07DEC2021
                            SalesLine."VAT Difference" := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;//BEGPRAVIN_07DEC2021
                            SalesLine.VAT_Difference := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;//BEGPRAVIN_07DEC2021
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine."Unit Price" := ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity);
                            // SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)- SalesLine."Amount Including VAT"));//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));
                            // SalesLine.VALIDATE(VAT_Difference, (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));

                            // SalesLine."VAT Difference" := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                            // SalesLine.VAT_Difference := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021


                            SalesLine."VAT Difference" := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                            SalesLine.VAT_Difference := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            // SalesLine.VALIDATE(VAT_Difference, ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                //SalesLine.VALIDATE("Unit Price",(StageRec2."Sales Price incl all Taxes" - (StageRec2."Sales Price incl all Taxes"/ SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage")) / SalesLine.Quantity);
                                //SalesLine.VALIDATE("VAT Difference",StageRec2."Sales Price incl all Taxes"- SalesLine."Amount Including VAT");
                                SalesLine."Unit Price" :=
                              ((StageRec2."Sales Price incl all Taxes" * -1) - (((StageRec2."Sales Price incl all Taxes" * -1) / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                              ((((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") -
                              (((StageRec2."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) /
                              (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity;
                                //SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)-(SalesLine.Amount*(100+SalesLine."VAT %")/100)));//BEGPRAVIN_07DEC2021
                                SalesLine."VAT Difference" := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                                SalesLine.VAT_Difference := ((Round(StageRec2."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021

                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine."Unit Price" := ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity);
                    //BEGNIYAZ
                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine."Unit Price" := (StageRec2."Sales Price incl all Taxes" * -1 / SalesLine.Quantity) - ((StageRec2."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage";
                //BEGNIYAZ
                end;

                if SalesLine."VAT Difference" <> SalesLine.VAT_Difference then Begin
                    SalesLine."VAT Difference" := SalesLine.VAT_Difference;
                    IsLineModified := true;
                end;
                SalesLine.Modify();
            until StageRec2.Next() = 0;
    end;


    local procedure UpdateUnitPriceAndVATDifferenceForsalesline_Credit_Memo_Techno_Haven(var SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header"; IsDocumentRelease: Boolean)
    var
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        CurrencyExchangeRate: Record "Currency Exchange Rate";
        GPostCode: Record "Post Code";
        VATDifference: Decimal;
        UnitPrice: Decimal;
        CalculatedAmt: Decimal;
        IsLineModified: Boolean;
    begin
        IsLineModified := false;

        GPostCode.Reset();
        // GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
        GPostCode.SetRange("Branch Code", SalesLine."Shortcut Dimension 1 Code");
        IF GPostCode.FindFirst() then
            GPostCode.TestField("Data Source");

        StagingTechnoHeaven.Reset();
        StagingTechnoHeaven.SetRange(CUSTOMER_NO, SalesHeader."Sell-to Customer No.");
        StagingTechnoHeaven.SetRange(TRX_DATE, SalesHeader.TRX_DATE);
        StagingTechnoHeaven.SetRange(BOOKING_ID, SalesHeader."Booking ID Filter");
        StagingTechnoHeaven.SetRange(ORIG_SYSTEM_REF_LINE_ID, SalesLine."Line No.");
        StagingTechnoHeaven.SetRange(ENTRY_ID, SalesLine."Stag Entry_ID");//akhil Added
        if not IsDocumentRelease then
            StagingTechnoHeaven.SetRange(Sucess, FALSE);
        StagingTechnoHeaven.SetRange(DATA_SOURCE, GPostCode."Data Source" + '_AR_CR');
        IF StagingTechnoHeaven.FindSet() then
            REPEAT
                CalculatedAmt := 0;
                CurrencyExchangeRate.Reset();
                CurrencyExchangeRate.SetRange("Currency Code", StagingTechnoHeaven.CURRENCY_CODE_SH);
                IF CurrencyExchangeRate.FINDLAST then;
                CASE SalesLine."VAT Calculation Based" OF
                    SalesLine."VAT Calculation Based"::"Fixed Amount":
                        begin
                            CalculatedAmt := (((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) - SalesLine."Fixed Amount VAT") / ((100 + SalesLine."VAT %") / 100);
                            SalesLine."Unit Price" := ((SalesLine."Fixed Amount VAT" + CalculatedAmt));
                            //SalesLine.VALIDATE("VAT Difference",-((SalesLine."Fixed Amount VAT"*SalesLine."VAT %")/100) * SalesLine.Quantity);//BEGPRAVIN_07DEC2021
                            SalesLine."VAT Difference" := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;//BEGPRAVIN_07DEC2021
                            SalesLine.VAT_Difference := -(((SalesLine."Fixed Amount VAT" * SalesLine."VAT %") / 100) * CurrencyExchangeRate."Relational Exch. Rate Amount") * SalesLine.Quantity;//BEGPRAVIN_07DEC2021
                        end;
                    SalesLine."VAT Calculation Based"::Percentage:
                        IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" = 0) then begin
                            SalesLine."Unit Price" := ((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) / SalesLine.Quantity);
                            // SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)- SalesLine."Amount Including VAT"));//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));
                            // SalesLine.VALIDATE(VAT_Difference, (SalesLine."VAT Base Amount" * SalesLine."VAT %" * -1));

                            // SalesLine."VAT Difference" := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                            // SalesLine.VAT_Difference := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021


                            SalesLine."VAT Difference" := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                            SalesLine.VAT_Difference := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine."Line Amount" + (SalesLine."Line Amount" * (SalesLine."VAT %" / 100)))) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021

                            // SalesLine.VALIDATE("VAT Difference", ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                            // SalesLine.VALIDATE(VAT_Difference, ((StageRec2."Sales Price incl all Taxes" * -1) - SalesLine."Amount Including VAT") * CurrencyExchangeRate."Relational Exch. Rate Amount");//BEGPRAVIN_07DEC2021
                        END ELSE
                            IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then begin
                                //SalesLine.VALIDATE("Unit Price",(StageRec2."Sales Price incl all Taxes" - (StageRec2."Sales Price incl all Taxes"/ SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage")) / SalesLine.Quantity);
                                //SalesLine.VALIDATE("VAT Difference",StageRec2."Sales Price incl all Taxes"- SalesLine."Amount Including VAT");
                                SalesLine."Unit Price" :=
                              ((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) - (((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) / (100 + SalesLine."VAT %") * SalesLine."VAT %") +
                              ((((StagingTechnoHeaven."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage") -
                              (((StagingTechnoHeaven."Purchase Cost incl all Taxes" * CurrencyExchangeRate."Relational Exch. Rate Amount") * -1) /
                              (100 + SalesLine."VAT %") * SalesLine."VAT %")))) / SalesLine.Quantity;
                                //SalesLine.VALIDATE("VAT Difference",((StageRec2."Sales Price incl all Taxes"*-1)-(SalesLine.Amount*(100+SalesLine."VAT %")/100)));//BEGPRAVIN_07DEC2021
                                SalesLine."VAT Difference" := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021
                                SalesLine.VAT_Difference := ((Round(StagingTechnoHeaven."Sales Price incl all Taxes", 0.01) * -1) - (SalesLine.Amount * (100 + SalesLine."VAT %") / 100)) * CurrencyExchangeRate."Relational Exch. Rate Amount";//BEGPRAVIN_07DEC2021

                            END ELSE
                                IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" = 0) then
                                    Error('Please, Do proper setup for "Reverse VAT Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code")
                                ELSE
                                    IF (SalesLine."Base Percentage" = 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                                        Error('Please, Do proper setup for "Base Percentage" for Tax Area Code %1 , Tax Group Code %2', SalesLine."Tax Area Code", SalesLine."Tax Group Code");

                    SalesLine."VAT Calculation Based"::" ":
                        SalesLine."Unit Price" := ((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) / SalesLine.Quantity);
                    //BEGNIYAZ
                    SalesLine."VAT Calculation Based"::Straight:
                        IF (SalesLine."Base Percentage" <> 0) AND (SalesLine."Reverse VAT Percentage" <> 0) then
                            SalesLine."Unit Price" := (StagingTechnoHeaven."Sales Price incl all Taxes" * -1 / SalesLine.Quantity) - ((StagingTechnoHeaven."Sales Price incl all Taxes" * -1) / SalesLine.Quantity) / SalesLine."Base Percentage" * SalesLine."Reverse VAT Percentage";
                //BEGNIYAZ
                end;

                if SalesLine."VAT Difference" <> SalesLine.VAT_Difference then Begin
                    SalesLine."VAT Difference" := SalesLine.VAT_Difference;
                    IsLineModified := true;
                end;
                SalesLine.Modify();
            until StagingTechnoHeaven.Next() = 0;
    end;


    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterValidateEvent, "Bal. Account No.", false, false)]
    local procedure OnAfterValidateEventBal_Account_No(var Rec: Record "Gen. Journal Line")
    var
        Customer: Record Customer;
        Vendor: Record Vendor;
    begin
        if Rec."Source Type" = Rec."Source Type"::Customer then begin
            Clear(Customer);
            if Customer.Get(Rec."Bal. Account No.") then
                Rec."Customer/Supplier Name" := Customer.Name;
        end;
        if Rec."Source Type" = Rec."Source Type"::Vendor then begin
            Clear(Vendor);
            if Vendor.Get(Rec."Bal. Account No.") then
                Rec."Customer/Supplier Name" := Vendor.Name;
        end;

    end;
}