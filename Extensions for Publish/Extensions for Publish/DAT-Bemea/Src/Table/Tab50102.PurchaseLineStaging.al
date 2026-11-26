table 50102 "Purchase Line - Staging"
{
    // DAT001   >> Created New Table Object

    Caption = 'Purchase Line - Staging';
    DrillDownPageID = "Purchase Lines";
    LookupPageID = "Purchase Lines";

    fields
    {
        field(1; "Document Type"; Enum "Purchase Document Type")
        {
            Caption = 'Document Type';
        }
        field(2; "Buy-from Vendor No."; Code[20])
        {
            Caption = 'Buy-from Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(3; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            TableRelation = "Purchase Header - Staging"."No." WHERE("Document Type" = FIELD("Document Type"));
        }
        field(4; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(5; Type; enum "Purchase Line - Staging Type")
        {
            Caption = 'Type';

            trigger OnValidate()
            var
                TempPurchLine: Record "Purchase Line - Staging" temporary;
            begin
                GetPurchHeader();
                TestStatusOpen();

                TestField("Qty. Rcd. Not Invoiced", 0);
                TestField("Quantity Received", 0);
                TestField("Receipt No.", '');

                TestField("Return Qty. Shipped Not Invd.", 0);
                TestField("Return Qty. Shipped", 0);
                TestField("Return Shipment No.", '');

                TestField("Prepmt. Amt. Inv.", 0);

                if "Drop Shipment" then
                    error(
                      Text001Err,
                      FieldCaption(Type), "Sales Order No.");
                if "Special Order" then
                    error(
                      Text001Err,
                      FieldCaption(Type), "Special Order Sales No.");
                if "Prod. Order No." <> '' then
                    error(
                      Text044Err,
                      FieldCaption(Type), FieldCaption("Prod. Order No."), "Prod. Order No.");

                if Type <> xRec.Type then begin
                    if Quantity <> 0 then begin
                        //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                        CalcFields("Reserved Qty. (Base)");
                        TestField("Reserved Qty. (Base)", 0);
                        //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                    end;
                    if xRec.Type in [Type::Item, Type::"Fixed Asset"] then begin
                        if Quantity <> 0 then
                            PurchHeader.TestField(Status, PurchHeader.Status::Open);
                        DeleteItemChargeAssgnt("Document Type", "Document No.", "Line No.");
                    end;
                    if xRec.Type = Type::"Charge (Item)" then
                        DeleteChargeChargeAssgnt("Document Type", "Document No.", "Line No.");
                    if xRec."Deferral Code" <> '' then
                        DeferralUtilities.RemoveOrSetDeferralSchedule('',
                          GetPurchDeferralDocType(), '', '',
                          xRec."Document Type".AsInteger(), xRec."Document No.", xRec."Line No.",
                          xRec.GetDeferralAmount(), PurchHeader."Posting Date", '', xRec."Currency Code", TRUE);
                end;
                TempPurchLine := Rec; //DAT001 - Commented

                if xRec."Line Amount" <> 0 then
                    "Recalculate Invoice Disc." := TRUE;

                Type := TempPurchLine.Type;
                "System-Created Entry" := TempPurchLine."System-Created Entry";
                //OnValidateTypeOnCopyFromTempPurchLine(Rec,TempPurchLine); //DAT001 - Commented
                Validate("FA Posting Type");

                if Type = Type::Item then
                    "Allow Item Charge Assignment" := TRUE
                else
                    "Allow Item Charge Assignment" := FALSE;

            end;
        }
        field(6; "No."; Code[20])
        {
            CaptionClass = GetCaptionClass(FieldNo("No."));
            Caption = 'No.';
            TableRelation = if (Type = CONST(" ")) "Standard Text"
            else if (Type = CONST("G/L Account"),
                                     "System-Created Entry" = CONST(false)) "G/L Account" WHERE("Direct Posting" = CONST(true),
                                                                                          "Account Type" = CONST(Posting),
                                                                                          Blocked = CONST(false))
            else if (Type = CONST("G/L Account"),
                                                                                                   "System-Created Entry" = CONST(True)) "G/L Account"
            else if (Type = CONST("Fixed Asset")) "Fixed Asset"
            else if (Type = CONST("Charge (Item)")) "Item Charge"
            else if (Type = CONST(Item)) Item;
            ValidateTableRelation = false;


            trigger OnValidate()
            var
                TempPurchLine: Record "Purchase Line - Staging" temporary;
                PurchaseLine: Record "Purchase Line - Staging";
                FindRecordMgt: Codeunit "Find Record Management";
            begin
                //"No." := FindRecordMgt.FindNoFromTypedValue(Type,"No.",NOT "System-Created Entry");

                //TestStatusOpen;
                TestField("Qty. Rcd. Not Invoiced", 0);
                TestField("Quantity Received", 0);
                TestField("Receipt No.", '');

                TestField("Prepmt. Amt. Inv.", 0);

                //TestReturnFieldsZero;
                /*
                if "Drop Shipment" Then
                  error(
                    Text001Err,
                    FieldCaption("No."),"Sales Order No.");

                if "Special Order" Then
                  error(
                    Text001Err,
                    FieldCaption("No."),"Special Order Sales No.");

                if "Prod. Order No." <> '' Then
                  error(
                    Text044Err,
                    FieldCaption(Type),FieldCaption("Prod. Order No."),"Prod. Order No.");
                    */
                if "No." <> xRec."No." then begin
                    if (Quantity <> 0) and ItemExists(xRec."No.") then begin
                        //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                        CalcFields("Reserved Qty. (Base)");
                        TestField("Reserved Qty. (Base)", 0);
                        //if Type = Type::Item Then //DAT001 - Commented
                        //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                    end;
                    if Type = Type::Item then
                        DeleteItemChargeAssgnt("Document Type", "Document No.", "Line No.");
                    if Type = Type::"Charge (Item)" then
                        DeleteChargeChargeAssgnt("Document Type", "Document No.", "Line No.");
                end;
                TempPurchLine := Rec; //DAT001 - Commented
                Init();
                if xRec."Line Amount" <> 0 then
                    "Recalculate Invoice Disc." := TRUE;
                Type := TempPurchLine.Type;
                "No." := TempPurchLine."No.";
                //OnValidateNoOnCopyFromTempPurchLine(Rec,TempPurchLine); //DAT001 - Commented
                if "No." = '' then
                    EXIT;

                if HasTypeToFillMandatoryFields() then begin
                    Quantity := TempPurchLine.Quantity;
                    "Outstanding Qty. (Base)" := TempPurchLine."Outstanding Qty. (Base)";
                end;

                "System-Created Entry" := TempPurchLine."System-Created Entry";
                //GetPurchHeader;
                InitHeaderDefaults(PurchHeader);
                //UpdateLeadTimeFields;
                //UpdateDates;

                //OnAfterAssignHeaderValues(Rec,PurchHeader); //DAT001 - Commented

                case Type of
                    //Type::" ":
                    //CopyFromStandardText;
                    //Type::"G/L Account":
                    //CopyFromGLAccount;
                    Type::Item:
                        CopyFromItem();
                //3:
                //error(Text003);
                //Type::"Fixed Asset":
                //CopyFromFixedAsset;
                //Type::"Charge (Item)":
                //CopyFromItemCharge;
                end;

                //OnAfterAssignFieldsForNo(Rec,xRec,PurchHeader); //DAT001 - Commented

                if HasTypeToFillMandatoryFields() and not (Type = Type::"Fixed Asset") then
                    Validate("VAT Prod. Posting Group");

                //UpdatePrepmtSetupFields;

                if HasTypeToFillMandatoryFields() then begin
                    Quantity := xRec.Quantity;
                    Validate("Unit of Measure Code");
                    if Quantity <> 0 then begin
                        InitOutstanding();
                        if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then
                            InitQtyToShip()
                        else
                            InitQtyToReceive();
                    end;
                    UpdateWithWarehouseReceive();
                    UpdateDirectUnitCost(FieldNo("No."));
                    if xRec."Job No." <> '' then
                        Validate("Job No.", xRec."Job No.");
                    "Job Line Type" := xRec."Job Line Type";
                    if xRec."Job Task No." <> '' then begin
                        Validate("Job Task No.", xRec."Job Task No.");
                        if "No." = xRec."No." then
                            Validate("Job Planning Line No.", xRec."Job Planning Line No.");
                    end;
                end;

                if not IsTemporary then
                    PurchaseLine.CreateDimFromDefaultDim(Rec.FieldNo("No."));
                // CreateDim(
                // //   DimMgt.TypeToTableID3(Type), "No.",
                //   TypeToTableID3(Type), "No.",
                //   DATABASE::Job, "Job No.",
                //   DATABASE::"Responsibility Center", "Responsibility Center",
                //   DATABASE::"Work Center", "Work Center No.");

                PurchHeader.Get("Document Type", "Document No.");
                UpdateItemReference();

                GetDefaultBin();

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(true);
                    UpdateJobPrices();
                    UpdateDimensionsFromJobTask();
                end;

                PostingSetupMgt.CheckGenPostingSetupPurchAccount("Gen. Bus. Posting Group", "Gen. Prod. Posting Group");
                //PostingSetupMgt.CheckVATPostingSetupPurchAccount("VAT Bus. Posting Group","VAT Prod. Posting Group");

                AssignVATSetupFields(); //DAT001
            end;
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));

            trigger OnValidate()
            begin
                TestStatusOpen();

                if "Location Code" <> '' then
                    if IsServiceItem() then
                        Item.TestField(Type, Item.Type::Inventory);
                if xRec."Location Code" <> "Location Code" then begin
                    if "Prepmt. Amt. Inv." <> 0 then
                        if not Confirm(Text046Lbl, FALSE, FieldCaption("Direct Unit Cost"), FieldCaption("Location Code"), ProductName.Full()) then begin
                            "Location Code" := xRec."Location Code";
                            exit;
                        end;
                    TestField("Qty. Rcd. Not Invoiced", 0);
                    TestField("Receipt No.", '');

                    TestField("Return Qty. Shipped Not Invd.", 0);
                    TestField("Return Shipment No.", '');
                end;

                if "Drop Shipment" then
                    error(
                      Text001Err,
                      FieldCaption("Location Code"), "Sales Order No.");
                if "Special Order" then
                    error(
                      Text001Err,
                      FieldCaption("Location Code"), "Special Order Sales No.");

                if "Location Code" <> xRec."Location Code" then
                    InitItemAppl();

                if (xRec."Location Code" <> "Location Code") and (Quantity <> 0) then begin
                    //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                    //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); ////DAT001 - Commented
                    UpdateWithWarehouseReceive();
                    PostingSetupMgt.CheckInvtPostingSetupInventoryAccount("Location Code", "Posting Group");
                end;
                "Bin Code" := '';

                if Type = Type::Item then
                    UpdateDirectUnitCost(FieldNo("Location Code"));

                if "Location Code" = '' then begin
                    if InvtSetup.Get() then
                        "Inbound Whse. Handling Time" := InvtSetup."Inbound Whse. Handling Time";
                end else
                    if Location.Get("Location Code") then
                        "Inbound Whse. Handling Time" := Location."Inbound Whse. Handling Time";

                UpdateLeadTimeFields();
                UpdateDates();

                GetDefaultBin();
                CheckWMS();

                if "Document Type" = "Document Type"::"Return Order" then
                    ValidateReturnReasonCode(FieldNo("Location Code"));
            end;
        }
        field(8; "Posting Group"; Code[20])
        {
            Caption = 'Posting Group';
            Editable = false;
            TableRelation = if (Type = CONST(Item)) "Inventory Posting Group"
            else if (Type = CONST("Fixed Asset")) "FA Posting Group";
        }
        field(10; "Expected Receipt Date"; Date)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Expected Receipt Date';

            trigger OnValidate()
            var
                CustomCalendarChange: array[2] of Record "Customized Calendar Change";
            begin
                //DAT001 - Commented
                /*
                if NOT TrackingBlocked Then
                  CheckDateConflict.PurchLineCheck(Rec,CurrFieldNo <> 0);

                */
                //DAT001 - Commented

                if "Expected Receipt Date" <> 0D then begin
                    // VALIDATE(
                    //   "Planned Receipt Date",
                    //   CalendarMgmt.CalcDateBOC2(InternalLeadTimeDays("Expected Receipt Date"), "Expected Receipt Date",
                    //     CalChange."Source Type"::Location, "Location Code", '',
                    //     CalChange."Source Type"::Location, "Location Code", '', FALSE))

                    CustomCalendarChange[1].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                    Validate("Planned Receipt Date", CalendarMgmt.CalcDateBOC2(InternalLeadTimeDays("Expected Receipt Date"), "Expected Receipt Date", CustomCalendarChange, false))
                end else
                    Validate("Planned Receipt Date", "Expected Receipt Date");
            end;
        }
        field(11; Description; Text[50])
        {
            Caption = 'Description';
            TableRelation = if (Type = CONST("G/L Account"),
                                "System-Created Entry" = CONST(False)) "G/L Account" WHERE("Direct Posting" = CONST(True),
                                                                                     "Account Type" = CONST(Posting),
                                                                                     Blocked = CONST(False))
            else if (Type = CONST("G/L Account"),
                                                                                              "System-Created Entry" = CONST(true)) "G/L Account"
            else if (Type = CONST(Item)) Item
            else if (Type = CONST("Fixed Asset")) "Fixed Asset"
            else if (Type = CONST("Charge (Item)")) "Item Charge";
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                Item: Record Item;
                ApplicationAreaSetup: Record "Application Area Setup";
                FindRecordMgt: Codeunit "Find Record Management";
                CustomCodeManagement: Codeunit "Custom Code Management";
                ReturnValue: Text;
                DescriptionIsNo: Boolean;
            begin
                if Type = Type::" " then
                    exit;

                if ("No." <> '') and (Type in [Type::Item, Type::"Charge (Item)"]) then
                    case Type of
                        Type::Item:
                            begin
                                if (StrLen(Description) <= MaxStrLen(Item."No.")) and ("No." <> '') then
                                    DescriptionIsNo := Item.Get(Description)
                                else
                                    DescriptionIsNo := false;

                                if not DescriptionIsNo then begin
                                    Item.SetFilter(Description, '@%1', ConvertStr(Description, '''', '?'));
                                    if not Item.FindFirst() then
                                        exit;
                                    if Item."No." = "No." then
                                        exit;
                                    if IsReceivedFromOcr() then
                                        exit;
                                    if Confirm(AnotherItemWithSameDescrQst, false, Item."No.", Item.Description) then
                                        Validate("No.", Item."No.");
                                    exit;
                                end;

                                if Item.TryGetItemNoOpenCard(ReturnValue, Description, false, false, false) then
                                    case ReturnValue of
                                        '', "No.":
                                            Description := xRec.Description;
                                        else
                                            Validate("No.", CopyStr(ReturnValue, 1, MaxStrLen(Item."No.")));
                                    end;
                            end;
                        Type::"Charge (Item)":
                            begin
                                ItemCharge.SetFilter(Description, '@%1', ConvertStr(Description, '''', '?'));
                                if not ItemCharge.FindFirst() then
                                    exit;
                                if ItemCharge."No." = "No." then
                                    exit;
                                if Confirm(AnotherChargeItemWithSameDescQst, false, ItemCharge."No.", ItemCharge.Description) then
                                    Validate("No.", ItemCharge."No.");
                            end;
                    end
                else
                    if ("No." = '') or (CurrFieldNo = FieldNo(Description)) then
                        if FindRecordMgt.FindRecordByDescription(ReturnValue, Type.AsInteger(), Description) = 1 then begin
                            CurrFieldNo := FieldNo("No.");
                            Validate("No.", CopyStr(ReturnValue, 1, MaxStrLen("No.")));
                        end;

                if ("No." = '') and GuiAllowed and CustomCodeManagement.IsFoundationEnabled() then
                    if "Document Type" in ["Document Type"::Order] then
                        // error(StrSubstNo(CannotFindDescErr, Type, Description));
                        error(CannotFindDescErr, Type, Description);
            end;
        }
        field(12; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
        }
        field(13; "Unit of Measure"; Text[10])
        {
            Caption = 'Unit of Measure';
        }
        field(15; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestStatusOpen();

                if "Drop Shipment" and ("Document Type" <> "Document Type"::Invoice) Then
                    error(
                      Text001Err,
                      FieldCaption(Quantity), "Sales Order No.");
                "Quantity (Base)" := CalcBaseQty(Quantity);
                if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then begin
                    if (Quantity * "Return Qty. Shipped" < 0) or
                       ((Abs(Quantity) < Abs("Return Qty. Shipped")) and ("Return Shipment No." = ''))
                    Then
                        FieldError(Quantity, StrSubstNo(Text004Err, FieldCaption("Return Qty. Shipped")));
                    if ("Quantity (Base)" * "Return Qty. Shipped (Base)" < 0) or
                       ((Abs("Quantity (Base)") < Abs("Return Qty. Shipped (Base)")) and ("Return Shipment No." = ''))
                    Then
                        FieldError("Quantity (Base)", StrSubstNo(Text004Err, FieldCaption("Return Qty. Shipped (Base)")));
                end else begin
                    if (Quantity * "Quantity Received" < 0) or
                       ((Abs(Quantity) < Abs("Quantity Received")) and ("Receipt No." = ''))
                    Then
                        FieldError(Quantity, StrSubstNo(Text004Err, FieldCaption("Quantity Received")));
                    if ("Quantity (Base)" * "Qty. Received (Base)" < 0) or
                       ((Abs("Quantity (Base)") < Abs("Qty. Received (Base)")) and ("Receipt No." = ''))
                    Then
                        FieldError("Quantity (Base)", StrSubstNo(Text004Err, FieldCaption("Qty. Received (Base)")));
                END;

                if (Type = Type::"Charge (Item)") and (CurrFieldNo <> 0) then begin
                    if (Quantity = 0) and ("Qty. to Assign" <> 0) Then
                        FieldError("Qty. to Assign", StrSubstNo(Text011Err, FieldCaption(Quantity), Quantity));
                    if (Quantity * "Qty. Assigned" < 0) OR (Abs(Quantity) < Abs("Qty. Assigned")) Then
                        FieldError(Quantity, StrSubstNo(Text004Err, FieldCaption("Qty. Assigned")));
                end;

                if "Receipt No." <> '' Then
                    CheckReceiptRelation()
                else
                    if "Return Shipment No." <> '' Then
                        CheckRetShptRelation();

                if (xRec.Quantity <> Quantity) or (xRec."Quantity (Base)" <> "Quantity (Base)") or
                   ("No." = xRec."No.")
                then begin
                    InitOutstanding();
                    if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
                        InitQtyToShip()
                    else
                        InitQtyToReceive();
                end;
                if (Quantity * xRec.Quantity < 0) or (Quantity = 0) Then
                    InitItemAppl();

                if Type = Type::Item Then
                    UpdateDirectUnitCost(FieldNo(Quantity))
                else
                    Validate("Line Discount %");

                if Type = Type::"Charge (Item)" Then
                    "Line Discount %" := 0;

                UpdateWithWarehouseReceive();
                if (xRec.Quantity <> Quantity) or (xRec."Quantity (Base)" <> "Quantity (Base)") Then
                    //OnBeforeVerifyReservedQty(Rec,xRec,FIELDNO(Quantity)); //DAT001 - Commented
                    //ReservePurchLine.VerifyQuantity(Rec,xRec); //DAT001 - Commented
                    //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                    CheckApplToItemLedgEntry();

                if (xRec.Quantity <> Quantity) and (Quantity = 0) and
                   ((Amount <> 0) or ("Amount Including VAT" <> 0) or ("VAT Base Amount" <> 0))
                then begin
                    Amount := 0;
                    "Amount Including VAT" := 0;
                    "VAT Base Amount" := 0;
                end;

                UpdatePrePaymentAmounts();

                if "Job Planning Line No." <> 0 Then
                    Validate("Job Planning Line No.");

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(true);
                    UpdateJobPrices();
                end;
                CheckWMS();
            end;
        }
        field(16; "Outstanding Quantity"; Decimal)
        {
            Caption = 'Outstanding Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(17; "Qty. to Invoice"; Decimal)
        {
            Caption = 'Qty. to Invoice';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                if "Qty. to Invoice" = MaxQtyToInvoice() Then
                    InitQtyToInvoice()
                else
                    "Qty. to Invoice (Base)" := CalcBaseQty("Qty. to Invoice");
                if ("Qty. to Invoice" * Quantity < 0) or (Abs("Qty. to Invoice") > Abs(MaxQtyToInvoice())) Then
                    error(
                      Text006Err,
                      MaxQtyToInvoice());
                if ("Qty. to Invoice (Base)" * "Quantity (Base)" < 0) or (Abs("Qty. to Invoice (Base)") > Abs(MaxQtyToInvoiceBase())) Then
                    error(
                      Text007Err,
                      MaxQtyToInvoiceBase());
                "VAT Difference" := 0;
                CalcInvDiscToInvoice();
                CalcPrepaymentToDeduct();

                if "Job Planning Line No." <> 0 Then
                    Validate("Job Planning Line No.");
            end;
        }
        field(18; "Qty. to Receive"; Decimal)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Qty. to Receive';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                GetLocation("Location Code");
                if (CurrFieldNo <> 0) and
                   (Type = Type::Item) and
                   (not "Drop Shipment")
                Then
                    if Location."Require Receive" and
                       ("Qty. to Receive" <> 0)
                    Then
                        CheckWarehouse();
                //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented

                if "Qty. to Receive" = Quantity - "Quantity Received" Then
                    InitQtyToReceive()
                else begin
                    "Qty. to Receive (Base)" := CalcBaseQty("Qty. to Receive");
                    InitQtyToInvoice();
                END;
                if ((("Qty. to Receive" < 0) xor (Quantity < 0)) and (Quantity <> 0) and ("Qty. to Receive" <> 0)) or
                   (Abs("Qty. to Receive") > Abs("Outstanding Quantity")) or
                   (((Quantity < 0) xor ("Outstanding Quantity" < 0)) and (Quantity <> 0) and ("Outstanding Quantity" <> 0))
                Then
                    error(
                      Text008Err,
                      "Outstanding Quantity");
                if ((("Qty. to Receive (Base)" < 0) xor ("Quantity (Base)" < 0)) and ("Quantity (Base)" <> 0) and ("Qty. to Receive (Base)" <> 0)) or
                   (Abs("Qty. to Receive (Base)") > Abs("Outstanding Qty. (Base)")) or
                   ((("Quantity (Base)" < 0) xor ("Outstanding Qty. (Base)" < 0)) and ("Quantity (Base)" <> 0) and ("Outstanding Qty. (Base)" <> 0))
                Then
                    error(
                      Text009Err,
                      "Outstanding Qty. (Base)");

                if (CurrFieldNo <> 0) and (Type = Type::Item) and ("Qty. to Receive" < 0) Then
                    CheckApplToItemLedgEntry();

                if "Job Planning Line No." <> 0 Then
                    Validate("Job Planning Line No.");
            end;
        }
        field(22; "Direct Unit Cost"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            CaptionClass = GetCaptionClass(FieldNo("Direct Unit Cost"));
            Caption = 'Direct Unit Cost';

            trigger OnValidate()
            begin
                Validate("Line Discount %");
            end;
        }
        field(23; "Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Cost (LCY)';

            trigger OnValidate()
            var
                IndirectCostPercent: Decimal;
            begin
                TestStatusOpen();
                TestField("No.");
                TestField(Quantity);

                if "Prod. Order No." <> '' Then
                    error(
                      Text99000000Err,
                      FieldCaption("Unit Cost (LCY)"));

                if CurrFieldNo = FieldNo("Unit Cost (LCY)") Then
                    if Type = Type::Item then begin
                        GetItem();
                        if Item."Costing Method" = Item."Costing Method"::Standard Then
                            error(
                              Text010Err,
                              FieldCaption("Unit Cost (LCY)"), Item.FieldCaption("Costing Method"), Item."Costing Method");
                    END;

                UnitCostCurrency := "Unit Cost (LCY)";
                GetPurchHeader();
                if PurchHeader."Currency Code" <> '' then begin
                    PurchHeader.TestField("Currency Factor");
                    GetGLSetup();
                    UnitCostCurrency :=
                      Round(
                        CurrExchRate.ExchangeAmtLCYToFCY(
                          GetDate(), "Currency Code",
                          "Unit Cost (LCY)", PurchHeader."Currency Factor"),
                        GLSetup."Unit-Amount Rounding Precision");
                END;

                "Indirect Cost %" := 0;
                if ("Direct Unit Cost" <> 0) and
                   ("Direct Unit Cost" <> ("Line Discount Amount" / Quantity))
                then begin
                    IndirectCostPercent :=
                      Round(
                        (UnitCostCurrency - "Direct Unit Cost" + "Line Discount Amount" / Quantity) /
                        ("Direct Unit Cost" - "Line Discount Amount" / Quantity) * 100, 0.00001);
                    if IndirectCostPercent >= 0 Then
                        "Indirect Cost %" := IndirectCostPercent;
                END;

                UpdateSalesCost();

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Unit Cost (LCY)", "Unit Cost (LCY)");
                    UpdateJobPrices();
                end
            end;
        }
        field(25; "VAT %"; Decimal)
        {
            Caption = 'VAT %';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(27; "Line Discount %"; Decimal)
        {
            Caption = 'Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatusOpen();
                GetPurchHeader();
                "Line Discount Amount" :=
                  Round(
                    Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") *
                    "Line Discount %" / 100,
                    Currency."Amount Rounding Precision");
                "Inv. Discount Amount" := 0;
                "Inv. Disc. Amount to Invoice" := 0;
                UpdateAmounts();
                UpdateUnitCost();
            end;
        }
        field(28; "Line Discount Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Line Discount Amount';

            trigger OnValidate()
            begin
                GetPurchHeader();
                "Line Discount Amount" := Round("Line Discount Amount", Currency."Amount Rounding Precision");
                TestStatusOpen();
                TestField(Quantity);
                if xRec."Line Discount Amount" <> "Line Discount Amount" Then
                    UpdateLineDiscPct();
                "Inv. Discount Amount" := 0;
                "Inv. Disc. Amount to Invoice" := 0;
                UpdateAmounts();
                UpdateUnitCost();
            end;
        }
        field(29; Amount; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount';
            Editable = false;

            trigger OnValidate()
            begin
                GetPurchHeader();
                Amount := Round(Amount, Currency."Amount Rounding Precision");
                CASE "VAT Calculation Type" OF
                    "VAT Calculation Type"::"Normal VAT",
                    "VAT Calculation Type"::"Reverse Charge VAT":
                        BEGIN
                            "VAT Base Amount" :=
                              Round(Amount * (1 - PurchHeader."VAT Base Discount %" / 100), Currency."Amount Rounding Precision");
                            "Amount Including VAT" :=
                              Round(Amount + "VAT Base Amount" * "VAT %" / 100, Currency."Amount Rounding Precision");
                        END;
                    "VAT Calculation Type"::"Full VAT":
                        if Amount <> 0 Then
                            FieldError(Amount,
                              StrSubstNo(
                                Text011Err, FieldCaption("VAT Calculation Type"),
                                "VAT Calculation Type"));
                    "VAT Calculation Type"::"Sales Tax":
                        BEGIN
                            PurchHeader.TestField("VAT Base Discount %", 0);
                            "VAT Base Amount" := Amount;
                            if "Use Tax" Then
                                "Amount Including VAT" := "VAT Base Amount"
                            else begin
                                "Amount Including VAT" :=
                                  Amount +
                                  Round(
                                    SalesTaxCalculate.CalculateTax(
                                      "Tax Area Code", "Tax Group Code", "Tax Liable", PurchHeader."Posting Date",
                                      "VAT Base Amount", "Quantity (Base)", PurchHeader."Currency Factor"),
                                    Currency."Amount Rounding Precision");
                                if "VAT Base Amount" <> 0 Then
                                    "VAT %" :=
                                      Round(100 * ("Amount Including VAT" - "VAT Base Amount") / "VAT Base Amount", 0.00001)
                                ELSE
                                    "VAT %" := 0;
                            END;
                        END;
                END;

                InitOutstandingAmount();
                UpdateUnitCost();
            end;
        }
        field(30; "Amount Including VAT"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amount Including VAT';
            Editable = false;

            trigger OnValidate()
            begin
                GetPurchHeader();
                "Amount Including VAT" := Round("Amount Including VAT", Currency."Amount Rounding Precision");
                CASE "VAT Calculation Type" OF
                    "VAT Calculation Type"::"Normal VAT",
                    "VAT Calculation Type"::"Reverse Charge VAT":
                        BEGIN
                            Amount :=
                              Round(
                                "Amount Including VAT" /
                                (1 + (1 - PurchHeader."VAT Base Discount %" / 100) * "VAT %" / 100),
                                Currency."Amount Rounding Precision");
                            "VAT Base Amount" :=
                              Round(Amount * (1 - PurchHeader."VAT Base Discount %" / 100), Currency."Amount Rounding Precision");
                        END;
                    "VAT Calculation Type"::"Full VAT":
                        BEGIN
                            Amount := 0;
                            "VAT Base Amount" := 0;
                        END;
                    "VAT Calculation Type"::"Sales Tax":
                        BEGIN
                            PurchHeader.TestField("VAT Base Discount %", 0);
                            if "Use Tax" then begin
                                Amount := "Amount Including VAT";
                                "VAT Base Amount" := Amount;
                            end else begin
                                Amount :=
                                  Round(
                                    SalesTaxCalculate.ReverseCalculateTax(
                                      "Tax Area Code", "Tax Group Code", "Tax Liable", PurchHeader."Posting Date",
                                      "Amount Including VAT", "Quantity (Base)", PurchHeader."Currency Factor"),
                                    Currency."Amount Rounding Precision");
                                "VAT Base Amount" := Amount;
                                if "VAT Base Amount" <> 0 Then
                                    "VAT %" :=
                                      Round(100 * ("Amount Including VAT" - "VAT Base Amount") / "VAT Base Amount", 0.00001)
                                ELSE
                                    "VAT %" := 0;
                            END;
                        END;
                END;

                InitOutstandingAmount();
                UpdateUnitCost();
            end;
        }
        field(31; "Unit Price (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Unit Price (LCY)';
        }
        field(32; "Allow Invoice Disc."; Boolean)
        {
            Caption = 'Allow Invoice Disc.';
            InitValue = true;

            trigger OnValidate()
            begin
                TestStatusOpen();
                if ("Allow Invoice Disc." <> xRec."Allow Invoice Disc.") and
                   (not "Allow Invoice Disc.")
                then begin
                    "Inv. Discount Amount" := 0;
                    "Inv. Disc. Amount to Invoice" := 0;
                    UpdateAmounts();
                    UpdateUnitCost();
                END;
            end;
        }
        field(34; "Gross Weight"; Decimal)
        {
            Caption = 'Gross Weight';
            DecimalPlaces = 0 : 5;
        }
        field(35; "Net Weight"; Decimal)
        {
            Caption = 'Net Weight';
            DecimalPlaces = 0 : 5;
        }
        field(36; "Units per Parcel"; Decimal)
        {
            Caption = 'Units per Parcel';
            DecimalPlaces = 0 : 5;
        }
        field(37; "Unit Volume"; Decimal)
        {
            Caption = 'Unit Volume';
            DecimalPlaces = 0 : 5;
        }
        field(38; "Appl.-to Item Entry"; Integer)
        {
            AccessByPermission = TableData Item = R;
            Caption = 'Appl.-to Item Entry';

            trigger OnLookup()
            begin
                SelectItemEntry();
            end;

            trigger OnValidate()
            begin
                if "Appl.-to Item Entry" <> 0 Then
                    "Location Code" := CheckApplToItemLedgEntry();
            end;
        }
        field(40; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1),
                                                          Blocked = CONST(False));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(41; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(False));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(45; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job;

            trigger OnValidate()
            var
                Job: Record Job;
                PurchaseLine: Record "Purchase Line - Staging";
            begin
                TestField("Drop Shipment", false);
                TestField("Special Order", false);
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if ReservEntryExist() Then
                    TestField("Job No.", '');

                if "Job No." <> xRec."Job No." then begin
                    Validate("Job Task No.", '');
                    Validate("Job Planning Line No.", 0);
                END;

                if "Job No." = '' then begin
                    PurchaseLine.CreateDimFromDefaultDim(Rec.FieldNo("Job No."));
                    // CreateDim(
                    //   DATABASE::Job, "Job No.",
                    // //   DimMgt.TypeToTableID3(Type), "No.",
                    //   TypeToTableID3(Type), "No.",
                    //   DATABASE::"Responsibility Center", "Responsibility Center",
                    //   DATABASE::"Work Center", "Work Center No.");
                    EXIT;
                END;

                if not (Type IN [Type::Item, Type::"G/L Account"]) Then
                    FieldError("Job No.", StrSubstNo(Text012Err, FieldCaption(Type), Type));
                Job.Get("Job No.");
                Job.TestBlocked();
                "Job Currency Code" := Job."Currency Code";

                PurchaseLine.CreateDimFromDefaultDim(Rec.FieldNo("Job No."));
                // CreateDim(
                //   DATABASE::Job, "Job No.",
                // //   DimMgt.TypeToTableID3(Type), "No.",
                //   TypeToTableID3(Type), "No.",
                //   DATABASE::"Responsibility Center", "Responsibility Center",
                //   DATABASE::"Work Center", "Work Center No.");
            end;
        }
        field(54; "Indirect Cost %"; Decimal)
        {
            Caption = 'Indirect Cost %';
            DecimalPlaces = 0 : 5;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestField("No.");
                TestStatusOpen();

                if Type = Type::"Charge (Item)" Then
                    TestField("Indirect Cost %", 0);

                if (Type = Type::Item) AND ("Prod. Order No." = '') then begin
                    GetItem();
                    if Item."Costing Method" = Item."Costing Method"::Standard Then
                        error(
                          Text010Err,
                          FieldCaption("Indirect Cost %"), Item.FieldCaption("Costing Method"), Item."Costing Method");
                END;

                UpdateUnitCost();
            end;
        }
        field(56; "Recalculate Invoice Disc."; Boolean)
        {
            Caption = 'Recalculate Invoice Disc.';
            Editable = false;
        }
        field(57; "Outstanding Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Outstanding Amount';
            Editable = false;

            trigger OnValidate()
            var
                Currency2: Record Currency;
            begin
                GetPurchHeader();
                Currency2.InitRoundingPrecision();
                if PurchHeader."Currency Code" <> '' Then
                    "Outstanding Amount (LCY)" :=
                      Round(
                        CurrExchRate.ExchangeAmtFCYToLCY(
                          GetDate(), "Currency Code",
                          "Outstanding Amount", PurchHeader."Currency Factor"),
                        Currency2."Amount Rounding Precision")
                ELSE
                    "Outstanding Amount (LCY)" :=
                      Round("Outstanding Amount", Currency2."Amount Rounding Precision");

                "Outstanding Amt. Ex. VAT (LCY)" :=
                  Round("Outstanding Amount (LCY)" / (1 + "VAT %" / 100), Currency2."Amount Rounding Precision");
            end;
        }
        field(58; "Qty. Rcd. Not Invoiced"; Decimal)
        {
            Caption = 'Qty. Rcd. Not Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(59; "Amt. Rcd. Not Invoiced"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Amt. Rcd. Not Invoiced';
            Editable = false;

            trigger OnValidate()
            var
                Currency2: Record Currency;
            begin
                GetPurchHeader();
                Currency2.InitRoundingPrecision();
                if PurchHeader."Currency Code" <> '' Then
                    "Amt. Rcd. Not Invoiced (LCY)" :=
                      Round(
                        CurrExchRate.ExchangeAmtFCYToLCY(
                          GetDate(), "Currency Code",
                          "Amt. Rcd. Not Invoiced", PurchHeader."Currency Factor"),
                        Currency2."Amount Rounding Precision")
                ELSE
                    "Amt. Rcd. Not Invoiced (LCY)" :=
                      Round("Amt. Rcd. Not Invoiced", Currency2."Amount Rounding Precision");

                "A. Rcd. Not Inv. Ex. VAT (LCY)" :=
                  Round("Amt. Rcd. Not Invoiced (LCY)" / (1 + "VAT %" / 100), Currency2."Amount Rounding Precision");
            end;
        }
        field(60; "Quantity Received"; Decimal)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Quantity Received';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(61; "Quantity Invoiced"; Decimal)
        {
            Caption = 'Quantity Invoiced';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(63; "Receipt No."; Code[20])
        {
            Caption = 'Receipt No.';
            Editable = false;
        }
        field(64; "Receipt Line No."; Integer)
        {
            Caption = 'Receipt Line No.';
            Editable = false;
        }
        field(67; "Profit %"; Decimal)
        {
            Caption = 'Profit %';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(68; "Pay-to Vendor No."; Code[20])
        {
            Caption = 'Pay-to Vendor No.';
            Editable = false;
            TableRelation = Vendor;
        }
        field(69; "Inv. Discount Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Discount Amount';
            Editable = false;

            trigger OnValidate()
            begin
                UpdateAmounts();
                UpdateUnitCost();
                CalcInvDiscToInvoice();
            end;
        }
        field(70; "Vendor Item No."; Text[20])
        {
            Caption = 'Vendor Item No.';

            trigger OnValidate()
            begin
                if PurchHeader."Send IC Document" and
                   ("IC Partner Ref. Type" = "IC Partner Ref. Type"::"Vendor Item No.")
                Then
                    "IC Partner Reference" := "Vendor Item No.";
            end;
        }
        field(71; "Sales Order No."; Code[20])
        {
            Caption = 'Sales Order No.';
            Editable = false;
            TableRelation = if ("Drop Shipment" = CONST(True)) "Sales Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            begin
                if (xRec."Sales Order No." <> "Sales Order No.") and (Quantity <> 0) Then;
                //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
            end;
        }
        field(72; "Sales Order Line No."; Integer)
        {
            Caption = 'Sales Order Line No.';
            Editable = false;
            TableRelation = if ("Drop Shipment" = CONST(True)) "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                                                         "Document No." = FIELD("Sales Order No."));

            trigger OnValidate()
            begin
                if (xRec."Sales Order Line No." <> "Sales Order Line No.") AND (Quantity <> 0) Then;
                //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
            end;
        }
        field(73; "Drop Shipment"; Boolean)
        {
            AccessByPermission = TableData "Drop Shpt. Post. Buffer" = R;
            Caption = 'Drop Shipment';
            Editable = false;

            trigger OnValidate()
            begin
                if (xRec."Drop Shipment" <> "Drop Shipment") and (Quantity <> 0) Then;
                //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                if "Drop Shipment" then begin
                    "Bin Code" := '';
                    Evaluate("Inbound Whse. Handling Time", '<0D>');
                    Validate("Inbound Whse. Handling Time");
                    InitOutstanding();
                    InitQtyToReceive();
                END;
            end;
        }
        field(74; "Gen. Bus. Posting Group"; Code[20])
        {
            Caption = 'Gen. Bus. Posting Group';
            TableRelation = "Gen. Business Posting Group";

            trigger OnValidate()
            begin
                if xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" Then
                    if GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp, "Gen. Bus. Posting Group") Then
                        Validate("VAT Bus. Posting Group", GenBusPostingGrp."Def. VAT Bus. Posting Group");
            end;
        }
        field(75; "Gen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            TableRelation = "Gen. Product Posting Group";

            trigger OnValidate()
            begin
                TestStatusOpen();
                if xRec."Gen. Prod. Posting Group" <> "Gen. Prod. Posting Group" Then
                    if GenProdPostingGrp.ValidateVatProdPostingGroup(GenProdPostingGrp, "Gen. Prod. Posting Group") Then
                        Validate("VAT Prod. Posting Group", GenProdPostingGrp."Def. VAT Prod. Posting Group");
            end;
        }
        field(77; "VAT Calculation Type"; Enum "Tax Calculation Type")
        {
            Caption = 'VAT Calculation Type';
            Editable = false;
        }
        field(78; "Transaction Type"; Code[10])
        {
            Caption = 'Transaction Type';
            TableRelation = "Transaction Type";
        }
        field(79; "Transport Method"; Code[10])
        {
            Caption = 'Transport Method';
            TableRelation = "Transport Method";
        }
        field(80; "Attached to Line No."; Integer)
        {
            CaptionML = ENU = 'Attached to Line No.';
            Editable = false;
            TableRelation = "Purchase Line - Staging"."Line No." WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("Document No."));
        }
        field(81; "Entry Point"; Code[10])
        {
            Caption = 'Entry Point';
            TableRelation = "Entry/Exit Point";
        }
        field(82; "Area"; Code[10])
        {
            Caption = 'Area';
            TableRelation = Area;
        }
        field(83; "Transaction Specification"; Code[10])
        {
            Caption = 'Transaction Specification';
            TableRelation = "Transaction Specification";
        }
        field(85; "Tax Area Code"; Code[20])
        {
            Caption = 'Tax Area Code';
            TableRelation = "Tax Area";

            trigger OnValidate()
            begin
                UpdateAmounts();
            end;
        }
        field(86; "Tax Liable"; Boolean)
        {
            Caption = 'Tax Liable';

            trigger OnValidate()
            begin
                UpdateAmounts();
            end;
        }
        field(87; "Tax Group Code"; Code[20])
        {
            Caption = 'Tax Group Code';
            TableRelation = "Tax Group";

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdateAmounts();
            end;
        }
        field(88; "Use Tax"; Boolean)
        {
            Caption = 'Use Tax';

            trigger OnValidate()
            begin
                UpdateAmounts();
            end;
        }
        field(89; "VAT Bus. Posting Group"; Code[20])
        {
            Caption = 'VAT Bus. Posting Group';
            TableRelation = "VAT Business Posting Group";

            trigger OnValidate()
            begin
                //VALIDATE("VAT Prod. Posting Group");
            end;
        }
        field(90; "VAT Prod. Posting Group"; Code[20])
        {
            Caption = 'VAT Prod. Posting Group';
            TableRelation = "VAT Product Posting Group";

            trigger OnValidate()
            begin
                TestStatusOpen();
                VATPostingSetup.Get("VAT Bus. Posting Group", "VAT Prod. Posting Group");
                "VAT Difference" := 0;
                GetPurchHeader();
                "VAT %" := VATPostingSetup."VAT %";
                "VAT Calculation Type" := VATPostingSetup."VAT Calculation Type";
                "VAT Identifier" := VATPostingSetup."VAT Identifier";
                case "VAT Calculation Type" of
                    "VAT Calculation Type"::"Reverse Charge VAT",
                  "VAT Calculation Type"::"Sales Tax":
                        "VAT %" := 0;
                    "VAT Calculation Type"::"Full VAT":
                        begin
                            TestField(Type, Type::"G/L Account");
                            TestField("No.", VATPostingSetup.GetPurchAccount(false));
                        end;
                end;
                if PurchHeader."Prices Including VAT" and (Type = Type::Item) Then
                    "Direct Unit Cost" :=
                      Round(
                        "Direct Unit Cost" * (100 + "VAT %") / (100 + xRec."VAT %"),
                        Currency."Unit-Amount Rounding Precision");
                UpdateAmounts();
            end;
        }
        field(91; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(92; "Outstanding Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY)';
            Editable = false;
        }
        field(93; "Amt. Rcd. Not Invoiced (LCY)"; Decimal)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            AutoFormatType = 1;
            Caption = 'Amt. Rcd. Not Invoiced (LCY)';
            Editable = false;
        }
        field(95; "Reserved Quantity"; Decimal)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            CalcFormula = Sum("Reservation Entry".Quantity WHERE("Source ID" = FIELD("Document No."),
                                                                  "Source Ref. No." = FIELD("Line No."),
                                                                  "Source Type" = CONST(39),
#pragma warning disable AL0603
                                                                  "Source Subtype" = FIELD("Document Type"),
#pragma warning restore
                                                                  "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(97; "Blanket Order No."; Code[20])
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Blanket Order No.';
            TableRelation = "Purchase Header - Staging"."No." WHERE("Document Type" = CONST("Blanket Order"));
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            begin
                TestField("Quantity Received", 0);
                BlanketOrderLookup();
            end;

            trigger OnValidate()
            begin
                TestField("Quantity Received", 0);
                if "Blanket Order No." = '' Then
                    "Blanket Order Line No." := 0
                else
                    Validate("Blanket Order Line No.");
            end;
        }
        field(98; "Blanket Order Line No."; Integer)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Blanket Order Line No.';
            TableRelation = "Purchase Line - Staging"."Line No." WHERE("Document Type" = CONST("Blanket Order"),
                                                              "Document No." = FIELD("Blanket Order No."));
            //This property is currently not supported
            //TestTableRelation = false;

            trigger OnLookup()
            begin
                BlanketOrderLookup();
            end;

            trigger OnValidate()
            begin
                TestField("Quantity Received", 0);
                if "Blanket Order Line No." <> 0 then begin
                    PurchLine2.Get("Document Type"::"Blanket Order", "Blanket Order No.", "Blanket Order Line No.");
                    PurchLine2.TestField(Type, Type);
                    PurchLine2.TestField("No.", "No.");
                    PurchLine2.TestField("Pay-to Vendor No.", "Pay-to Vendor No.");
                    PurchLine2.TestField("Buy-from Vendor No.", "Buy-from Vendor No.");
                    if "Drop Shipment" then begin
                        PurchLine2.TestField("Variant Code", "Variant Code");
                        PurchLine2.TestField("Location Code", "Location Code");
                        PurchLine2.TestField("Unit of Measure Code", "Unit of Measure Code");
                    end else begin
                        Validate("Variant Code", PurchLine2."Variant Code");
                        Validate("Location Code", PurchLine2."Location Code");
                        Validate("Unit of Measure Code", PurchLine2."Unit of Measure Code");
                    END;
                    Validate("Direct Unit Cost", PurchLine2."Direct Unit Cost");
                    Validate("Line Discount %", PurchLine2."Line Discount %");
                END;
            end;
        }
        field(99; "VAT Base Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'VAT Base Amount';
            Editable = false;
        }
        field(100; "Unit Cost"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 2;
            Caption = 'Unit Cost';
            Editable = false;
        }
        field(101; "System-Created Entry"; Boolean)
        {
            Caption = 'System-Created Entry';
            Editable = false;
        }
        field(103; "Line Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CaptionClass = GetCaptionClass(FieldNo("Line Amount"));
            Caption = 'Line Amount';

            trigger OnValidate()
            begin
                TestField(Type);
                TestField(Quantity);
                TestField("Direct Unit Cost");

                GetPurchHeader();
                "Line Amount" := Round("Line Amount", Currency."Amount Rounding Precision");
                Validate(
                  "Line Discount Amount", Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") - "Line Amount");
            end;
        }
        field(104; "VAT Difference"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'VAT Difference';
            Editable = false;
        }
        field(105; "Inv. Disc. Amount to Invoice"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Inv. Disc. Amount to Invoice';
            Editable = false;
        }
        field(106; "VAT Identifier"; Code[20])
        {
            Caption = 'VAT Identifier';
            Editable = false;
        }
        field(107; "IC Partner Ref. Type"; Enum "IC Partner Reference Type")
        {
            AccessByPermission = TableData "IC G/L Account" = R;
            Caption = 'IC Partner Ref. Type';
            // OptionCaption = ' ,G/L Account,Item,,,Charge (Item),Cross Reference,Common Item No.,Vendor Item No.';
            // OptionMembers = " ","G/L Account",Item,,,"Charge (Item)","Cross Reference","Common Item No.","Vendor Item No.";

            trigger OnValidate()
            begin
                if "IC Partner Code" <> '' Then
                    "IC Partner Ref. Type" := "IC Partner Ref. Type"::"G/L Account";
                if "IC Partner Ref. Type" <> xRec."IC Partner Ref. Type" Then
                    "IC Partner Reference" := '';
                if "IC Partner Ref. Type" = "IC Partner Ref. Type"::"Common Item No." then begin
                    if Item."No." <> "No." Then
                        Item.Get("No.");
                    Item.TestField("Common Item No.");
                    "IC Partner Reference" := Item."Common Item No.";
                END;
            end;
        }
        field(108; "IC Partner Reference"; Code[20])
        {
            AccessByPermission = TableData "IC G/L Account" = R;
            Caption = 'IC Partner Reference';

            trigger OnLookup()
            var
                ICGLAccount: Record "IC G/L Account";
                ItemCrossReference: Record "Item Reference";
                ItemVendorCatalog: Record "Item Vendor";
            begin
                if "No." <> '' Then
                    case "IC Partner Ref. Type" of
                        "IC Partner Ref. Type"::"G/L Account":
                            begin
                                if ICGLAccount.Get("IC Partner Reference") Then;
                                if Page.RunModal(Page::"IC G/L Account List", ICGLAccount) = Action::LookupOK Then
                                    Validate("IC Partner Reference", ICGLAccount."No.");
                            end;
                        "IC Partner Ref. Type"::Item:
                            begin
                                if Item.Get("IC Partner Reference") Then;
                                if Page.RunModal(Page::"Item List", Item) = Action::LookupOK Then
                                    Validate("IC Partner Reference", Item."No.");
                            end;
                        "IC Partner Ref. Type"::"Cross Reference":
                            begin
                                GetPurchHeader();
                                ItemCrossReference.Reset();
                                ItemCrossReference.SetCurrentKey("Reference Type", "Reference Type No.");
                                ItemCrossReference.SetFilter(
                                  "Reference Type", '%1|%2',
                                  ItemCrossReference."Reference Type"::Vendor,
                                  ItemCrossReference."Reference Type"::" ");
                                ItemCrossReference.SetFilter("Reference Type No.", '%1|%2', PurchHeader."Buy-from Vendor No.", '');
                                if Page.RunModal(Page::"Item Reference List", ItemCrossReference) = Action::LookupOK Then
                                    Validate("IC Partner Reference", ItemCrossReference."Reference No.");
                            end;
                        "IC Partner Ref. Type"::"Vendor Item No.":
                            begin
                                GetPurchHeader();
                                ItemVendorCatalog.SetCurrentKey("Vendor No.");
                                ItemVendorCatalog.SetRange("Vendor No.", PurchHeader."Buy-from Vendor No.");
                                if Page.RunModal(Page::"Vendor Item Catalog", ItemVendorCatalog) = Action::LookupOK Then
                                    Validate("IC Partner Reference", ItemVendorCatalog."Vendor Item No.");
                            end;
                    end;
            end;
        }
        field(109; "Prepayment %"; Decimal)
        {
            Caption = 'Prepayment %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdatePrepmtSetupFields();

                if HasTypeToFillMandatoryFields() Then
                    UpdateAmounts();
            end;
        }
        field(110; "Prepmt. Line Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CaptionClass = GetCaptionClass(FieldNo("Prepmt. Line Amount"));
            Caption = 'Prepmt. Line Amount';
            MinValue = 0;

            trigger OnValidate()
            begin
                TestStatusOpen();
                PrePaymentLineAmountEntered := true;
                TestField("Line Amount");
                if "Prepmt. Line Amount" < "Prepmt. Amt. Inv." Then
                    FieldError("Prepmt. Line Amount", StrSubstNo(Text038Err, "Prepmt. Amt. Inv."));
                if "Prepmt. Line Amount" > "Line Amount" Then
                    FieldError("Prepmt. Line Amount", StrSubstNo(Text039Err, "Line Amount"));
                Validate("Prepayment %", Round("Prepmt. Line Amount" * 100 / "Line Amount", 0.00001));
            end;
        }
        field(111; "Prepmt. Amt. Inv."; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CaptionClass = GetCaptionClass(FieldNo("Prepmt. Amt. Inv."));
            Caption = 'Prepmt. Amt. Inv.';
            Editable = false;
        }
        field(112; "Prepmt. Amt. Incl. VAT"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepmt. Amt. Incl. VAT';
            Editable = false;
        }
        field(113; "Prepayment Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepayment Amount';
            Editable = false;
        }
        field(114; "Prepmt. VAT Base Amt."; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepmt. VAT Base Amt.';
            Editable = false;
        }
        field(115; "Prepayment VAT %"; Decimal)
        {
            Caption = 'Prepayment VAT %';
            DecimalPlaces = 0 : 5;
            Editable = false;
            MinValue = 0;
        }
        field(116; "Prepmt. VAT Calc. Type"; Enum "Tax Calculation Type")
        {
            Caption = 'Prepmt. VAT Calc. Type';
            Editable = false;
        }
        field(117; "Prepayment VAT Identifier"; Code[20])
        {
            Caption = 'Prepayment VAT Identifier';
            Editable = false;
        }
        field(118; "Prepayment Tax Area Code"; Code[20])
        {
            Caption = 'Prepayment Tax Area Code';
            TableRelation = "Tax Area";

            trigger OnValidate()
            begin
                UpdateAmounts();
            end;
        }
        field(119; "Prepayment Tax Liable"; Boolean)
        {
            Caption = 'Prepayment Tax Liable';

            trigger OnValidate()
            begin
                UpdateAmounts();
            end;
        }
        field(120; "Prepayment Tax Group Code"; Code[20])
        {
            Caption = 'Prepayment Tax Group Code';
            TableRelation = "Tax Group";

            trigger OnValidate()
            begin
                TestStatusOpen();
                UpdateAmounts();
            end;
        }
        field(121; "Prepmt Amt to Deduct"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CaptionClass = GetCaptionClass(FieldNo("Prepmt Amt to Deduct"));
            Caption = 'Prepmt Amt to Deduct';
            MinValue = 0;

            trigger OnValidate()
            begin
                if "Prepmt Amt to Deduct" > "Prepmt. Amt. Inv." - "Prepmt Amt Deducted" Then
                    FieldError(
                      "Prepmt Amt to Deduct",
                      StrSubstNo(Text039Err, "Prepmt. Amt. Inv." - "Prepmt Amt Deducted"));

                if "Prepmt Amt to Deduct" > "Qty. to Invoice" * "Direct Unit Cost" Then
                    FieldError(
                      "Prepmt Amt to Deduct",
                      StrSubstNo(Text039Err, "Qty. to Invoice" * "Direct Unit Cost"));
                if ("Prepmt. Amt. Inv." - "Prepmt Amt to Deduct" - "Prepmt Amt Deducted") >
                   (Quantity - "Qty. to Invoice" - "Quantity Invoiced") * "Direct Unit Cost"
                Then
                    FieldError(
                      "Prepmt Amt to Deduct",
                      StrSubstNo(Text038Err,
                        "Prepmt. Amt. Inv." - "Prepmt Amt Deducted" -
                        (Quantity - "Qty. to Invoice" - "Quantity Invoiced") * "Direct Unit Cost"));
            end;
        }
        field(122; "Prepmt Amt Deducted"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CaptionClass = GetCaptionClass(FieldNo("Prepmt Amt Deducted"));
            Caption = 'Prepmt Amt Deducted';
            Editable = false;
        }
        field(123; "Prepayment Line"; Boolean)
        {
            Caption = 'Prepayment Line';
            Editable = false;
        }
        field(124; "Prepmt. Amount Inv. Incl. VAT"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepmt. Amount Inv. Incl. VAT';
            Editable = false;
        }
        field(129; "Prepmt. Amount Inv. (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Prepmt. Amount Inv. (LCY)';
            Editable = false;
        }
        field(130; "IC Partner Code"; Code[20])
        {
            Caption = 'IC Partner Code';
            TableRelation = "IC Partner";

            trigger OnValidate()
            begin
                if "IC Partner Code" <> '' then begin
                    TestField(Type, Type::"G/L Account");
                    GetPurchHeader();
                    PurchHeader.TestField("Buy-from IC Partner Code", '');
                    PurchHeader.TestField("Pay-to IC Partner Code", '');
                    Validate("IC Partner Ref. Type", "IC Partner Ref. Type"::"G/L Account");
                end;
            end;
        }
        field(132; "Prepmt. VAT Amount Inv. (LCY)"; Decimal)
        {
            Caption = 'Prepmt. VAT Amount Inv. (LCY)';
            Editable = false;
        }
        field(135; "Prepayment VAT Difference"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepayment VAT Difference';
            Editable = false;
        }
        field(136; "Prepmt VAT Diff. to Deduct"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepmt VAT Diff. to Deduct';
            Editable = false;
        }
        field(137; "Prepmt VAT Diff. Deducted"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Prepmt VAT Diff. Deducted';
            Editable = false;
        }
        field(140; "Outstanding Amt. Ex. VAT (LCY)"; Decimal)
        {
            Caption = 'Outstanding Amt. Ex. VAT (LCY)';
        }
        field(141; "A. Rcd. Not Inv. Ex. VAT (LCY)"; Decimal)
        {
            Caption = 'A. Rcd. Not Inv. Ex. VAT (LCY)';
        }
        field(480; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions();
            end;

            trigger OnValidate()
            begin
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
            end;
        }
        field(1001; "Job Task No."; Code[20])
        {
            Caption = 'Job Task No.';
            TableRelation = "Job Task"."Job Task No." WHERE("Job No." = FIELD("Job No."));

            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line - Staging";
            begin
                TestField("Receipt No.", '');

                if "Job Task No." <> xRec."Job Task No." then begin
                    Validate("Job Planning Line No.", 0);
                    if "Document Type" = "Document Type"::Order Then
                        TestField("Quantity Received", 0);
                END;

                if "Job Task No." = '' then begin
                    Clear(TempJobJnlLine);
                    "Job Line Type" := "Job Line Type"::" ";
                    UpdateJobPrices();
                    // CreateDim(
                    // //   DimMgt.TypeToTableID3(Type), "No.",
                    //   TypeToTableID3(Type), "No.",
                    //   DATABASE::Job, "Job No.",
                    //   DATABASE::"Responsibility Center", "Responsibility Center",
                    //   DATABASE::"Work Center", "Work Center No.");
                    PurchaseLine.CreateDimFromDefaultDim(0);
                    exit;
                end;

                JobSetCurrencyFactor();
                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(true);
                    UpdateJobPrices();
                end;
                UpdateDimensionsFromJobTask();
            end;
        }
        field(1002; "Job Line Type"; Enum "Job Line Type")
        {
            AccessByPermission = TableData Job = R;
            Caption = 'Job Line Type';

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if "Job Planning Line No." <> 0 Then
                    error(Text048Err, FieldCaption("Job Line Type"), FieldCaption("Job Planning Line No."));
            end;
        }
        field(1003; "Job Unit Price"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Unit Price';

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Unit Price", "Job Unit Price");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1004; "Job Total Price"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Total Price';
            Editable = false;
        }
        field(1005; "Job Line Amount"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            AutoFormatExpression = "Job Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Job Line Amount';

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Line Amount", "Job Line Amount");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1006; "Job Line Discount Amount"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            AutoFormatExpression = "Job Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Job Line Discount Amount';

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Line Discount Amount", "Job Line Discount Amount");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1007; "Job Line Discount %"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Line Discount %';
            DecimalPlaces = 0 : 5;
            MaxValue = 100;
            MinValue = 0;

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Line Discount %", "Job Line Discount %");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1008; "Job Unit Price (LCY)"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Unit Price (LCY)';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Unit Price (LCY)", "Job Unit Price (LCY)");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1009; "Job Total Price (LCY)"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Total Price (LCY)';
            Editable = false;
        }
        field(1010; "Job Line Amount (LCY)"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Job Line Amount (LCY)';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Line Amount (LCY)", "Job Line Amount (LCY)");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1011; "Job Line Disc. Amount (LCY)"; Decimal)
        {
            AccessByPermission = TableData Job = R;
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Job Line Disc. Amount (LCY)';
            Editable = false;

            trigger OnValidate()
            begin
                TestField("Receipt No.", '');
                if "Document Type" = "Document Type"::Order Then
                    TestField("Quantity Received", 0);

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(false);
                    TempJobJnlLine.Validate("Line Discount Amount (LCY)", "Job Line Disc. Amount (LCY)");
                    UpdateJobPrices();
                END;
            end;
        }
        field(1012; "Job Currency Factor"; Decimal)
        {
            BlankZero = true;
            Caption = 'Job Currency Factor';
        }
        field(1013; "Job Currency Code"; Code[20])
        {
            Caption = 'Job Currency Code';
        }
        field(1019; "Job Planning Line No."; Integer)
        {
            AccessByPermission = TableData Job = R;
            BlankZero = true;
            Caption = 'Job Planning Line No.';

            trigger OnLookup()
            var
                JobPlanningLine: Record "Job Planning Line";
            begin
                JobPlanningLine.SetRange("Job No.", "Job No.");
                JobPlanningLine.SetRange("Job Task No.", "Job Task No.");
                case Type of
                    Type::"G/L Account":
                        JobPlanningLine.SetRange(Type, JobPlanningLine.Type::"G/L Account");
                    Type::Item:
                        JobPlanningLine.SetRange(Type, JobPlanningLine.Type::Item);
                end;
                JobPlanningLine.SetRange("No.", "No.");
                JobPlanningLine.SetRange("Usage Link", true);
                JobPlanningLine.SetRange("System-Created Entry", false);

                if Page.RunModal(0, JobPlanningLine) = Action::LookupOK Then
                    Validate("Job Planning Line No.", JobPlanningLine."Line No.");
            end;

            trigger OnValidate()
            var
                JobPlanningLine: Record "Job Planning Line";
            begin
                if "Job Planning Line No." <> 0 then begin
                    JobPlanningLine.Get("Job No.", "Job Task No.", "Job Planning Line No.");
                    JobPlanningLine.TestField("Job No.", "Job No.");
                    JobPlanningLine.TestField("Job Task No.", "Job Task No.");
                    case Type of
                        Type::"G/L Account":
                            JobPlanningLine.TestField(Type, JobPlanningLine.Type::"G/L Account");
                        Type::Item:
                            JobPlanningLine.TestField(Type, JobPlanningLine.Type::Item);
                    end;
                    JobPlanningLine.TestField("No.", "No.");
                    JobPlanningLine.TestField("Usage Link", true);
                    JobPlanningLine.TestField("System-Created Entry", false);

                    // Dhaval Dangar
                    // "Job Line Type" := JobPlanningLine."Line Type" + 1;
                    "Job Line Type" := JobPlanningLine.ConvertToJobLineType();
                    // Dhaval Dangar

                    Validate("Job Remaining Qty.", JobPlanningLine."Remaining Qty." - "Qty. to Invoice");
                end else
                    Validate("Job Remaining Qty.", 0);
            end;
        }
        field(1030; "Job Remaining Qty."; Decimal)
        {
            AccessByPermission = TableData Job = R;
            Caption = 'Job Remaining Qty.';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            var
                JobPlanningLine: Record "Job Planning Line";
            begin
                if ("Job Remaining Qty." <> 0) and ("Job Planning Line No." = 0) Then
                    error(Text047Err, FieldCaption("Job Remaining Qty."), FieldCaption("Job Planning Line No."));

                if "Job Planning Line No." <> 0 then begin
                    JobPlanningLine.GET("Job No.", "Job Task No.", "Job Planning Line No.");
                    if JobPlanningLine.Quantity >= 0 then begin
                        if "Job Remaining Qty." < 0 Then
                            "Job Remaining Qty." := 0;
                    end else begin
                        if "Job Remaining Qty." > 0 Then
                            "Job Remaining Qty." := 0;
                    END;
                END;
                "Job Remaining Qty. (Base)" := CalcBaseQty("Job Remaining Qty.");
            end;
        }
        field(1031; "Job Remaining Qty. (Base)"; Decimal)
        {
            Caption = 'Job Remaining Qty. (Base)';
        }
        field(1700; "Deferral Code"; Code[10])
        {
            Caption = 'Deferral Code';
            TableRelation = "Deferral Template"."Deferral Code";

            trigger OnValidate()
            var
                DeferralPostDate: Date;
            begin
                GetPurchHeader();
                DeferralPostDate := PurchHeader."Posting Date";

                DeferralUtilities.DeferralCodeOnValidate(
                  "Deferral Code", GetPurchDeferralDocType(), '', '',
                  "Document Type".AsInteger(), "Document No.", "Line No.",
                  GetDeferralAmount(), DeferralPostDate,
                  Description, PurchHeader."Currency Code");

                if "Document Type" = "Document Type"::"Return Order" Then
                    "Returns Deferral Start Date" :=
                      DeferralUtilities.GetDeferralStartDate(GetPurchDeferralDocType(),
                        "Document Type".AsInteger(), "Document No.", "Line No.", "Deferral Code", PurchHeader."Posting Date");
            end;
        }
        field(1702; "Returns Deferral Start Date"; Date)
        {
            Caption = 'Returns Deferral Start Date';

            trigger OnValidate()
            var
                DeferralHeader: Record "Deferral Header";
                DeferralUtilities: Codeunit "Deferral Utilities";
            begin
                GetPurchHeader();
                if DeferralHeader.GET(GetPurchDeferralDocType(), '', '', "Document Type", "Document No.", "Line No.") Then
                    DeferralUtilities.CreateDeferralSchedule("Deferral Code", GetPurchDeferralDocType(), '', '',
                      "Document Type".AsInteger(), "Document No.", "Line No.", GetDeferralAmount(),
                      DeferralHeader."Calc. Method", "Returns Deferral Start Date",
                      DeferralHeader."No. of Periods", true,
                      DeferralHeader."Schedule Description", false,
                      PurchHeader."Currency Code");
            end;
        }
        field(5401; "Prod. Order No."; Code[20])
        {
            AccessByPermission = TableData "Machine Center" = R;
            Caption = 'Prod. Order No.';
            Editable = false;
            TableRelation = "Production Order"."No." WHERE(Status = CONST(Released));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if "Drop Shipment" Then
                    error(
                      Text001Err,
                      FieldCaption("Prod. Order No."), "Sales Order No.");

                //AddOnIntegrMgt.ValidateProdOrderOnPurchLine(Rec); //DAT001 - Commented
            end;
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = if (Type = CONST(Item)) "Item Variant".Code WHERE("Item No." = FIELD("No."));

            trigger OnValidate()
            begin
                if "Variant Code" <> '' Then
                    TestField(Type, Type::Item);
                TestStatusOpen();

                if xRec."Variant Code" <> "Variant Code" then begin
                    TestField("Qty. Rcd. Not Invoiced", 0);
                    TestField("Receipt No.", '');

                    TestField("Return Qty. Shipped Not Invd.", 0);
                    TestField("Return Shipment No.", '');
                END;

                if "Drop Shipment" Then
                    error(
                      Text001Err,
                      FieldCaption("Variant Code"), "Sales Order No.");

                if Type = Type::Item Then
                    UpdateDirectUnitCost(FieldNo("Variant Code"));

                if (xRec."Variant Code" <> "Variant Code") and (Quantity <> 0) then begin
                    //ReservePurchLine.VerifyChange(Rec,xRec); //DAT001 - Commented
                    //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                    InitItemAppl();
                END;

                UpdateLeadTimeFields();
                UpdateDates();
                GetDefaultBin();
                if Type = Type::Item Then
                    UpdateItemReference();

                if JobTaskIsSet() then begin
                    CreateTempJobJnlLine(true);
                    UpdateJobPrices();
                END;
            end;
        }
        field(5403; "Bin Code"; Code[20])
        {
            Caption = 'Bin Code';
            TableRelation = if ("Document Type" = FILTER('Order|Invoice'),
                                Quantity = FILTER(< 0)) "Bin Content"."Bin Code" WHERE("Location Code" = FIELD("Location Code"),
                                                                                     "Item No." = FIELD("No."),
                                                                                     "Variant Code" = FIELD("Variant Code"))
            ELSE if ("Document Type" = FILTER("Return Order" | "Credit Memo"),
                                                                                              Quantity = FILTER(>= 0)) "Bin Content"."Bin Code" WHERE("Location Code" = FIELD("Location Code"),
                                                                                                                                                    "Item No." = FIELD("No."),
                                                                                                                                                    "Variant Code" = FIELD("Variant Code"))
            ELSE
            Bin.Code WHERE("Location Code" = FIELD("Location Code"));

            trigger OnLookup()
            var
                WMSManagement: Codeunit "WMS Management";
                BinCode: Code[20];
            begin
                if NOT IsInbound AND ("Quantity (Base)" <> 0) Then
                    BinCode := WMSManagement.BinContentLookUp("Location Code", "No.", "Variant Code", '', "Bin Code")
                ELSE
                    BinCode := WMSManagement.BinLookUp("Location Code", "No.", "Variant Code", '');

                if BinCode <> '' Then
                    Validate("Bin Code", BinCode);
            end;

            trigger OnValidate()
            var
                WMSManagement: Codeunit "WMS Management";
            begin
                if "Bin Code" <> '' then begin
                    if not IsInbound() and ("Quantity (Base)" <> 0) Then
                        WMSManagement.FindBinContent("Location Code", "Bin Code", "No.", "Variant Code", '')
                    ELSE
                        WMSManagement.FindBin("Location Code", "Bin Code", '');
                END;

                if "Drop Shipment" Then
                    error(
                      Text001Err,
                      FieldCaption("Bin Code"), "Sales Order No.");

                TestField(Type, Type::Item);
                TestField("Location Code");

                if "Bin Code" <> '' then begin
                    GetLocation("Location Code");
                    Location.TestField("Bin Mandatory");
                    CheckWarehouse();
                END;
            end;
        }
        field(5404; "Qty. per Unit of Measure"; Decimal)
        {
            Caption = 'Qty. per Unit of Measure';
            DecimalPlaces = 0 : 5;
            Editable = false;
            InitValue = 1;
        }
        field(5407; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = if (Type = CONST(Item),
                                "No." = FILTER(<> '')) "Item Unit of Measure".Code WHERE("Item No." = FIELD("No."))
            ELSE
            "Unit of Measure";

            trigger OnValidate()
            var
                UnitOfMeasureTranslation: Record "Unit of Measure Translation";
            begin
                TestStatusOpen();
                TestField("Quantity Received", 0);
                TestField("Qty. Received (Base)", 0);
                TestField("Qty. Rcd. Not Invoiced", 0);
                TestField("Return Qty. Shipped", 0);
                TestField("Return Qty. Shipped (Base)", 0);
                if "Unit of Measure Code" <> xRec."Unit of Measure Code" then begin
                    TestField("Receipt No.", '');
                    TestField("Return Shipment No.", '');
                end;
                if "Drop Shipment" Then
                    error(
                      Text001Err,
                      FieldCaption("Unit of Measure Code"), "Sales Order No.");
                //if (xRec."Unit of Measure" <> "Unit of Measure") AND (Quantity <> 0) Then //DAT001 - Commented
                //WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec); //DAT001 - Commented
                UpdateDirectUnitCost(FieldNo("Unit of Measure Code"));
                if "Unit of Measure Code" = '' Then
                    "Unit of Measure" := ''
                else begin
                    UnitOfMeasure.GET("Unit of Measure Code");
                    "Unit of Measure" := UnitOfMeasure.Description;
                    GetPurchHeader();
                    if PurchHeader."Language Code" <> '' then begin
                        UnitOfMeasureTranslation.SetRange(Code, "Unit of Measure Code");
                        UnitOfMeasureTranslation.SetRange("Language Code", PurchHeader."Language Code");
                        if UnitOfMeasureTranslation.FindFirst() Then
                            "Unit of Measure" := UnitOfMeasureTranslation.Description;
                    end;
                end;
                if Type = Type::Item Then
                    UpdateItemReference();
                if "Prod. Order No." = '' then begin
                    if (Type = Type::Item) and ("No." <> '') then begin
                        GetItem();
                        "Qty. per Unit of Measure" := UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure Code");
                        "Gross Weight" := Item."Gross Weight" * "Qty. per Unit of Measure";
                        "Net Weight" := Item."Net Weight" * "Qty. per Unit of Measure";
                        "Unit Volume" := Item."Unit Volume" * "Qty. per Unit of Measure";
                        "Units per Parcel" := Round(Item."Units per Parcel" / "Qty. per Unit of Measure", 0.00001);
                        //OnAfterAssignItemUOM(Rec,Item); //DAT001 - Commented
                        if "Qty. per Unit of Measure" > xRec."Qty. per Unit of Measure" Then
                            InitItemAppl();
                        UpdateUOMQtyPerStockQty();
                    end else
                        "Qty. per Unit of Measure" := 1;
                end else
                    "Qty. per Unit of Measure" := 0;

                Validate(Quantity);
            end;
        }
        field(5415; "Quantity (Base)"; Decimal)
        {
            Caption = 'Quantity (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                Validate(Quantity, "Quantity (Base)");
                UpdateDirectUnitCost(FieldNo("Quantity (Base)"));
            end;
        }
        field(5416; "Outstanding Qty. (Base)"; Decimal)
        {
            Caption = 'Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5417; "Qty. to Invoice (Base)"; Decimal)
        {
            Caption = 'Qty. to Invoice (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                Validate("Qty. to Invoice", "Qty. to Invoice (Base)");
            end;
        }
        field(5418; "Qty. to Receive (Base)"; Decimal)
        {
            Caption = 'Qty. to Receive (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                Validate("Qty. to Receive", "Qty. to Receive (Base)");
            end;
        }
        field(5458; "Qty. Rcd. Not Invoiced (Base)"; Decimal)
        {
            Caption = 'Qty. Rcd. Not Invoiced (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5460; "Qty. Received (Base)"; Decimal)
        {
            Caption = 'Qty. Received (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5461; "Qty. Invoiced (Base)"; Decimal)
        {
            Caption = 'Qty. Invoiced (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5495; "Reserved Qty. (Base)"; Decimal)
        {
            CalcFormula = Sum("Reservation Entry"."Quantity (Base)" WHERE("Source Type" = CONST(39),
#pragma warning disable AL0603
                                                                           "Source Subtype" = FIELD("Document Type"),
#pragma warning restore
                                                                           "Source ID" = FIELD("Document No."),
                                                                           "Source Ref. No." = FIELD("Line No."),
                                                                           "Reservation Status" = CONST(Reservation)));
            Caption = 'Reserved Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5600; "FA Posting Date"; Date)
        {
            Caption = 'FA Posting Date';
        }
        field(5601; "FA Posting Type"; Enum "FA Posting Type")
        {
            AccessByPermission = TableData "Fixed Asset" = R;
            Caption = 'FA Posting Type';

            trigger OnValidate()
            begin
                if Type = Type::"Fixed Asset" then begin
                    TestField("Job No.", '');
                    if "FA Posting Type" = "FA Posting Type"::" " Then
                        "FA Posting Type" := "FA Posting Type"::"Acquisition Cost";
                    GetFAPostingGroup();
                end else begin
                    "Depreciation Book Code" := '';
                    "FA Posting Date" := 0D;
                    "Salvage Value" := 0;
                    "Depr. until FA Posting Date" := false;
                    "Depr. Acquisition Cost" := false;
                    "Maintenance Code" := '';
                    "Insurance No." := '';
                    "Budgeted FA No." := '';
                    "Duplicate in Depreciation Book" := '';
                    "Use Duplication List" := false;
                end;
            end;
        }
        field(5602; "Depreciation Book Code"; Code[10])
        {
            Caption = 'Depreciation Book Code';
            TableRelation = "Depreciation Book";

            trigger OnValidate()
            begin
                GetFAPostingGroup();
            end;
        }
        field(5603; "Salvage Value"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Salvage Value';
        }
        field(5605; "Depr. until FA Posting Date"; Boolean)
        {
            AccessByPermission = TableData "Fixed Asset" = R;
            Caption = 'Depr. until FA Posting Date';
        }
        field(5606; "Depr. Acquisition Cost"; Boolean)
        {
            AccessByPermission = TableData "Fixed Asset" = R;
            Caption = 'Depr. Acquisition Cost';
        }
        field(5609; "Maintenance Code"; Code[10])
        {
            Caption = 'Maintenance Code';
            TableRelation = Maintenance;
        }
        field(5610; "Insurance No."; Code[20])
        {
            Caption = 'Insurance No.';
            TableRelation = Insurance;
        }
        field(5611; "Budgeted FA No."; Code[20])
        {
            Caption = 'Budgeted FA No.';
            TableRelation = "Fixed Asset";

            trigger OnValidate()
            var
                FixedAsset: Record "Fixed Asset";
            begin
                if "Budgeted FA No." <> '' then begin
                    FixedAsset.Get("Budgeted FA No.");
                    FixedAsset.TestField("Budgeted Asset", true);
                END;
            end;
        }
        field(5612; "Duplicate in Depreciation Book"; Code[10])
        {
            Caption = 'Duplicate in Depreciation Book';
            TableRelation = "Depreciation Book";

            trigger OnValidate()
            begin
                "Use Duplication List" := false;
            end;
        }
        field(5613; "Use Duplication List"; Boolean)
        {
            AccessByPermission = TableData "Fixed Asset" = R;
            Caption = 'Use Duplication List';

            trigger OnValidate()
            begin
                "Duplicate in Depreciation Book" := '';
            end;
        }
        field(5700; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            Editable = false;
            TableRelation = "Responsibility Center";

            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line - Staging";
            begin
                PurchaseLine.CreateDimFromDefaultDim(Rec.FieldNo("Responsibility Center"));
                // CreateDim(
                //   DATABASE::"Responsibility Center", "Responsibility Center",
                // //   DimMgt.TypeToTableID3(Type), "No.",
                //   TypeToTableID3(Type), "No.",
                //   DATABASE::Job, "Job No.",
                //   DATABASE::"Work Center", "Work Center No.");
            end;
        }
        field(5705; "Cross-Reference No."; Code[20])
        {
            AccessByPermission = TableData "Item Reference" = R;
            Caption = 'Cross-Reference No.';

            trigger OnLookup()
            begin
                CrossReferenceNoLookUp();
            end;

            trigger OnValidate()
            var
                ReturnedCrossRef: Record "Item Reference";
            begin
                GetPurchHeader();
                "Buy-from Vendor No." := PurchHeader."Buy-from Vendor No.";

                ReturnedCrossRef.Init();
                if "Cross-Reference No." <> '' then begin
                    //DistIntegration.ICRLookupPurchaseItem(Rec,ReturnedCrossRef,CurrFieldNo <> 0); //DAT001 - Commented
                    Validate("No.", ReturnedCrossRef."Item No.");
                    SetVendorItemNo();
                    if ReturnedCrossRef."Variant Code" <> '' Then
                        Validate("Variant Code", ReturnedCrossRef."Variant Code");
                    if ReturnedCrossRef."Unit of Measure" <> '' Then
                        Validate("Unit of Measure Code", ReturnedCrossRef."Unit of Measure");
                    UpdateDirectUnitCost(FieldNo("Cross-Reference No."));
                END;

                "Unit of Measure (Cross Ref.)" := ReturnedCrossRef."Unit of Measure";
                "Cross-Reference Type" := ReturnedCrossRef."Reference Type";
                "Cross-Reference Type No." := ReturnedCrossRef."Reference Type No.";
                "Cross-Reference No." := ReturnedCrossRef."Reference No.";

                if ReturnedCrossRef.Description <> '' Then
                    Description := ReturnedCrossRef.Description;

                UpdateICPartner();
            end;
        }
        field(5706; "Unit of Measure (Cross Ref.)"; Code[10])
        {
            Caption = 'Unit of Measure (Cross Ref.)';
            TableRelation = if (Type = CONST(Item)) "Item Unit of Measure".Code WHERE("Item No." = FIELD("No."));
        }
        field(5707; "Cross-Reference Type"; Enum "Item Reference Type")
        {
            Caption = 'Cross-Reference Type';
        }
        field(5708; "Cross-Reference Type No."; Code[30])
        {
            Caption = 'Cross-Reference Type No.';
        }
        field(5709; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";
        }
        field(5710; Nonstock; Boolean)
        {
            AccessByPermission = TableData "Nonstock Item" = R;
            Caption = 'Nonstock';
        }
        field(5711; "Purchasing Code"; Code[10])
        {
            Caption = 'Purchasing Code';
            Editable = false;
            TableRelation = Purchasing;

            trigger OnValidate()
            var
                PurchasingCode: Record Purchasing;
            begin
                if PurchasingCode.Get("Purchasing Code") then begin
                    "Drop Shipment" := PurchasingCode."Drop Shipment";
                    "Special Order" := PurchasingCode."Special Order";
                end else
                    "Drop Shipment" := false;
                Validate("Drop Shipment", "Drop Shipment");
            end;
        }
        field(5712; "Product Group Code"; Code[10])
        {
            Caption = 'Product Group Code';
            ObsoleteReason = 'Product Groups became first level children of Item Categories.';
            ObsoleteState = Pending;
            //Dhaval Dangar
            // TableRelation = "Product Group".Code WHERE("Item Category Code" = FIELD("Item Category Code"));
            // ValidateTableRelation = false;

            TableRelation = "Item Category".Code WHERE(Code = FIELD("Item Category Code"));
            ValidateTableRelation = false;
            //Dhaval Dangar
        }
        field(5713; "Special Order"; Boolean)
        {
            Caption = 'Special Order';

            trigger OnValidate()
            begin
                //DAT001 - Comment start
                /*
                if (xRec."Special Order" <> "Special Order") AND (Quantity <> 0) Then
                  WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec);
                */
                //DAT001 - Comment stp

            end;
        }
        field(5714; "Special Order Sales No."; Code[20])
        {
            AccessByPermission = TableData "Drop Shpt. Post. Buffer" = R;
            Caption = 'Special Order Sales No.';
            TableRelation = if ("Special Order" = CONST(True)) "Sales Header"."No." WHERE("Document Type" = CONST(Order));

            trigger OnValidate()
            begin
                //DAT001 - Comment start
                /*
                if (xRec."Special Order Sales No." <> "Special Order Sales No.") AND (Quantity <> 0) Then
                  WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec);
                */
                //DAT001 - Comment stop

            end;
        }
        field(5715; "Special Order Sales Line No."; Integer)
        {
            AccessByPermission = TableData "Drop Shpt. Post. Buffer" = R;
            Caption = 'Special Order Sales Line No.';
            TableRelation = if ("Special Order" = CONST(True)) "Sales Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                                                         "Document No." = FIELD("Special Order Sales No."));

            trigger OnValidate()
            begin
                //DAT001 - Comment start
                /*
                if (xRec."Special Order Sales Line No." <> "Special Order Sales Line No.") AND (Quantity <> 0) Then
                  WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec);
                */
                //DAT001 - Comment stop

            end;
        }
        field(5750; "Whse. Outstanding Qty. (Base)"; Decimal)
        {
            AccessByPermission = TableData Location = R;
            BlankZero = true;
            CalcFormula = Sum("Warehouse Receipt Line"."Qty. Outstanding (Base)" WHERE("Source Type" = CONST(39),
#pragma warning disable AL0603
                                                                                        "Source Subtype" = FIELD("Document Type"),
#pragma warning restore
                                                                                        "Source No." = FIELD("Document No."),
                                                                                        "Source Line No." = FIELD("Line No.")));
            Caption = 'Whse. Outstanding Qty. (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5752; "Completely Received"; Boolean)
        {
            Caption = 'Completely Received';
            Editable = false;
        }
        field(5790; "Requested Receipt Date"; Date)
        {
            AccessByPermission = TableData "Order Promising Line" = R;
            Caption = 'Requested Receipt Date';

            trigger OnValidate()
            var
                CustomCalendarChange: array[2] of Record "Customized Calendar Change";
            begin
                TestStatusOpen();
                if (CurrFieldNo <> 0) and
                   ("Promised Receipt Date" <> 0D)
                Then
                    error(
                      Text023Err,
                      FieldCaption("Requested Receipt Date"),
                      FieldCaption("Promised Receipt Date"));

                if "Requested Receipt Date" <> 0D then begin
                    // Validate("Order Date",
                    //   CalendarMgmt.CalcDateBOC2(AdjustDateFormula("Lead Time Calculation"), "Requested Receipt Date",
                    //     CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '',
                    //     CalChange."Source Type"::Location, "Location Code", '', TRUE))
                    CustomCalendarChange[1].SetSource(CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '', '');
                    CustomCalendarChange[2].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                    Validate("Order Date", CalendarMgmt.CalcDateBOC2(AdjustDateFormula("Lead Time Calculation"), "Requested Receipt Date", CustomCalendarChange, true));
                end else
                    if "Requested Receipt Date" <> xRec."Requested Receipt Date" Then
                        GetUpdateBasicDates();
            end;

        }
        field(5791; "Promised Receipt Date"; Date)
        {
            AccessByPermission = TableData "Order Promising Line" = R;
            Caption = 'Promised Receipt Date';

            trigger OnValidate()
            begin
                if CurrFieldNo <> 0 Then
                    if "Promised Receipt Date" <> 0D Then
                        Validate("Planned Receipt Date", "Promised Receipt Date")
                    else
                        Validate("Requested Receipt Date")
                else
                    Validate("Planned Receipt Date", "Promised Receipt Date");
            end;
        }
        field(5792; "Lead Time Calculation"; DateFormula)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Lead Time Calculation';

            trigger OnValidate()
            begin
                TestStatusOpen();
                LeadTimeMgt.CheckLeadTimeIsNotNegative("Lead Time Calculation");

                if "Requested Receipt Date" <> 0D Then
                    Validate("Planned Receipt Date")
                else
                    GetUpdateBasicDates();
            end;
        }
        field(5793; "Inbound Whse. Handling Time"; DateFormula)
        {
            AccessByPermission = TableData Location = R;
            Caption = 'Inbound Whse. Handling Time';

            trigger OnValidate()
            begin
                TestStatusOpen();
                if ("Promised Receipt Date" <> 0D) or
                   ("Requested Receipt Date" <> 0D)
                Then
                    Validate("Planned Receipt Date")
                else
                    Validate("Expected Receipt Date");
            end;
        }
        field(5794; "Planned Receipt Date"; Date)
        {
            AccessByPermission = TableData "Order Promising Line" = R;
            Caption = 'Planned Receipt Date';

            trigger OnValidate()
            var
                CustomCalendarChange: array[2] of Record "Customized Calendar Change";
            begin
                TestStatusOpen();
                if "Promised Receipt Date" <> 0D then begin
                    if "Planned Receipt Date" <> 0D then begin
                        // "Expected Receipt Date" :=
                        //   CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date",
                        //     CalChange."Source Type"::Location, "Location Code", '',
                        //     CalChange."Source Type"::Location, "Location Code", '', FALSE)
                        CustomCalendarChange[1].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                        "Expected Receipt Date" :=
                          CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date", CustomCalendarChange, false)
                    end else
                        "Expected Receipt Date" := "Planned Receipt Date";
                end else
                    if "Planned Receipt Date" <> 0D then begin
                        // "Order Date" :=
                        //   CalendarMgmt.CalcDateBOC2(AdjustDateFormula("Lead Time Calculation"), "Planned Receipt Date",
                        //     CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '',
                        //     CalChange."Source Type"::Location, "Location Code", '', TRUE);
                        CustomCalendarChange[1].SetSource(CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '', '');
                        CustomCalendarChange[2].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                        "Order Date" := CalendarMgmt.CalcDateBOC2(AdjustDateFormula("Lead Time Calculation"), "Planned Receipt Date", CustomCalendarChange, true);


                        // "Expected Receipt Date" :=
                        //   CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date",
                        //     CalChange."Source Type"::Location, "Location Code", '',
                        //     CalChange."Source Type"::Location, "Location Code", '', FALSE)
                        CustomCalendarChange[1].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                        "Expected Receipt Date" := CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date", CustomCalendarChange, false)

                    end else
                        GetUpdateBasicDates();

                //DAT001 - Comment start
                /*
                if NOT TrackingBlocked Then
                  CheckDateConflict.PurchLineCheck(Rec,CurrFieldNo <> 0);
                */
                //DAT001 - Comment stop

            end;
        }
        field(5795; "Order Date"; Date)
        {
            AccessByPermission = TableData "Purch. Rcpt. Header" = R;
            Caption = 'Order Date';

            trigger OnValidate()
            var
                CustomCalendarChange: array[2] of Record "Customized Calendar Change";
            begin
                TestStatusOpen();
                if (CurrFieldNo <> 0) and
                   ("Document Type" = "Document Type"::Order) and
                   ("Order Date" < WorkDate()) and
                   ("Order Date" <> 0D)
                Then
                    Message(
                      Text018Msg,
                      FieldCaption("Order Date"), "Order Date", WorkDate());

                if "Order Date" <> 0D then begin
                    // "Planned Receipt Date" :=
                    //   CalendarMgmt.CalcDateBOC(AdjustDateFormula("Lead Time Calculation"), "Order Date",
                    //     CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '',
                    //     CalChange."Source Type"::Location, "Location Code", '', TRUE);
                    CustomCalendarChange[1].SetSource(CalChange."Source Type"::Vendor, "Buy-from Vendor No.", '', '');
                    CustomCalendarChange[2].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                    "Planned Receipt Date" := CalendarMgmt.CalcDateBOC(AdjustDateFormula("Lead Time Calculation"), "Order Date", CustomCalendarChange, true);
                end;


                if "Planned Receipt Date" <> 0D then begin
                    // "Expected Receipt Date" :=
                    //   CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date",
                    //     CalChange."Source Type"::Location, "Location Code", '',
                    //     CalChange."Source Type"::Location, "Location Code", '', FALSE)
                    CustomCalendarChange[1].SetSource(CalChange."Source Type"::Location, "Location Code", '', '');
                    "Expected Receipt Date" :=
                      CalendarMgmt.CalcDateBOC(InternalLeadTimeDays("Planned Receipt Date"), "Planned Receipt Date", CustomCalendarChange, false)
                end else
                    "Expected Receipt Date" := "Planned Receipt Date";

                //DAT001 - Comment start
                /*
                if NOT TrackingBlocked Then
                  CheckDateConflict.PurchLineCheck(Rec,CurrFieldNo <> 0);
                */
                //DAT001 - Comment stop

            end;
        }
        field(5800; "Allow Item Charge Assignment"; Boolean)
        {
            AccessByPermission = TableData "Item Charge" = R;
            Caption = 'Allow Item Charge Assignment';
            InitValue = true;

            trigger OnValidate()
            begin
                CheckItemChargeAssgnt();
            end;
        }
        field(5801; "Qty. to Assign"; Decimal)
        {
            CalcFormula = Sum("Item Charge Assignment (Purch)"."Qty. to Assign" WHERE("Document Type" = FIELD("Document Type"),
                                                                                       "Document No." = FIELD("Document No."),
                                                                                       "Document Line No." = FIELD("Line No.")));
            Caption = 'Qty. to Assign';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5802; "Qty. Assigned"; Decimal)
        {
            CalcFormula = Sum("Item Charge Assignment (Purch)"."Qty. Assigned" WHERE("Document Type" = FIELD("Document Type"),
                                                                                      "Document No." = FIELD("Document No."),
                                                                                      "Document Line No." = FIELD("Line No.")));
            Caption = 'Qty. Assigned';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
        }
        field(5803; "Return Qty. to Ship"; Decimal)
        {
            AccessByPermission = TableData "Return Shipment Header" = R;
            Caption = 'Return Qty. to Ship';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                if (CurrFieldNo <> 0) and
                   (Type = Type::Item) and
                   ("Return Qty. to Ship" <> 0) and
                   (not "Drop Shipment")
                Then
                    CheckWarehouse();

                if "Return Qty. to Ship" = Quantity - "Return Qty. Shipped" Then
                    InitQtyToShip()
                else begin
                    "Return Qty. to Ship (Base)" := CalcBaseQty("Return Qty. to Ship");
                    InitQtyToInvoice();
                end;
                if ("Return Qty. to Ship" * Quantity < 0) or
                   (Abs("Return Qty. to Ship") > Abs("Outstanding Quantity")) or
                   (Quantity * "Outstanding Quantity" < 0)
                Then
                    error(
                      Text020Err,
                      "Outstanding Quantity");
                if ("Return Qty. to Ship (Base)" * "Quantity (Base)" < 0) or
                   (Abs("Return Qty. to Ship (Base)") > Abs("Outstanding Qty. (Base)")) or
                   ("Quantity (Base)" * "Outstanding Qty. (Base)" < 0)
                Then
                    error(
                      Text021Err,
                      "Outstanding Qty. (Base)");

                if (CurrFieldNo <> 0) and (Type = Type::Item) and ("Return Qty. to Ship" > 0) Then
                    CheckApplToItemLedgEntry();
            end;
        }
        field(5804; "Return Qty. to Ship (Base)"; Decimal)
        {
            Caption = 'Return Qty. to Ship (Base)';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                TestField("Qty. per Unit of Measure", 1);
                Validate("Return Qty. to Ship", "Return Qty. to Ship (Base)");
            end;
        }
        field(5805; "Return Qty. Shipped Not Invd."; Decimal)
        {
            Caption = 'Return Qty. Shipped Not Invd.';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5806; "Ret. Qty. Shpd Not Invd.(Base)"; Decimal)
        {
            Caption = 'Ret. Qty. Shpd Not Invd.(Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5807; "Return Shpd. Not Invd."; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Return Shpd. Not Invd.';
            Editable = false;

            trigger OnValidate()
            var
                Currency2: Record Currency;
            begin
                GetPurchHeader();
                Currency2.InitRoundingPrecision();
                if PurchHeader."Currency Code" <> '' Then
                    "Return Shpd. Not Invd. (LCY)" :=
                      Round(
                        CurrExchRate.ExchangeAmtFCYToLCY(
                          GetDate, "Currency Code",
                          "Return Shpd. Not Invd.", PurchHeader."Currency Factor"),
                        Currency2."Amount Rounding Precision")
                ELSE
                    "Return Shpd. Not Invd. (LCY)" :=
                      Round("Return Shpd. Not Invd.", Currency2."Amount Rounding Precision");
            end;
        }
        field(5808; "Return Shpd. Not Invd. (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Return Shpd. Not Invd. (LCY)';
            Editable = false;
        }
        field(5809; "Return Qty. Shipped"; Decimal)
        {
            AccessByPermission = TableData "Return Shipment Header" = R;
            Caption = 'Return Qty. Shipped';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(5810; "Return Qty. Shipped (Base)"; Decimal)
        {
            Caption = 'Return Qty. Shipped (Base)';
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(6600; "Return Shipment No."; Code[20])
        {
            Caption = 'Return Shipment No.';
            Editable = false;
        }
        field(6601; "Return Shipment Line No."; Integer)
        {
            Caption = 'Return Shipment Line No.';
            Editable = false;
        }
        field(6608; "Return Reason Code"; Code[10])
        {
            Caption = 'Return Reason Code';
            TableRelation = "Return Reason";

            trigger OnValidate()
            begin
                ValidateReturnReasonCode(FieldNo("Return Reason Code"));
            end;
        }
        field(6609; Subtype; Enum Subtype)
        {
            Caption = 'Subtype';
        }
        field(50000; "Reverse VAT Percentage"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50001; "Base Percentage"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50002; "VAT Calculation Based"; Enum "VAT Calculation Based Type")
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50003; "Staging Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50004; "Fixed Amount VAT"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50005; "Customised VAT %"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50006; "Customised Tax Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50007; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50008; Invoiced; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50009; "Invoiced Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';

            trigger OnValidate()
            begin
                Validate("Amt. Deferred Not Invoiced", ("Line Amount" - "Invoiced Amount"));
            end;
        }
        field(50010; "Stag Entry_ID"; Integer)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50011; "Booking Reference Filter"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(50012; "Check In Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50013; "Check Out Date"; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'DAT001';
        }
        field(50014; "Amt. Deferred Not Invoiced"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'BEGNIYAZ';
        }
        field(50019; BookingRef_ID; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(50020; TRX_Date; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'BEGNIYAZ';
        }
        field(50021; SRVDTFRM; Date)
        {
            DataClassification = ToBeClassified;
            Description = 'BEGNIYAZ';
        }
        field(50022; "Voucher No Filter"; Code[20])
        {
            DataClassification = ToBeClassified;
            Description = 'BEGNIYAZ';
        }
        field(50023; "Agent Reference"; Text[50])
        {
            DataClassification = ToBeClassified;
            Description = 'BEGNIYAZ';
        }
        field(50024; CostLink; Decimal)
        {
            CalcFormula = Sum("Purch. Inv. Line".Amount WHERE("Booking ID Filter" = FIELD(BookingRef_ID),
                                                               "Voucher No Filter" = FIELD("Voucher No Filter")));
            FieldClass = FlowField;
        }
        field(50025; VATLink; Decimal)
        {
            CalcFormula = Sum("Purch. Inv. Line"."Amount Including VAT" WHERE("Booking ID Filter" = FIELD(BookingRef_ID),
                                                                               "Voucher No Filter" = FIELD("Voucher No Filter")));
            FieldClass = FlowField;
        }
        field(50026; CostLinkCR; Decimal)
        {
            CalcFormula = Sum("Purch. Cr. Memo Line".Amount WHERE("Booking ID Filter" = FIELD(BookingRef_ID),
                                                                   "Voucher No Filter" = FIELD("Voucher No Filter")));
            FieldClass = FlowField;
        }
        field(50027; VATLinkCR; Decimal)
        {
            CalcFormula = Sum("Purch. Cr. Memo Line"."Amount Including VAT" WHERE("Booking ID Filter" = FIELD(BookingRef_ID),
                                                                                   "Voucher No Filter" = FIELD("Voucher No Filter")));
            FieldClass = FlowField;
        }
        field(50028; "Total Tax Deferred"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = '//BEGSuba';
        }
        field(50029; "Invoice Tax Deferred"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = '//BEGSuba';
        }
        field(50102; "From Template"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Pradeep@BEG/24.12.2020';
        }
        field(99000750; "Routing No."; Code[20])
        {
            Caption = 'Routing No.';
            TableRelation = "Routing Header";
        }
        field(99000751; "Operation No."; Code[10])
        {
            Caption = 'Operation No.';
            Editable = false;
            TableRelation = "Prod. Order Routing Line"."Operation No." WHERE(Status = CONST(Released),
                                                                              "Prod. Order No." = FIELD("Prod. Order No."),
                                                                              "Routing No." = FIELD("Routing No."));

            trigger OnValidate()
            var
                ProdOrderRtngLine: Record "Prod. Order Routing Line";
            begin
                if "Operation No." = '' Then
                    exit;

                TestField(Type, Type::Item);
                TestField("Prod. Order No.");
                TestField("Routing No.");

                ProdOrderRtngLine.Get(
                  ProdOrderRtngLine.Status::Released,
                  "Prod. Order No.",
                  "Routing Reference No.",
                  "Routing No.",
                  "Operation No.");

                ProdOrderRtngLine.TestField(
                  Type,
                  ProdOrderRtngLine.Type::"Work Center");

                "Expected Receipt Date" := ProdOrderRtngLine."Ending Date";
                Validate("Work Center No.", ProdOrderRtngLine."No.");
                Validate("Direct Unit Cost", ProdOrderRtngLine."Direct Unit Cost");
            end;
        }
        field(99000752; "Work Center No."; Code[20])
        {
            Caption = 'Work Center No.';
            Editable = false;
            TableRelation = "Work Center";

            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line - Staging";
            begin
                if Type = Type::"Charge (Item)" Then
                    TestField("Work Center No.", '');
                if "Work Center No." = '' Then
                    EXIT;

                WorkCenter.Get("Work Center No.");
                "Gen. Prod. Posting Group" := WorkCenter."Gen. Prod. Posting Group";
                "VAT Prod. Posting Group" := '';
                if GenProdPostingGrp.ValidateVatProdPostingGroup(GenProdPostingGrp, "Gen. Prod. Posting Group") Then
                    "VAT Prod. Posting Group" := GenProdPostingGrp."Def. VAT Prod. Posting Group";
                Validate("VAT Prod. Posting Group");

                "Overhead Rate" := WorkCenter."Overhead Rate";
                Validate("Indirect Cost %", WorkCenter."Indirect Cost %");

                PurchaseLine.CreateDimFromDefaultDim(Rec.FieldNo("Work Center No."));

                // CreateDim(
                //   DATABASE::"Work Center", "Work Center No.",
                // //   DimMgt.TypeToTableID3(Type), "No.",
                //   TypeToTableID3(Type), "No.",
                //   DATABASE::Job, "Job No.",
                //   DATABASE::"Responsibility Center", "Responsibility Center");
            end;
        }
        field(99000753; Finished; Boolean)
        {
            Caption = 'Finished';
        }
        field(99000754; "Prod. Order Line No."; Integer)
        {
            Caption = 'Prod. Order Line No.';
            Editable = false;
            TableRelation = "Prod. Order Line"."Line No." WHERE(Status = FILTER(Released ..),
                                                                 "Prod. Order No." = FIELD("Prod. Order No."));
        }
        field(99000755; "Overhead Rate"; Decimal)
        {
            Caption = 'Overhead Rate';
            DecimalPlaces = 0 : 5;

            trigger OnValidate()
            begin
                Validate("Indirect Cost %");
            end;
        }
        field(99000756; "MPS Order"; Boolean)
        {
            Caption = 'MPS Order';
        }
        field(99000757; "Planning Flexibility"; Enum "Reservation Planning Flexibility")
        {
            Caption = 'Planning Flexibility';

            trigger OnValidate()
            begin
                //DAT001 - Comment start
                /*
                if "Planning Flexibility" <> xRec."Planning Flexibility" Then
                  ReservePurchLine.UpdatePlanningFlexibility(Rec);
                */
                //DAT001 - Comment stop

            end;
        }
        field(99000758; "Safety Lead Time"; DateFormula)
        {
            Caption = 'Safety Lead Time';

            trigger OnValidate()
            begin
                Validate("Inbound Whse. Handling Time");
            end;
        }
        field(99000759; "Routing Reference No."; Integer)
        {
            Caption = 'Routing Reference No.';
        }
        // DD_24_07_2025
        field(50149; "Travel Box"; Boolean)
        {
            Caption = 'Travel Box';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50150; "Techno Heaven"; Boolean)
        {
            Caption = 'Techno Heaven';
            DataClassification = CustomerContent;
            Editable = false;
        }
        // DD_24_07_2025
        field(50151; Reversed; Boolean)
        {
            Caption = 'Reversed';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = Amount, "Amount Including VAT";
        }
        key(Key2; "Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date")
        {
            SumIndexFields = "Outstanding Qty. (Base)";
        }
        key(Key3; "Document Type", "Pay-to Vendor No.", "Currency Code")
        {
            MaintainSifTIndex = false;
            SumIndexFields = "Outstanding Amount", "Amt. Rcd. Not Invoiced", "Outstanding Amount (LCY)", "Amt. Rcd. Not Invoiced (LCY)";
        }
        key(Key4; "Document Type", "Blanket Order No.", "Blanket Order Line No.")
        {
        }
        key(Key5; "Document Type", Type, "Prod. Order No.", "Prod. Order Line No.", "Routing No.", "Operation No.")
        {
        }
        key(Key6; "Document Type", "Receipt No.", "Receipt Line No.")
        {
        }
        key(Key7; Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Expected Receipt Date")
        {
            MaintainSQLIndex = false;
        }
        key(Key8; "Document Type", "Buy-from Vendor No.")
        {
        }
        key(Key9; "Document Type", "Job No.", "Job Task No.")
        {
            SumIndexFields = "Outstanding Amt. Ex. VAT (LCY)", "A. Rcd. Not Inv. Ex. VAT (LCY)";
        }
        key(Key10; BookingRef_ID)
        {
        }
        key(Key11; BookingRef_ID, "Voucher No Filter")
        {
        }
        key(Key12; "Voucher No Filter")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PurchCommentLine: Record "Purch. Comment Line";
        SalesOrderLine: Record "Sales Line";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
    begin
        Clear(PurchaseHeaderStaging);
        if PurchaseHeaderStaging.Get("Document Type", "Document No.") Then
            if PurchaseHeaderStaging.Posted Then
                // error('This document is posted sucessfully. You can not Delete ');
                TestStatusOpen();
        if not StatusCheckSuspended and (PurchHeader.Status = PurchHeader.Status::Released) and
           (Type in [Type::"G/L Account", Type::"Charge (Item)"])
        Then
            Validate(Quantity, 0);

        if (Quantity <> 0) and ItemExists("No.") then begin
            //ReservePurchLine.DeleteLine(Rec); //DAT001 - Commented
            if "Receipt No." = '' Then
                TestField("Qty. Rcd. Not Invoiced", 0);
            if "Return Shipment No." = '' Then
                TestField("Return Qty. Shipped Not Invd.", 0);

            CalcFields("Reserved Qty. (Base)");
            TestField("Reserved Qty. (Base)", 0);
            //WhseValidateSourceLine.PurchaseLineDelete(Rec); //DAT001 - Commented
        end;

        if ("Document Type" = "Document Type"::Order) and (Quantity <> "Quantity Invoiced") Then
            TestField("Prepmt. Amt. Inv.", "Prepmt Amt Deducted");

        if "Sales Order Line No." <> 0 then begin
            LockTable();
            SalesOrderLine.LockTable();
            SalesOrderLine.Get(SalesOrderLine."Document Type"::Order, "Sales Order No.", "Sales Order Line No.");
            SalesOrderLine."Purchase Order No." := '';
            SalesOrderLine."Purch. Order Line No." := 0;
            SalesOrderLine.Modify();
        END;

        if ("Special Order Sales Line No." <> 0) and ("Quantity Invoiced" = 0) then begin
            LockTable();
            SalesOrderLine.LockTable();
            if SalesOrderLine.Get(
                 SalesOrderLine."Document Type"::Order, "Special Order Sales No.", "Special Order Sales Line No.")
            then begin
                SalesOrderLine."Special Order Purchase No." := '';
                SalesOrderLine."Special Order Purch. Line No." := 0;
                SalesOrderLine.Modify();
            end;
        end;

        //NonstockItemMgt.DelNonStockPurch(Rec); //DAT001 - Commented

        if "Document Type" = "Document Type"::"Blanket Order" then begin
            PurchLine2.Reset();
            PurchLine2.SetCurrentKey("Document Type", "Blanket Order No.", "Blanket Order Line No.");
            PurchLine2.SetRange("Blanket Order No.", "Document No.");
            PurchLine2.SetRange("Blanket Order Line No.", "Line No.");
            if PurchLine2.FindFirst() Then
                PurchLine2.TestField("Blanket Order Line No.", 0);
        end;

        if Type = Type::Item Then
            DeleteItemChargeAssgnt("Document Type", "Document No.", "Line No.");

        if Type = Type::"Charge (Item)" Then
            DeleteChargeChargeAssgnt("Document Type", "Document No.", "Line No.");

        if "Line No." <> 0 then begin
            PurchLine2.Reset();
            PurchLine2.SetRange("Document Type", "Document Type");
            PurchLine2.SetRange("Document No.", "Document No.");
            PurchLine2.SetRange("Attached to Line No.", "Line No.");
            PurchLine2.SetFilter("Line No.", '<>%1', "Line No.");
            PurchLine2.DeleteAll(true);
        end;

        PurchCommentLine.SetRange("Document Type", "Document Type");
        PurchCommentLine.SetRange("No.", "Document No.");
        PurchCommentLine.SetRange("Document Line No.", "Line No.");
        if not PurchCommentLine.IsEmpty Then
            PurchCommentLine.DeleteAll();
        /*
        if ("Line No." <> 0) AND ("Attached to Line No." = 0) then begin
          PurchLine2.COPY(Rec);
          PurchLine2.SetRange("Document No.",PurchLine2."Document No.");
          PurchLine2.SetRange("Document Type",PurchLine2."Document Type");
          if PurchLine2.FIND('<>') then begin
            PurchLine2.Validate("Recalculate Invoice Disc.",TRUE);
            PurchLine2.MODifY;
          END;
        END;
        */
        if "Deferral Code" <> '' Then
            DeferralUtilities.DeferralCodeOnDelete(
              GetPurchDeferralDocType(), '', '',
              "Document Type".AsInteger(), "Document No.", "Line No.");

    end;

    trigger OnInsert()
    begin
        TestStatusOpen();
        //DAT001 - Comment start
        /*
        if Quantity <> 0 then begin
          OnBeforeVerifyReservedQty(Rec,xRec,0);
          ReservePurchLine.VerifyQuantity(Rec,xRec);
        END;
        */
        //DAT001 - Comment stop
        LockTable();
        PurchHeader."No." := '';
        if ("Deferral Code" <> '') and (GetDeferralAmount() <> 0) Then
            UpdateDeferralAmounts();

    end;

    trigger OnModify()
    var
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
    begin
        Clear(PurchaseHeaderStaging);
        if PurchaseHeaderStaging.Get("Document Type", "Document No.") Then
            if PurchaseHeaderStaging.Posted Then
                //  error('This document is posted sucessfully. You can not edit ');
                if ("Document Type" = "Document Type"::"Blanket Order") and
           ((Type <> xRec.Type) or ("No." <> xRec."No."))
        then begin
                    PurchLine2.Reset();
                    PurchLine2.SetCurrentKey("Document Type", "Blanket Order No.", "Blanket Order Line No.");
                    PurchLine2.SetRange("Blanket Order No.", "Document No.");
                    PurchLine2.SetRange("Blanket Order Line No.", "Line No.");
                    if PurchLine2.FindSet() Then
                        repeat
                            PurchLine2.TestField(Type, Type);
                            PurchLine2.TestField("No.", "No.");
                        until PurchLine2.Next() = 0;
                end;
        //DAT001 - Comment start
        /*
        if ((Quantity <> 0) OR (xRec.Quantity <> 0)) AND ItemExists(xRec."No.") Then
          ReservePurchLine.VerifyChange(Rec,xRec);
        */
        //DAT001 - Comment stop

    end;

    trigger OnRename()
    begin
        error(Text000Err, TableCaption);
    end;

    var
        PurchHeader: Record "Purchase Header - Staging";
        PurchLine2: Record "Purchase Line - Staging";
        GLAcc: Record "G/L Account";
        Item: Record Item;
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        VATPostingSetup: Record "VAT Posting Setup";
        GenBusPostingGrp: Record "Gen. Business Posting Group";
        GenProdPostingGrp: Record "Gen. Product Posting Group";
        UnitOfMeasure: Record "Unit of Measure";
        ItemCharge: Record "Item Charge";
        SKU: Record "Stockkeeping Unit";
        WorkCenter: Record "Work Center";
        InvtSetup: Record "Inventory Setup";
        Location: Record Location;
        GLSetup: Record "General Ledger Setup";
        CalChange: Record "Customized Calendar Change";
        TempJobJnlLine: Record "Job Journal Line" temporary;
        PurchSetup: Record "Purchases & Payables Setup";
        SalesTaxCalculate: Codeunit "Sales Tax Calculate";
        ReservEngineMgt: Codeunit "Reservation Management";
        ReservePurchLine: Codeunit "Purch. Line-Reserve";
        UOMMgt: Codeunit "Unit of Measure Management";
        AddOnIntegrMgt: Codeunit AddOnIntegrManagement;
        DimMgt: Codeunit DimensionManagement;
        DistIntegration: Codeunit "Dist. Integration";
        NonstockItemMgt: Codeunit "Catalog Item Management";
        WhseValidateSourceLine: Codeunit "Whse. Validate Source Line";
        LeadTimeMgt: Codeunit "Lead-Time Management";
        // PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
        PurchPriceCalcMgt: Codeunit "Price Calculation - V16";
        CalendarMgmt: Codeunit "Calendar Management";
        CheckDateConflict: Codeunit "Reservation-Check Date Confl.";
        DeferralUtilities: Codeunit "Deferral Utilities";
        PostingSetupMgt: Codeunit PostingSetupManagement;
        NonDeductibleVAT: Codeunit "Non-Deductible VAT";

        TrackingBlocked: Boolean;
        StatusCheckSuspended: Boolean;
        GLSetupRead: Boolean;
        PurchSetupRead: Boolean;
        PrePaymentLineAmountEntered: Boolean;
        UnitCostCurrency: Decimal;
        UpdateFromVAT: Boolean;
        Text000Err: Label 'You cannot rename a %1.', Comment = '%1 = TABLECAPTION';
        Text001Err: Label 'You cannot change %1 because the order line is associated with sales order %2.', Comment = '%1 = FieldCaption("Bin Code"); %2="Sales Order No."';
        Text002Err: Label 'Prices including VAT cannot be calculated when %1 is %2.', Comment = '%1 = VATPostingSetup.FieldCaption("VAT Calculation Type"); %2 = VATPostingSetup."VAT Calculation Type"';
        Text003Err: Label 'You cannot purchase resources.';
        Text004Err: Label 'must not be less than %1', Comment = '%1 = FieldCaption("Return Qty. Shipped")';
        Text006Err: Label 'You cannot invoice more than %1 units.', Comment = '%1 = MaxQtyToInvoice';
        Text007Err: Label 'You cannot invoice more than %1 base units.', Comment = '%1 = MaxQtyToInvoiceBase';
        Text008Err: Label 'You cannot receive more than %1 units.', Comment = '%1 = "Outstanding Quantity"';
        Text009Err: Label 'You cannot receive more than %1 base units.', Comment = '%1 = "Outstanding Qty. (Base)"';
        Text010Err: Label 'You cannot change %1 when %2 is %3.', Comment = '%1 = FieldCaption("Unit Cost (LCY)"); %2 = Item.FieldCaption("Costing Method"); %3 = Item."Costing Method"';
        Text011Err: Label ' must be 0 when %1 is %2', Comment = '%1 = FieldCaption(Quantity); %2 = Quantity';
        Text012Err: Label 'must not be specified when %1 = %2', Comment = '%1 = FieldCaption(Type); %2 =  Type';
        Text016Err: Label '%1 is required for %2 = %3.', Comment = '%1 = DialogText; %2 = FieldCaption("Line No."); %3 = "Line No."';
        Text017Msg: Label '\The entered information may be disregarded by warehouse operations.';
        Text018Msg: Label '%1 %2 is earlier than the work date %3.', Comment = '%1 = FieldCaption("Order Date"); %2 = "Order Date"; %3 = WORKDATE';
        Text020Err: Label 'You cannot return more than %1 units.', Comment = '%1 = "Outstanding Quantity"';
        Text021Err: Label 'You cannot return more than %1 base units.', Comment = '%1 = "Outstanding Qty. (Base)"';
        Text022Err: Label 'You cannot change %1, if item charge is already posted.', Comment = '%1 = FieldCaption(Quantity)';
        Text023Err: Label 'You cannot change the %1 when the %2 has been filled in.', Comment = '%1 = FieldCaption("Requested Receipt Date"); %2 = FieldCaption("Promised Receipt Date")';
        Text029Err: Label 'must be positive.';
        Text030Err: Label 'must be negative.';
        Text031Err: Label 'You cannot define item tracking on this line because it is linked to production order %1.', comment = '%1 = "Prod. Order No."';
        Text032Err: Label '%1 must not be greater than the sum of %2 and %3.', Comment = '%1=FieldCaption("Quantity Invoiced"); %2=FieldCaption("Qty. Assigned"); %3=FieldCaption("Qty. to Assign")';
        Text033Lbl: Label 'Warehouse ';
        Text034Lbl: Label 'Inventory ';
        Text035Err: Label '%1 units for %2 %3 have already been returned or transferred. Therefore, only %4 units can be returned.', Comment = '%1=ReturnedQty; %2=ItemLedgEntry.FieldCaption("Document No.");%3=ItemLedgEntry."Document No."; %4=RemainingtobeReturnedQty';
        Text037Err: Label 'cannot be %1.', Comment = '%1="Prepmt. Amt. Inv."';
        Text038Err: Label 'cannot be less than %1.', Comment = '%1= "Prepmt. Amt. Inv."';
        Text039Err: Label 'cannot be more than %1.', Comment = '%1="Qty. to Invoice" * "Direct Unit Cost"';
        Text040Err: Label 'You must use form %1 to enter %2, if item tracking is used.', Comment = '%1=ItemTrackingLines.CAPTION; %2=FieldCaption("Appl.-to Item Entry")';
        ItemChargeAssignmentErr: Label 'You can only assign Item Charges for Line Types of Charge (Item).';
        Text99000000Err: Label 'You cannot change %1 when the purchase order is associated to a production order.', Comment = '%1 = FieldCaption("Unit Cost (LCY)")';
        Text042Err: Label 'You cannot return more than the %1 units that you have received for %2 %3.', Comment = '%1 = ItemLedgEntry.Quantity; %2=ItemLedgEntry.FieldCaption("Document No.");%3=ItemLedgEntry."Document No."';
        Text043Err: Label 'must be positive when %1 is not 0.', Comment = '%1 = FieldCaption("Prepayment %")';
        Text044Err: Label 'You cannot change %1 because this purchase order is associated with %2 %3.', Comment = '%1=FieldCaption(Type);F %2=IELDCAPTION("Prod. Order No."); %3 ="Prod. Order No."';
        Text046Lbl: Label '%3 will not update %1 when changing %2 because a prepayment invoice has been posted. Do you want to continue?', Comment = '%1=FieldCaption("Direct Unit Cost"); %2=FieldCaption("Location Code"); %3=PRODUCTNAME.FULL';
        Text047Err: Label '%1 can only be set when %2 is set.', Comment = '%1=FieldCaption("Job Remaining Qty."); %2=FieldCaption("Job Planning Line No.")';
        Text048Err: Label '%1 cannot be changed when %2 is set.', Comment = '%1=FieldCaption("Job Line Type"); %2=FieldCaption("Job Planning Line No.")';
        Text049Lbl: Label 'You have changed one or more dimensions on the %1, which is already shipped. When you post the line with the changed dimension to General Ledger, amounts on the Inventory Interim account will be out of balance when reported per dimension.\\Do you want to keep the changed dimension?', comment = '%1 = TABLECAPTION';
        Text050Err: Label 'Cancelled.';
        Text051Err: Label 'must have the same sign as the receipt';
        Text052Err: Label 'The quantity that you are trying to invoice is greater than the quantity in receipt %1.', Comment = '%1=PurchRcptLine."Document No."';
        Text053Err: Label 'must have the same sign as the return shipment';
        Text054Err: Label 'The quantity that you are trying to invoice is greater than the quantity in return shipment %1.', Comment = '%1=ReturnShptLine."Document No."';
        AnotherItemWithSameDescrQst: Label 'Item No. %1 also has the description "%2".\Do you want to change the current item no. to %1?', Comment = '%1=Item no., %2=item description';
        AnotherChargeItemWithSameDescQst: Label 'Item charge No. %1 also has the description "%2".\Do you want to change the current item charge no. to %1?', Comment = '%1=Item charge no., %2=item charge description';
        CannotFindDescErr: Label 'Cannot find %1 with Description %2.\\Make sure to use the correct type.', Comment = '%1 = Type caption %2 = Description';
        CommentLbl: Label 'Comment';
        LineDiscountPctErr: Label 'The value in the Line Discount % field must be between 0 and 100.';

    procedure InitOutstanding()
    begin
        if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then begin
            "Outstanding Quantity" := Quantity - "Return Qty. Shipped";
            "Outstanding Qty. (Base)" := "Quantity (Base)" - "Return Qty. Shipped (Base)";
            "Return Qty. Shipped Not Invd." := "Return Qty. Shipped" - "Quantity Invoiced";
            "Ret. Qty. Shpd Not Invd.(Base)" := "Return Qty. Shipped (Base)" - "Qty. Invoiced (Base)";
        end else begin
            "Outstanding Quantity" := Quantity - "Quantity Received";
            "Outstanding Qty. (Base)" := "Quantity (Base)" - "Qty. Received (Base)";
            "Qty. Rcd. Not Invoiced" := "Quantity Received" - "Quantity Invoiced";
            "Qty. Rcd. Not Invoiced (Base)" := "Qty. Received (Base)" - "Qty. Invoiced (Base)";
        end;
        "Completely Received" := (Quantity <> 0) and ("Outstanding Quantity" = 0);
        InitOutstandingAmount();
    end;

    procedure InitOutstandingAmount()
    var
        AmountInclVAT: Decimal;
    begin
        if Quantity = 0 then begin
            "Outstanding Amount" := 0;
            "Outstanding Amount (LCY)" := 0;
            "Outstanding Amt. Ex. VAT (LCY)" := 0;
            "Amt. Rcd. Not Invoiced" := 0;
            "Amt. Rcd. Not Invoiced (LCY)" := 0;
            "Return Shpd. Not Invd." := 0;
            "Return Shpd. Not Invd. (LCY)" := 0;
        end else begin
            GetPurchHeader();
            AmountInclVAT := "Amount Including VAT";
            Validate(
              "Outstanding Amount",
              Round(
                AmountInclVAT * "Outstanding Quantity" / Quantity,
                Currency."Amount Rounding Precision"));
            if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
                Validate(
                  "Return Shpd. Not Invd.",
                  Round(
                    AmountInclVAT * "Return Qty. Shipped Not Invd." / Quantity,
                    Currency."Amount Rounding Precision"))
            else
                Validate(
                  "Amt. Rcd. Not Invoiced",
                  Round(
                    AmountInclVAT * "Qty. Rcd. Not Invoiced" / Quantity,
                    Currency."Amount Rounding Precision"));
        end;

        //OnAfterInitOutstandingAmount(Rec,xRec,PurchHeader,Currency); //DAT001 - Commented
    end;

    procedure InitQtyToReceive()
    begin
        GetPurchSetup();
        if (PurchSetup."Default Qty. to Receive" = PurchSetup."Default Qty. to Receive"::Remainder) or
           ("Document Type" = "Document Type"::Invoice)
        then begin
            "Qty. to Receive" := "Outstanding Quantity";
            "Qty. to Receive (Base)" := "Outstanding Qty. (Base)";
        end else
            if "Qty. to Receive" <> 0 Then
                "Qty. to Receive (Base)" := CalcBaseQty("Qty. to Receive");

        //OnAfterInitQtyToReceive(Rec,CurrFieldNo); //DAT001 - Commented

        InitQtyToInvoice();
    end;

    procedure InitQtyToShip()
    begin
        GetPurchSetup();
        if (PurchSetup."Default Qty. to Receive" = PurchSetup."Default Qty. to Receive"::Remainder) or
           ("Document Type" = "Document Type"::"Credit Memo")
        then begin
            "Return Qty. to Ship" := "Outstanding Quantity";
            "Return Qty. to Ship (Base)" := "Outstanding Qty. (Base)";
        end else
            if "Return Qty. to Ship" <> 0 Then
                "Return Qty. to Ship (Base)" := CalcBaseQty("Return Qty. to Ship");

        //OnAfterInitQtyToShip(Rec,CurrFieldNo); //DAT001 - Commented

        InitQtyToInvoice();
    end;

    procedure InitQtyToInvoice()
    begin
        "Qty. to Invoice" := MaxQtyToInvoice();
        "Qty. to Invoice (Base)" := MaxQtyToInvoiceBase();
        "VAT Difference" := 0;
        CalcInvDiscToInvoice();
        if PurchHeader."Document Type" <> PurchHeader."Document Type"::Invoice Then
            CalcPrepaymentToDeduct();

        //OnAfterInitQtyToInvoice(Rec,CurrFieldNo); //DAT001 - Commented
    end;

    local procedure InitItemAppl()
    begin
        "Appl.-to Item Entry" := 0;
    end;

    local procedure InitHeaderDefaults(PurchaseHeaderStaging: Record "Purchase Header - Staging")
    begin
        PurchHeader.TestField("Buy-from Vendor No.");

        "Buy-from Vendor No." := PurchaseHeaderStaging."Buy-from Vendor No.";
        "Currency Code" := PurchaseHeaderStaging."Currency Code";
        "Expected Receipt Date" := PurchaseHeaderStaging."Expected Receipt Date";
        "Shortcut Dimension 1 Code" := PurchaseHeaderStaging."Shortcut Dimension 1 Code";
        "Shortcut Dimension 2 Code" := PurchaseHeaderStaging."Shortcut Dimension 2 Code";
        if not IsServiceItem() Then
            "Location Code" := PurchaseHeaderStaging."Location Code";
        "Transaction Type" := PurchaseHeaderStaging."Transaction Type";
        "Transport Method" := PurchaseHeaderStaging."Transport Method";
        "Pay-to Vendor No." := PurchaseHeaderStaging."Pay-to Vendor No.";
        "Gen. Bus. Posting Group" := PurchaseHeaderStaging."Gen. Bus. Posting Group";
        "VAT Bus. Posting Group" := PurchaseHeaderStaging."VAT Bus. Posting Group";
        "Entry Point" := PurchaseHeaderStaging."Entry Point";
        Area := PurchaseHeaderStaging.Area;
        "Transaction Specification" := PurchaseHeaderStaging."Transaction Specification";
        "Tax Area Code" := PurchaseHeaderStaging."Tax Area Code";
        "Tax Liable" := PurchaseHeaderStaging."Tax Liable";
        if not "System-Created Entry" and ("Document Type" = "Document Type"::Order) and HasTypeToFillMandatoryFields() Then
            "Prepayment %" := PurchaseHeaderStaging."Prepayment %";
        "Prepayment Tax Area Code" := PurchaseHeaderStaging."Tax Area Code";
        "Prepayment Tax Liable" := PurchaseHeaderStaging."Tax Liable";
        "Responsibility Center" := PurchaseHeaderStaging."Responsibility Center";
        "Requested Receipt Date" := PurchaseHeaderStaging."Requested Receipt Date";
        "Promised Receipt Date" := PurchaseHeaderStaging."Promised Receipt Date";
        "Inbound Whse. Handling Time" := PurchaseHeaderStaging."Inbound Whse. Handling Time";
        "Order Date" := PurchaseHeaderStaging."Order Date";
    end;

    procedure MaxQtyToInvoice(): Decimal
    begin
        if "Prepayment Line" Then
            exit(1);
        if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
            exit("Return Qty. Shipped" + "Return Qty. to Ship" - "Quantity Invoiced");

        exit("Quantity Received" + "Qty. to Receive" - "Quantity Invoiced");
    end;

    procedure MaxQtyToInvoiceBase(): Decimal
    begin
        if "Document Type" IN ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
            exit("Return Qty. Shipped (Base)" + "Return Qty. to Ship (Base)" - "Qty. Invoiced (Base)");

        exit("Qty. Received (Base)" + "Qty. to Receive (Base)" - "Qty. Invoiced (Base)");
    end;

    procedure CalcInvDiscToInvoice()
    var
        OldInvDiscAmtToInv: Decimal;
    begin
        GetPurchHeader();
        OldInvDiscAmtToInv := "Inv. Disc. Amount to Invoice";
        if Quantity = 0 Then
            Validate("Inv. Disc. Amount to Invoice", 0)
        else
            Validate(
              "Inv. Disc. Amount to Invoice",
              Round(
                "Inv. Discount Amount" * "Qty. to Invoice" / Quantity,
                Currency."Amount Rounding Precision"));

        if OldInvDiscAmtToInv <> "Inv. Disc. Amount to Invoice" then begin
            "Amount Including VAT" := "Amount Including VAT" - "VAT Difference";
            "VAT Difference" := 0;
        end;
    end;

    local procedure CalcBaseQty(Qty: Decimal): Decimal
    begin
        if "Prod. Order No." = '' Then
            TestField("Qty. per Unit of Measure");
        exit(Round(Qty * "Qty. per Unit of Measure", 0.00001));
    end;

    local procedure CopyFromStandardText()
    var
        StandardText: Record "Standard Text";
    begin
        StandardText.Get("No.");
        Description := StandardText.Description;
        "Allow Item Charge Assignment" := false;
        //OnAfterAssignStdTxtValues(Rec,StandardText); //DAT001 - Commented
    end;

    local procedure CopyFromGLAccount()
    begin
        GLAcc.Get("No.");
        GLAcc.CheckGLAcc();
        if not "System-Created Entry" Then
            GLAcc.TestField("Direct Posting", true);
        Description := GLAcc.Name;
        "Gen. Prod. Posting Group" := GLAcc."Gen. Prod. Posting Group";
        "VAT Prod. Posting Group" := GLAcc."VAT Prod. Posting Group";
        "Tax Group Code" := GLAcc."Tax Group Code";
        "Allow Invoice Disc." := false;
        "Allow Item Charge Assignment" := false;
        InitDeferralCode();
        //OnAfterAssignGLAccountValues(Rec,GLAcc); //DAT001 - Commented
    end;


    // Dhaval Dangar
    // Updated with new local procedure According to the Version 25.
    local procedure CopyFromItem()
    var
        PrepaymentMgt: Codeunit "Prepayment Mgt.";
    begin
        GetItem();
        GetGLSetup();
        Item.TestField(Blocked, false);
        Item.TestField("Gen. Prod. Posting Group");
        if Item.Type = Item.Type::Inventory then begin
            Item.TestField("Inventory Posting Group");
            "Posting Group" := Item."Inventory Posting Group";
        end;
        Description := Item.Description;
        "Description 2" := Item."Description 2";
        "Unit Price (LCY)" := Item."Unit Price";
        "Units per Parcel" := Item."Units per Parcel";
        "Indirect Cost %" := Item."Indirect Cost %";
        "Overhead Rate" := Item."Overhead Rate";
        "Allow Invoice Disc." := Item."Allow Invoice Disc.";
        "Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
        "VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";
        "Tax Group Code" := Item."Tax Group Code";
        Nonstock := Item."Created From Nonstock Item";
        "Item Category Code" := Item."Item Category Code";
        // Dhaval Dangar
        // "Product Group Code" := Item."Product Group Code";
        // field is removed
        // Dhaval Dangar

        "Allow Item Charge Assignment" := true;
        //PrepaymentMgt.SetPurchPrepaymentPct(Rec,PurchHeader."Posting Date"); //DAT001 - Commented
        if Item.Type = Item.Type::Inventory Then
            PostingSetupMgt.CheckInvtPostingSetupInventoryAccount("Location Code", "Posting Group");

        if Item."Price Includes VAT" then begin
            if not VATPostingSetup.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group") Then
                VATPostingSetup.Init();
            case VATPostingSetup."VAT Calculation Type" of
                VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT":
                    VATPostingSetup."VAT %" := 0;
                VATPostingSetup."VAT Calculation Type"::"Sales Tax":
                    error(
                      Text002Err,
                      VATPostingSetup.FieldCaption("VAT Calculation Type"),
                      VATPostingSetup."VAT Calculation Type");
            end;
            "Unit Price (LCY)" :=
              Round("Unit Price (LCY)" / (1 + VATPostingSetup."VAT %" / 100),
                GLSetup."Unit-Amount Rounding Precision");
        end;

        if PurchHeader."Language Code" <> '' Then
            GetItemTranslation();

        "Unit of Measure Code" := Item."Purch. Unit of Measure";
        InitDeferralCode();
        //OnAfterAssignItemValues(Rec,Item); //DAT001 - Commented
    end;

    // local procedure CopyFromItem()
    // var
    //     Item: Record Item;
    //     PrepaymentMgt: Codeunit "Prepayment Mgt.";
    //     IsHandled: Boolean;
    //     PurchasingBlockedErr: Label 'You cannot purchase %1 %2 because the %3 check box is selected on the %1 card.', Comment = '%1 - Table Caption (Item), %2 - Item No., %3 - Field Caption';
    //     Text002Err: Label 'Prices including VAT cannot be calculated when %1 is %2.', Comment = '%1=VATPostingSetup.FieldCaption("VAT Calculation Type");%2=VATPostingSetup."VAT Calculation Type"';
    // begin
    //     GetItem();
    //     GetGLSetup();
    //     IsHandled := false;
    //     OnBeforeCopyFromItem(Rec, Item, IsHandled);
    //     if not IsHandled then begin
    //         Item.TestField(Blocked, false);
    //         Item.TestField("Gen. Prod. Posting Group");
    //         if Item."Purchasing Blocked" then
    //             if IsCreditDocType() then
    //                 SendBlockedItemNotification()
    //             else
    //                 Error(PurchasingBlockedErr, Item.TableCaption(), Item."No.", Item.FieldCaption("Purchasing Blocked"));
    //         if Item.Type = Item.Type::Inventory then begin
    //             Item.TestField("Inventory Posting Group");
    //             "Posting Group" := Item."Inventory Posting Group";
    //         end;
    //     end;

    //     OnCopyFromItemOnAfterCheck(Rec, Item, CurrFieldNo);

    //     Description := Item.Description;
    //     "Description 2" := Item."Description 2";
    //     UpdateUnitPriceLCYFromItem(Item);
    //     "Units per Parcel" := Item."Units per Parcel";
    //     "Indirect Cost %" := Item."Indirect Cost %";
    //     "Overhead Rate" := Item."Overhead Rate";
    //     "Allow Invoice Disc." := Item."Allow Invoice Disc.";
    //     "Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
    //     "VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";
    //     "Tax Group Code" := Item."Tax Group Code";
    //     Nonstock := Item."Created From Nonstock Item";
    //     "Item Category Code" := Item."Item Category Code";
    //     "Allow Item Charge Assignment" := true;
    //     // PrepaymentMgt.SetPurchPrepaymentPct(Rec, PurchHeader."Posting Date");
    //     if IsInventoriableItem() then
    //         PostingSetupMgt.CheckInvtPostingSetupInventoryAccount("Location Code", "Posting Group");

    //     if Item."Price Includes VAT" then begin
    //         if not VATPostingSetup.Get(Item."VAT Bus. Posting Gr. (Price)", Item."VAT Prod. Posting Group") then
    //             VATPostingSetup.Init();
    //         case VATPostingSetup."VAT Calculation Type" of
    //             VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT":
    //                 VATPostingSetup."VAT %" := 0;
    //             VATPostingSetup."VAT Calculation Type"::"Sales Tax":
    //                 Error(
    //                   Text002Err,
    //                   VATPostingSetup.FieldCaption("VAT Calculation Type"),
    //                   VATPostingSetup."VAT Calculation Type");
    //         end;
    //         IsHandled := false;
    //         OnCopyFromItemOnBeforeAssignUnitPriceLCY(Rec, GLSetup, VATPostingSetup, IsHandled);
    //         if not IsHandled then
    //             "Unit Price (LCY)" :=
    //               Round("Unit Price (LCY)" / (1 + VATPostingSetup."VAT %" / 100),
    //                 GLSetup."Unit-Amount Rounding Precision");
    //     end;

    //     if PurchHeader."Language Code" <> '' then
    //         GetItemTranslation();

    //     OnCopyFromItemOnAfterGetItemTranslation(Rec, Item);

    //     if Item."Purch. Unit of Measure" <> '' then
    //         "Unit of Measure Code" := Item."Purch. Unit of Measure"
    //     else
    //         "Unit of Measure Code" := Item."Base Unit of Measure";
    //     InitDeferralCode();
    //     // OnAfterAssignItemValues(Rec, Item, CurrFieldNo, PurchHeader);
    // end;



    local procedure CopyFromFixedAsset()
    var
        FixedAsset: Record "Fixed Asset";
    begin
        FixedAsset.Get("No.");
        FixedAsset.TestField(Inactive, false);
        FixedAsset.TestField(Blocked, false);
        GetFAPostingGroup();
        Description := FixedAsset.Description;
        "Description 2" := FixedAsset."Description 2";
        "Allow Invoice Disc." := false;
        "Allow Item Charge Assignment" := false;
        //OnAfterAssignFixedAssetValues(Rec,FixedAsset); //DAT001 - Commented
    end;

    local procedure CopyFromItemCharge()
    begin
        ItemCharge.Get("No.");
        Description := ItemCharge.Description;
        "Gen. Prod. Posting Group" := ItemCharge."Gen. Prod. Posting Group";
        "VAT Prod. Posting Group" := ItemCharge."VAT Prod. Posting Group";
        "Tax Group Code" := ItemCharge."Tax Group Code";
        "Allow Invoice Disc." := false;
        "Allow Item Charge Assignment" := false;
        "Indirect Cost %" := 0;
        "Overhead Rate" := 0;
        //OnAfterAssignItemChargeValues(Rec,ItemCharge); //DAT001 - Commented
    end;

    local procedure SelectItemEntry()
    var
        ItemLedgEntry: Record "Item Ledger Entry";
    begin
        TestField("Prod. Order No.", '');
        ItemLedgEntry.SetCurrentKey("Item No.", Open);
        ItemLedgEntry.SetRange("Item No.", "No.");
        ItemLedgEntry.SetRange(Open, true);
        ItemLedgEntry.SetRange(Positive, true);
        if "Location Code" <> '' Then
            ItemLedgEntry.SetRange("Location Code", "Location Code");
        ItemLedgEntry.SetRange("Variant Code", "Variant Code");

        if Page.RunModal(Page::"Item Ledger Entries", ItemLedgEntry) = Action::LookupOK Then
            Validate("Appl.-to Item Entry", ItemLedgEntry."Entry No.");
    end;

    procedure SetPurchHeader(NewPurchHeader: Record "Purchase Header - Staging")
    begin
        /*
        PurchHeader := NewPurchHeader;
        
        if PurchHeader."Currency Code" = '' Then
          Currency.InitRoundingPrecision
        else begin
          PurchHeader.TestField("Currency Factor");
          Currency.GET(PurchHeader."Currency Code");
          Currency.TestField("Amount Rounding Precision");
        END;
        */

    end;

    local procedure GetPurchHeader()
    begin
        TestField("Document No.");
        if ("Document Type" <> PurchHeader."Document Type") or ("Document No." <> PurchHeader."No.") then begin
            PurchHeader.Get("Document Type", "Document No.");
            if PurchHeader."Currency Code" = '' Then
                Currency.InitRoundingPrecision()
            else begin
                PurchHeader.TestField("Currency Factor");
                Currency.Get(PurchHeader."Currency Code");
                Currency.TestField("Amount Rounding Precision");
            end;
        end;
    end;

    local procedure GetItem()
    begin
        TestField("No.");
        if Item."No." <> "No." Then
            Item.Get("No.");
    end;

    local procedure GetItem(var Item: Record Item)
    begin
        TestField("No.");
        Item.Get("No.");

        OnAfterGetItem(Item, Rec);
    end;

    procedure UpdateDirectUnitCost(CalledByFieldNo: Integer)
    begin
        //OnBeforeUpdateDirectUnitCost(Rec,xRec,CalledByFieldNo,CurrFieldNo); //DAT001 - Commented

        if (CurrFieldNo <> 0) and ("Prod. Order No." <> '') Then
            UpdateAmounts;

        if ((CalledByFieldNo <> CurrFieldNo) and (CurrFieldNo <> 0)) or
           ("Prod. Order No." <> '')
        Then
            exit;

        if Type = Type::Item then begin
            GetPurchHeader();
            //PurchPriceCalcMgt.FindPurchLinePrice(PurchHeader,Rec,CalledByFieldNo); //DAT001 - Commented
            //PurchPriceCalcMgt.FindPurchLineLineDisc(PurchHeader,Rec); //DAT001 - Commented
            Validate("Direct Unit Cost");

            if CalledByFieldNo in [FieldNo("No."), FieldNo("Variant Code"), FieldNo("Location Code")] Then
                UpdateItemReference();
        end;

        //OnAfterUpdateDirectUnitCost(Rec,xRec,CalledByFieldNo,CurrFieldNo); //DAT001 - Commented
    end;


    procedure UpdateUnitCost()
    var
        DiscountAmountPerQty: Decimal;
    begin
        GetPurchHeader();
        GetGLSetup();
        if Quantity = 0 Then
            DiscountAmountPerQty := 0
        else
            DiscountAmountPerQty :=
              Round(("Line Discount Amount" + "Inv. Discount Amount") / Quantity,
                GLSetup."Unit-Amount Rounding Precision");

        if "VAT Calculation Type" = "VAT Calculation Type"::"Full VAT" Then
            "Unit Cost" := 0
        else
            if PurchHeader."Prices Including VAT" Then
                "Unit Cost" :=
                  ("Direct Unit Cost" - DiscountAmountPerQty) * (1 + "Indirect Cost %" / 100) / (1 + "VAT %" / 100) +
                  GetOverheadRateFCY() - "VAT Difference"
            else
                "Unit Cost" :=
                  ("Direct Unit Cost" - DiscountAmountPerQty) * (1 + "Indirect Cost %" / 100) +
                  GetOverheadRateFCY();

        if PurchHeader."Currency Code" <> '' then begin
            PurchHeader.TestField("Currency Factor");
            "Unit Cost (LCY)" :=
              CurrExchRate.ExchangeAmtFCYToLCY(
                GetDate, "Currency Code",
                "Unit Cost", PurchHeader."Currency Factor");
        end else
            "Unit Cost (LCY)" := "Unit Cost";

        if (Type = Type::Item) and ("Prod. Order No." = '') then begin
            GetItem();
            if Item."Costing Method" = Item."Costing Method"::Standard then begin
                if GetSKU() Then
                    "Unit Cost (LCY)" := SKU."Unit Cost" * "Qty. per Unit of Measure"
                else
                    "Unit Cost (LCY)" := Item."Unit Cost" * "Qty. per Unit of Measure";
            end;
        end;

        "Unit Cost (LCY)" := Round("Unit Cost (LCY)", GLSetup."Unit-Amount Rounding Precision");
        if PurchHeader."Currency Code" <> '' Then
            Currency.TestField("Unit-Amount Rounding Precision");
        "Unit Cost" := Round("Unit Cost", Currency."Unit-Amount Rounding Precision");

        //OnAfterUpdateUnitCost(Rec,xRec,PurchHeader,Item,SKU,Currency,GLSetup); //DAT001 - Commented

        UpdateSalesCost();

        if JobTaskIsSet() and not UpdateFromVAT and not "Prepayment Line" then begin
            CreateTempJobJnlLine(false);
            TempJobJnlLine.Validate("Unit Cost (LCY)", "Unit Cost (LCY)");
            UpdateJobPrices();
        end;
    end;

    procedure UpdateAmounts()
    var
        RemLineAmountToInvoice: Decimal;
        VATBaseAmount: Decimal;
        LineAmountChanged: Boolean;
    begin
        if Type = Type::" " Then
            exit;
        GetPurchHeader();

        VATBaseAmount := "VAT Base Amount";
        "Recalculate Invoice Disc." := true;

        if "Line Amount" <> xRec."Line Amount" then begin
            "VAT Difference" := 0;
            LineAmountChanged := true;
        end;
        if "Line Amount" <> Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") - "Line Discount Amount" then begin
            "Line Amount" :=
              Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") - "Line Discount Amount";
            "VAT Difference" := 0;
            LineAmountChanged := true;
        end;

        if not "Prepayment Line" then begin
            if "Prepayment %" <> 0 then begin
                if Quantity < 0 Then
                    FieldError(Quantity, StrSubstNo(Text043Err, FieldCaption("Prepayment %")));
                if "Direct Unit Cost" < 0 Then
                    FieldError("Direct Unit Cost", StrSubstNo(Text043Err, FieldCaption("Prepayment %")));
            end;
            if PurchHeader."Document Type" <> PurchHeader."Document Type"::Invoice then begin
                "Prepayment VAT Difference" := 0;
                if not PrePaymentLineAmountEntered Then
                    "Prepmt. Line Amount" := Round("Line Amount" * "Prepayment %" / 100, Currency."Amount Rounding Precision");
                if "Prepmt. Line Amount" < "Prepmt. Amt. Inv." Then
                    FieldError("Prepmt. Line Amount", StrSubstNo(Text037Err, "Prepmt. Amt. Inv."));
                PrePaymentLineAmountEntered := false;
                if "Prepmt. Line Amount" <> 0 then begin
                    RemLineAmountToInvoice :=
                      Round("Line Amount" * (Quantity - "Quantity Invoiced") / Quantity, Currency."Amount Rounding Precision");
                    if RemLineAmountToInvoice < ("Prepmt. Line Amount" - "Prepmt Amt Deducted") Then
                        FieldError("Prepmt. Line Amount", StrSubstNo(Text039Err, RemLineAmountToInvoice + "Prepmt Amt Deducted"));
                end;
            end else
                if (CurrFieldNo <> 0) and ("Line Amount" <> xRec."Line Amount") and
                   ("Prepmt. Amt. Inv." <> 0) and ("Prepayment %" = 100)
                then begin
                    if "Line Amount" < xRec."Line Amount" Then
                        FieldError("Line Amount", StrSubstNo(Text038Err, xRec."Line Amount"));
                    FieldError("Line Amount", StrSubstNo(Text039Err, xRec."Line Amount"));
                end;
        end;

        //OnAfterUpdateAmounts(Rec); //DAT001 - Commented

        UpdateVATAmounts();
        if VATBaseAmount <> "VAT Base Amount" Then
            LineAmountChanged := true;

        if LineAmountChanged then begin
            UpdateDeferralAmounts();
            LineAmountChanged := false;
        end;

        InitOutstandingAmount();

        if Type = Type::"Charge (Item)" Then
            UpdateItemChargeAssgnt();

        CalcPrepaymentToDeduct();
    end;

    local procedure UpdateVATAmounts()
    var
        PurchaseLine2: Record "Purchase Line - Staging";
        TotalLineAmount: Decimal;
        TotalInvDiscAmount: Decimal;
        TotalAmount: Decimal;
        TotalAmountInclVAT: Decimal;
        TotalQuantityBase: Decimal;
    begin
        GetPurchHeader();
        PurchaseLine2.SetRange("Document Type", "Document Type");
        PurchaseLine2.SetRange("Document No.", "Document No.");
        PurchaseLine2.SetFilter("Line No.", '<>%1', "Line No.");
        if "Line Amount" = 0 Then
            if xRec."Line Amount" >= 0 Then
                PurchaseLine2.SetFilter(Amount, '>%1', 0)
            else
                PurchaseLine2.SetFilter(Amount, '<%1', 0)
        else
            if "Line Amount" > 0 Then
                PurchaseLine2.SetFilter(Amount, '>%1', 0)
            else
                PurchaseLine2.SetFilter(Amount, '<%1', 0);
        PurchaseLine2.SetRange("VAT Identifier", "VAT Identifier");
        PurchaseLine2.SetRange("Tax Group Code", "Tax Group Code");

        if "Line Amount" = "Inv. Discount Amount" then begin
            Amount := 0;
            "VAT Base Amount" := 0;
            "Amount Including VAT" := 0;
        end else begin
            TotalLineAmount := 0;
            TotalInvDiscAmount := 0;
            TotalAmount := 0;
            TotalAmountInclVAT := 0;
            TotalQuantityBase := 0;
            if ("VAT Calculation Type" = "VAT Calculation Type"::"Sales Tax") or
               (("VAT Calculation Type" in
                 ["VAT Calculation Type"::"Normal VAT", "VAT Calculation Type"::"Reverse Charge VAT"]) and ("VAT %" <> 0))
            Then
                if not PurchaseLine2.IsEmpty then begin
                    PurchaseLine2.CalcSums("Line Amount", "Inv. Discount Amount", Amount, "Amount Including VAT", "Quantity (Base)");
                    TotalLineAmount := PurchaseLine2."Line Amount";
                    TotalInvDiscAmount := PurchaseLine2."Inv. Discount Amount";
                    TotalAmount := PurchaseLine2.Amount;
                    TotalAmountInclVAT := PurchaseLine2."Amount Including VAT";
                    TotalQuantityBase := PurchaseLine2."Quantity (Base)";
                end;

            if PurchHeader."Prices Including VAT" Then
                case "VAT Calculation Type" of
                    "VAT Calculation Type"::"Normal VAT",
                    "VAT Calculation Type"::"Reverse Charge VAT":
                        begin
                            Amount :=
                              Round(
                                (TotalLineAmount - TotalInvDiscAmount + "Line Amount" - "Inv. Discount Amount") / (1 + "VAT %" / 100),
                                Currency."Amount Rounding Precision") -
                              TotalAmount;
                            "VAT Base Amount" :=
                              Round(
                                Amount * (1 - PurchHeader."VAT Base Discount %" / 100),
                                Currency."Amount Rounding Precision");
                            "Amount Including VAT" :=
                              TotalLineAmount + "Line Amount" -
                              Round(
                                (TotalAmount + Amount) * (PurchHeader."VAT Base Discount %" / 100) * "VAT %" / 100,
                                Currency."Amount Rounding Precision", Currency.VATRoundingDirection()) -
                              TotalAmountInclVAT - TotalInvDiscAmount - "Inv. Discount Amount";
                        end;
                    "VAT Calculation Type"::"Full VAT":
                        begin
                            Amount := 0;
                            "VAT Base Amount" := 0;
                        end;
                    "VAT Calculation Type"::"Sales Tax":
                        begin
                            PurchHeader.TestField("VAT Base Discount %", 0);
                            "Amount Including VAT" :=
                              Round("Line Amount" - "Inv. Discount Amount", Currency."Amount Rounding Precision");
                            if "Use Tax" Then
                                Amount := "Amount Including VAT"
                            else
                                Amount :=
                                  Round(
                                    SalesTaxCalculate.ReverseCalculateTax(
                                      "Tax Area Code", "Tax Group Code", "Tax Liable", PurchHeader."Posting Date",
                                      TotalAmountInclVAT + "Amount Including VAT", TotalQuantityBase + "Quantity (Base)",
                                      PurchHeader."Currency Factor"),
                                    Currency."Amount Rounding Precision") -
                                  TotalAmount;
                            "VAT Base Amount" := Amount;
                            if "VAT Base Amount" <> 0 Then
                                "VAT %" :=
                                  Round(100 * ("Amount Including VAT" - "VAT Base Amount") / "VAT Base Amount", 0.00001)
                            else
                                "VAT %" := 0;
                        end;
                end
            else
                case "VAT Calculation Type" of
                    "VAT Calculation Type"::"Normal VAT",
                    "VAT Calculation Type"::"Reverse Charge VAT":
                        begin
                            Amount := Round("Line Amount" - "Inv. Discount Amount", Currency."Amount Rounding Precision");
                            "VAT Base Amount" :=
                              Round(Amount * (1 - PurchHeader."VAT Base Discount %" / 100), Currency."Amount Rounding Precision");
                            "Amount Including VAT" :=
                              TotalAmount + Amount +
                              Round(
                                (TotalAmount + Amount) * (1 - PurchHeader."VAT Base Discount %" / 100) * "VAT %" / 100,
                                Currency."Amount Rounding Precision", Currency.VATRoundingDirection()) -
                              TotalAmountInclVAT;
                        end;
                    "VAT Calculation Type"::"Full VAT":
                        begin
                            Amount := 0;
                            "VAT Base Amount" := 0;
                            "Amount Including VAT" := "Line Amount" - "Inv. Discount Amount";
                        end;
                    "VAT Calculation Type"::"Sales Tax":
                        begin
                            Amount := Round("Line Amount" - "Inv. Discount Amount", Currency."Amount Rounding Precision");
                            "VAT Base Amount" := Amount;
                            if "Use Tax" Then
                                "Amount Including VAT" := Amount
                            else
                                "Amount Including VAT" :=
                                  TotalAmount + Amount +
                                  Round(
                                    SalesTaxCalculate.CalculateTax(
                                      "Tax Area Code", "Tax Group Code", "Tax Liable", PurchHeader."Posting Date",
                                      TotalAmount + Amount, TotalQuantityBase + "Quantity (Base)",
                                      PurchHeader."Currency Factor"),
                                    Currency."Amount Rounding Precision") -
                                  TotalAmountInclVAT;
                            if "VAT Base Amount" <> 0 Then
                                "VAT %" :=
                                  Round(100 * ("Amount Including VAT" - "VAT Base Amount") / "VAT Base Amount", 0.00001)
                            else
                                "VAT %" := 0;
                        end;
                end;
        end;
    end;

    procedure UpdatePrepmtSetupFields()
    var
        GenPostingSetup: Record "General Posting Setup";
        GLAccount: Record "G/L Account";
    begin
        if ("Prepayment %" <> 0) and HasTypeToFillMandatoryFields then begin
            TestField("Document Type", "Document Type"::Order);
            TestField("No.");
            GenPostingSetup.Get("Gen. Bus. Posting Group", "Gen. Prod. Posting Group");
            if GenPostingSetup."Purch. Prepayments Account" <> '' then begin
                GLAccount.Get(GenPostingSetup."Purch. Prepayments Account");
                VATPostingSetup.GET("VAT Bus. Posting Group", GLAccount."VAT Prod. Posting Group");
                VATPostingSetup.TestField("VAT Calculation Type", "VAT Calculation Type");
            end else
                Clear(VATPostingSetup);
            "Prepayment VAT %" := VATPostingSetup."VAT %";
            "Prepmt. VAT Calc. Type" := VATPostingSetup."VAT Calculation Type";
            "Prepayment VAT Identifier" := VATPostingSetup."VAT Identifier";
            if "Prepmt. VAT Calc. Type" in
               ["Prepmt. VAT Calc. Type"::"Reverse Charge VAT", "Prepmt. VAT Calc. Type"::"Sales Tax"]
            Then
                "Prepayment VAT %" := 0;
            "Prepayment Tax Group Code" := GLAccount."Tax Group Code";
        end;
    end;

    local procedure UpdateSalesCost()
    var
        SalesOrderLine: Record "Sales Line";
    begin
        case true of
            "Sales Order Line No." <> 0:
                // Drop Shipment
                SalesOrderLine.Get(SalesOrderLine."Document Type"::Order, "Sales Order No.", "Sales Order Line No.");
            "Special Order Sales Line No." <> 0:
                // Special Order
                begin
                    if not
                       SalesOrderLine.Get(SalesOrderLine."Document Type"::Order, "Special Order Sales No.", "Special Order Sales Line No.")
                    Then
                        exit;
                end;
            else
                exit;
        end;
        SalesOrderLine."Unit Cost (LCY)" := "Unit Cost (LCY)" * SalesOrderLine."Qty. per Unit of Measure" / "Qty. per Unit of Measure";
        SalesOrderLine."Unit Cost" := "Unit Cost" * SalesOrderLine."Qty. per Unit of Measure" / "Qty. per Unit of Measure";
        SalesOrderLine.Validate("Unit Cost (LCY)");
        SalesOrderLine.Modify();
    end;

    local procedure GetFAPostingGroup()
    var
        LocalGLAcc: Record "G/L Account";
        FAPostingGr: Record "FA Posting Group";
        FADeprBook: Record "FA Depreciation Book";
        FASetup: Record "FA Setup";
    begin
        if (Type <> Type::"Fixed Asset") or ("No." = '') Then
            exit;
        if "Depreciation Book Code" = '' then begin
            FASetup.Get;
            "Depreciation Book Code" := FASetup."Default Depr. Book";
            if not FADeprBook.Get("No.", "Depreciation Book Code") Then
                "Depreciation Book Code" := '';
            if "Depreciation Book Code" = '' Then
                exit;
        end;
        if "FA Posting Type" = "FA Posting Type"::" " Then
            "FA Posting Type" := "FA Posting Type"::"Acquisition Cost";
        FADeprBook.Get("No.", "Depreciation Book Code");
        FADeprBook.TestField("FA Posting Group");
        FAPostingGr.Get(FADeprBook."FA Posting Group");
        if "FA Posting Type" = "FA Posting Type"::"Acquisition Cost" Then
            LocalGLAcc.Get(FAPostingGr.GetAcquisitionCostAccount())
        else
            LocalGLAcc.Get(FAPostingGr.GetMaintenanceExpenseAccount());
        LocalGLAcc.CheckGLAcc();
        LocalGLAcc.TestField("Gen. Prod. Posting Group");
        "Posting Group" := FADeprBook."FA Posting Group";
        "Gen. Prod. Posting Group" := LocalGLAcc."Gen. Prod. Posting Group";
        "Tax Group Code" := LocalGLAcc."Tax Group Code";
        Validate("VAT Prod. Posting Group", LocalGLAcc."VAT Prod. Posting Group");
    end;


    procedure UpdateUOMQtyPerStockQty()
    begin
        GetItem();
        "Unit Cost (LCY)" := Item."Unit Cost" * "Qty. per Unit of Measure";
        "Unit Price (LCY)" := Item."Unit Price" * "Qty. per Unit of Measure";
        GetPurchHeader();
        if PurchHeader."Currency Code" <> '' Then
            "Unit Cost" :=
              CurrExchRate.ExchangeAmtLCYToFCY(
                GetDate, PurchHeader."Currency Code",
                "Unit Cost (LCY)", PurchHeader."Currency Factor")
        else
            "Unit Cost" := "Unit Cost (LCY)";
        UpdateDirectUnitCost(FieldNo("Unit of Measure Code"));
    end;

    procedure ShowReservation()
    var
        Reservation: Page Reservation;
    begin
        TestField(Type, Type::Item);
        TestField("Prod. Order No.", '');
        TestField("No.");
        CLEAR(Reservation);
        //Reservation.SetPurchLine(Rec); //DAT001 - Commented
        Reservation.RunModal();
    end;
    // Dhaval Dangar
    // Updated with the lettest procedure from Purchase Lines.
    procedure ShowReservationEntries(Modal: Boolean)
    var
        ReservEntry: Record "Reservation Entry";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeShowReservationEntries(Rec, IsHandled);
        if IsHandled then
            exit;

        TestField(Type, Type::Item);
        TestField("No.");
        ReservEntry.InitSortingAndFilters(true);
        SetReservationFilters(ReservEntry);
        if Modal then
            PAGE.RunModal(PAGE::"Reservation Entries", ReservEntry)
        else
            PAGE.Run(PAGE::"Reservation Entries", ReservEntry);
    end;

    procedure SetReservationFilters(var ReservEntry: Record "Reservation Entry")
    begin
        ReservEntry.SetSourceFilter(Database::"Purchase Line - Staging", "Document Type".AsInteger(), "Document No.", "Line No.", false);
        ReservEntry.SetSourceFilter('', 0);

        OnAfterSetReservationFilters(ReservEntry, Rec);
    end;

    // procedure ShowReservationEntries(Modal: Boolean)
    // var
    //     ReservEntry: Record "Reservation Entry";
    // begin
    //     TestField(Type, Type::Item);
    //     TestField("No.");

    //     ReservEngineMgt.InitFilterAndSortingLookupFor(ReservEntry, TRUE);

    //     //ReservePurchLine.FilterReservFor(ReservEntry,Rec); //DAT001 - Commented
    //     if Modal Then
    //         Page.RunModal(Page::"Reservation Entries", ReservEntry)
    //     ELSE
    //         Page.Run(Page::"Reservation Entries", ReservEntry);
    // end;
    //     // Dhaval Dangar

    procedure GetDate(): Date
    begin
        if PurchHeader."Posting Date" <> 0D Then
            exit(PurchHeader."Posting Date");
        exit(WorkDate());
    end;

    procedure Signed(Value: Decimal): Decimal
    begin
        case "Document Type" of
            "Document Type"::Quote,
          "Document Type"::Order,
          "Document Type"::Invoice,
          "Document Type"::"Blanket Order":
                exit(Value);
            "Document Type"::"Return Order",
          "Document Type"::"Credit Memo":
                exit(-Value);
        end;
    end;

    procedure BlanketOrderLookup()
    begin
        PurchLine2.Reset();
        PurchLine2.SetCurrentKey("Document Type", Type, "No.");
        PurchLine2.SetRange("Document Type", "Document Type"::"Blanket Order");
        PurchLine2.SetRange(Type, Type);
        PurchLine2.SetRange("No.", "No.");
        PurchLine2.SetRange("Pay-to Vendor No.", "Pay-to Vendor No.");
        PurchLine2.SetRange("Buy-from Vendor No.", "Buy-from Vendor No.");
        if Page.RunModal(Page::"Purchase Lines", PurchLine2) = Action::LookupOK then begin
            PurchLine2.TestField("Document Type", "Document Type"::"Blanket Order");
            "Blanket Order No." := PurchLine2."Document No.";
            Validate("Blanket Order Line No.", PurchLine2."Line No.");
        end;
    end;

    procedure BlockDynamicTracking(SetBlock: Boolean)
    begin
        TrackingBlocked := SetBlock;
        ReservePurchLine.Block(SetBlock);
    end;

    procedure ShowDimensions()
    begin
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet("Dimension Set ID", StrSubstNo('%1 %2 %3', "Document Type", "Document No.", "Line No."));
        VerifyItemLineDim();
        DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    procedure OpenItemTrackingLines()
    begin
        TestField(Type, Type::Item);
        TestField("No.");
        if "Prod. Order No." <> '' Then
            error(Text031Err, "Prod. Order No.");

        TestField("Quantity (Base)");

        //ReservePurchLine.CallItemTracking(Rec); //DAT001 - Commented
    end;

    // Dhaval Dangar :: using Standerd procedure from CreateDimFromDefaultDim "Purchase Line - Staging"
    // procedure CreateDim(Type1: Integer; No1: Code[20]; Type2: Integer; No2: Code[20]; Type3: Integer; No3: Code[20]; Type4: Integer; No4: Code[20])
    // var
    //     SourceCodeSetup: Record "Source Code Setup";
    //     TableID: array[10] of Integer;
    //     No: array[10] of Code[20];
    // begin
    //     // SourceCodeSetup.Get();
    //     // TableID[1] := Type1;
    //     // No[1] := No1;
    //     // TableID[2] := Type2;
    //     // No[2] := No2;
    //     // TableID[3] := Type3;
    //     // No[3] := No3;
    //     // TableID[4] := Type4;
    //     // No[4] := No4;
    //     // "Shortcut Dimension 1 Code" := '';
    //     // "Shortcut Dimension 2 Code" := '';
    //     // GetPurchHeader();

    //     // "Dimension Set ID" :=
    //     //   DimMgt.GetRecDefaultDimID(
    //     //     Rec, CurrFieldNo, TableID, No, SourceCodeSetup.Purchases,
    //     //     "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", PurchHeader."Dimension Set ID", DATABASE::Vendor);
    //     // DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    // end;
    // Dhaval Dangar

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, "Dimension Set ID");
        VerifyItemLineDim();
    end;

    procedure LookupShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.LookupDimValueCode(FieldNumber, ShortcutDimCode);
        ValidateShortcutDimCode(FieldNumber, ShortcutDimCode);
    end;

    procedure ShowShortcutDimCode(var ShortcutDimCode: array[8] of Code[20])
    begin
        DimMgt.GetShortcutDimensions("Dimension Set ID", ShortcutDimCode);
        "Booking Reference Filter" := ShortcutDimCode[3];
        Modify();
    end;

    local procedure GetSKU(): Boolean
    begin
        TestField("No.");
        if (SKU."Location Code" = "Location Code") and
           (SKU."Item No." = "No.") and
           (SKU."Variant Code" = "Variant Code")
        Then
            exit(true);
        if SKU.Get("Location Code", "No.", "Variant Code") Then
            exit(true);

        exit(false);
    end;

    procedure ShowItemChargeAssgnt()
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
        AssignItemChargePurch: Codeunit "Item Charge Assgnt. (Purch.)";
        ItemChargeAssgnts: Page "Item Charge Assignment (Purch)";
        ItemChargeAssgntLineAmt: Decimal;
    begin
        Get("Document Type", "Document No.", "Line No.");
        TestField("No.");
        TestField(Quantity);

        if Type <> Type::"Charge (Item)" Then
            error(ItemChargeAssignmentErr);

        GetPurchHeader();
        if PurchHeader."Currency Code" = '' Then
            Currency.InitRoundingPrecision()
        else
            Currency.Get(PurchHeader."Currency Code");
        if ("Inv. Discount Amount" = 0) and
           ("Line Discount Amount" = 0) and
           (not PurchHeader."Prices Including VAT")
        Then
            ItemChargeAssgntLineAmt := "Line Amount"
        else
            if PurchHeader."Prices Including VAT" Then
                ItemChargeAssgntLineAmt :=
                  Round(("Line Amount" - "Inv. Discount Amount") / (1 + "VAT %" / 100),
                    Currency."Amount Rounding Precision")
            else
                ItemChargeAssgntLineAmt := "Line Amount" - "Inv. Discount Amount";

        ItemChargeAssgntPurch.Reset();
        ItemChargeAssgntPurch.SetRange("Document Type", "Document Type");
        ItemChargeAssgntPurch.SetRange("Document No.", "Document No.");
        ItemChargeAssgntPurch.SetRange("Document Line No.", "Line No.");
        ItemChargeAssgntPurch.SetRange("Item Charge No.", "No.");
        if not ItemChargeAssgntPurch.FindLast() then begin
            ItemChargeAssgntPurch."Document Type" := "Document Type";
            ItemChargeAssgntPurch."Document No." := "Document No.";
            ItemChargeAssgntPurch."Document Line No." := "Line No.";
            ItemChargeAssgntPurch."Item Charge No." := "No.";
            ItemChargeAssgntPurch."Unit Cost" :=
              Round(ItemChargeAssgntLineAmt / Quantity,
                Currency."Unit-Amount Rounding Precision");
        end;

        ItemChargeAssgntLineAmt :=
          Round(
            ItemChargeAssgntLineAmt * ("Qty. to Invoice" / Quantity),
            Currency."Amount Rounding Precision");

        if "Document Type" IN ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
            AssignItemChargePurch.CreateDocChargeAssgnt(ItemChargeAssgntPurch, "Return Shipment No.")
        else
            AssignItemChargePurch.CreateDocChargeAssgnt(ItemChargeAssgntPurch, "Receipt No.");
        Clear(AssignItemChargePurch);
        Commit();

        //ItemChargeAssgnts.Initialize(Rec,ItemChargeAssgntLineAmt); //DAT001 - Commented
        ItemChargeAssgnts.RunModal();

        CalcFields("Qty. to Assign");
    end;

    procedure UpdateItemChargeAssgnt()
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
        ShareOfVAT: Decimal;
        TotalQtyToAssign: Decimal;
        TotalAmtToAssign: Decimal;
    begin
        if "Document Type" = "Document Type"::"Blanket Order" Then
            exit;

        CalcFields("Qty. Assigned", "Qty. to Assign");
        if Abs("Quantity Invoiced") > Abs(("Qty. Assigned" + "Qty. to Assign")) Then
            error(Text032Err, FieldCaption("Quantity Invoiced"), FieldCaption("Qty. Assigned"), FieldCaption("Qty. to Assign"));

        ItemChargeAssgntPurch.SetRange("Document Type", "Document Type");
        ItemChargeAssgntPurch.SetRange("Document No.", "Document No.");
        ItemChargeAssgntPurch.SetRange("Document Line No.", "Line No.");
        ItemChargeAssgntPurch.CalcSums("Qty. to Assign");
        TotalQtyToAssign := ItemChargeAssgntPurch."Qty. to Assign";
        if (CurrFieldNo <> 0) and ("Unit Cost" <> xRec."Unit Cost") then begin
            ItemChargeAssgntPurch.SetFilter("Qty. Assigned", '<>0');
            if not ItemChargeAssgntPurch.IsEmpty Then
                error(Text022Err,
                  FieldCaption("Unit Cost"));
            ItemChargeAssgntPurch.SetRange("Qty. Assigned");
        end;

        if (CurrFieldNo <> 0) and (Quantity <> xRec.Quantity) then begin
            ItemChargeAssgntPurch.SetFilter("Qty. Assigned", '<>0');
            if not ItemChargeAssgntPurch.IsEmpty Then
                error(Text022Err,
                  FieldCaption(Quantity));
            ItemChargeAssgntPurch.SetRange("Qty. Assigned");
        end;

        if ItemChargeAssgntPurch.FindSet(true) and (Quantity <> 0) then begin
            GetPurchHeader();
            TotalAmtToAssign := CalcTotalAmtToAssign(TotalQtyToAssign);
            repeat
                ShareOfVAT := 1;
                if PurchHeader."Prices Including VAT" Then
                    ShareOfVAT := 1 + "VAT %" / 100;
                if ItemChargeAssgntPurch."Unit Cost" <> Round(
                     ("Line Amount" - "Inv. Discount Amount") / Quantity / ShareOfVAT,
                     Currency."Unit-Amount Rounding Precision")
                Then
                    ItemChargeAssgntPurch."Unit Cost" :=
                      Round(("Line Amount" - "Inv. Discount Amount") / Quantity / ShareOfVAT,
                        Currency."Unit-Amount Rounding Precision");
                if TotalQtyToAssign <> 0 then begin
                    ItemChargeAssgntPurch."Amount to Assign" :=
                      Round(ItemChargeAssgntPurch."Qty. to Assign" / TotalQtyToAssign * TotalAmtToAssign,
                        Currency."Amount Rounding Precision");
                    TotalQtyToAssign -= ItemChargeAssgntPurch."Qty. to Assign";
                    TotalAmtToAssign -= ItemChargeAssgntPurch."Amount to Assign";
                end;
                ItemChargeAssgntPurch.Modify();
            until ItemChargeAssgntPurch.Next() = 0;
            CalcFields("Qty. to Assign");
        end;
    end;

    local procedure DeleteItemChargeAssgnt(DocType: Enum "Purchase Document Type"; DocNo: Code[20];
                                                        DocLineNo: Integer)
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
    begin
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. Type", DocType);
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. No.", DocNo);
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. Line No.", DocLineNo);
        if not ItemChargeAssgntPurch.IsEmpty Then
            ItemChargeAssgntPurch.DeleteAll(true);
    end;

    local procedure DeleteChargeChargeAssgnt(DocType: Enum "Purchase Document Type"; DocNo: Code[20];
                                                          DocLineNo: Integer)
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
    begin
        if DocType <> "Document Type"::"Blanket Order" Then
            if "Quantity Invoiced" <> 0 then begin
                CalcFields("Qty. Assigned");
                TestField("Qty. Assigned", "Quantity Invoiced");
            end;

        ItemChargeAssgntPurch.Reset();
        ItemChargeAssgntPurch.SetRange("Document Type", DocType);
        ItemChargeAssgntPurch.SetRange("Document No.", DocNo);
        ItemChargeAssgntPurch.SetRange("Document Line No.", DocLineNo);
        if not ItemChargeAssgntPurch.IsEmpty Then
            ItemChargeAssgntPurch.DeleteAll();
    end;

    procedure CheckItemChargeAssgnt()
    var
        ItemChargeAssgntPurch: Record "Item Charge Assignment (Purch)";
    begin
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. Type", "Document Type");
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. No.", "Document No.");
        ItemChargeAssgntPurch.SetRange("Applies-to Doc. Line No.", "Line No.");
        ItemChargeAssgntPurch.SetRange("Document Type", "Document Type");
        ItemChargeAssgntPurch.SetRange("Document No.", "Document No.");
        if ItemChargeAssgntPurch.FindSet() then begin
            TestField("Allow Item Charge Assignment");
            repeat
                ItemChargeAssgntPurch.TestField("Qty. to Assign", 0);
            until ItemChargeAssgntPurch.Next() = 0;
        end;
    end;

    local procedure GetFieldCaption(FieldNumber: Integer): Text[100]
    var
        Field: Record Field;
    begin
        Field.Get(Database::"Purchase Line - Staging", FieldNumber);
        exit(Field."Field Caption");
    end;

    local procedure GetCaptionClass(FieldNumber: Integer): Text[80]
    begin
        if not PurchHeader.Get("Document Type", "Document No.") then begin
            PurchHeader."No." := '';
            PurchHeader.Init();
        end;
        case FieldNumber of
            FieldNo("No."):
                exit(StrSubstNo('3,%1', GetFieldCaption(FieldNumber)));
            else begin
                if PurchHeader."Prices Including VAT" Then
                    exit('2,1,' + GetFieldCaption(FieldNumber));
                exit('2,0,' + GetFieldCaption(FieldNumber));
            end
        end;
    end;

    local procedure TestStatusOpen()
    begin
        if StatusCheckSuspended Then
            exit;
        GetPurchHeader();
        if not "System-Created Entry" Then
            if HasTypeToFillMandatoryFields() Then
                PurchHeader.TestField(Status, PurchHeader.Status::Open);
    end;

    procedure SuspendStatusCheck(Suspend: Boolean)
    begin
        StatusCheckSuspended := Suspend;
    end;

    procedure UpdateLeadTimeFields()
    begin
        if Type = Type::Item then begin
            GetPurchHeader();

            Evaluate("Lead Time Calculation",
              LeadTimeMgt.PurchaseLeadTime(
                "No.", "Location Code", "Variant Code",
                "Buy-from Vendor No."));
            if format("Lead Time Calculation") = '' Then
                "Lead Time Calculation" := PurchHeader."Lead Time Calculation";
            Evaluate("Safety Lead Time", LeadTimeMgt.SafetyLeadTime("No.", "Location Code", "Variant Code"));
        end;
    end;

    procedure GetUpdateBasicDates()
    begin
        GetPurchHeader();
        if PurchHeader."Expected Receipt Date" <> 0D Then
            Validate("Expected Receipt Date", PurchHeader."Expected Receipt Date")
        else
            Validate("Order Date", PurchHeader."Order Date");
    end;

    procedure UpdateDates()
    begin
        if "Promised Receipt Date" <> 0D Then
            Validate("Promised Receipt Date")
        else
            if "Requested Receipt Date" <> 0D Then
                Validate("Requested Receipt Date")
            else
                GetUpdateBasicDates();
    end;

    procedure InternalLeadTimeDays(PurchDate: Date): Text[30]
    var
        TotalDays: DateFormula;
    begin
        Evaluate(
          TotalDays, '<' + format(CalcDate("Safety Lead Time", CalcDate("Inbound Whse. Handling Time", PurchDate)) - PurchDate) + 'D>');
        exit(Format(TotalDays));
    end;

#pragma warning disable AL0432
    procedure UpdateVATOnLines(QtyType: Option General,Invoicing,Shipping; var PurchaseHeader: Record "Purchase Header - Staging"; var PurchLine: Record "Purchase Line - Staging"; var VATAmountLine: Record "VAT Amount Line") LineWasModified: Boolean
    var
        TempVATAmountLineRemainder: Record "VAT Amount Line" temporary;
#pragma warning restore AL0432
        Currency1: Record Currency;
        NewAmount: Decimal;
        NewAmountIncludingVAT: Decimal;
        NewVATBaseAmount: Decimal;
        VATAmount: Decimal;
        VATDifference: Decimal;
        InvDiscAmount: Decimal;
        LineAmountToInvoice: Decimal;
        LineAmountToInvoiceDiscounted: Decimal;
        DeferralAmount: Decimal;
    begin
        LineWasModified := false;
        if QtyType = QtyType::Shipping Then
            exit;
        if PurchaseHeader."Currency Code" = '' Then
            Currency1.InitRoundingPrecision()
        else
            Currency1.Get(PurchaseHeader."Currency Code");

        TempVATAmountLineRemainder.DeleteAll();

        // WITH PurchLine DO BEGIN
        if PurchLine.FindSet() then begin
            PurchLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchLine.LockTable();
            if PurchLine.FindSet() Then
                repeat
                    if not ZeroAmountLine(QtyType) then begin
                        DeferralAmount := GetDeferralAmount();
                        VATAmountLine.Get("VAT Identifier", "VAT Calculation Type", "Tax Group Code", "Use Tax", "Line Amount" >= 0);
                        if VATAmountLine.Modified then begin
                            if not TempVATAmountLineRemainder.Get(
                                 "VAT Identifier", "VAT Calculation Type", "Tax Group Code", "Use Tax", "Line Amount" >= 0)
                            then begin
                                TempVATAmountLineRemainder := VATAmountLine;
                                TempVATAmountLineRemainder.Init();
                                TempVATAmountLineRemainder.Insert();
                            end;

                            if QtyType = QtyType::General Then
                                LineAmountToInvoice := "Line Amount"
                            else
                                LineAmountToInvoice :=
                                  Round("Line Amount" * "Qty. to Invoice" / Quantity, Currency1."Amount Rounding Precision");

                            if "Allow Invoice Disc." then begin
                                if (VATAmountLine."Inv. Disc. Base Amount" = 0) OR (LineAmountToInvoice = 0) Then
                                    InvDiscAmount := 0
                                else begin
                                    if QtyType = QtyType::General Then
                                        LineAmountToInvoice := "Line Amount"
                                    else
                                        LineAmountToInvoice :=
                                          Round("Line Amount" * "Qty. to Invoice" / Quantity, Currency1."Amount Rounding Precision");
                                    LineAmountToInvoiceDiscounted :=
                                      VATAmountLine."Invoice Discount Amount" * LineAmountToInvoice /
                                      VATAmountLine."Inv. Disc. Base Amount";
                                    TempVATAmountLineRemainder."Invoice Discount Amount" :=
                                      TempVATAmountLineRemainder."Invoice Discount Amount" + LineAmountToInvoiceDiscounted;
                                    InvDiscAmount :=
                                      Round(
                                        TempVATAmountLineRemainder."Invoice Discount Amount", Currency1."Amount Rounding Precision");
                                    TempVATAmountLineRemainder."Invoice Discount Amount" :=
                                      TempVATAmountLineRemainder."Invoice Discount Amount" - InvDiscAmount;
                                end;
                                if QtyType = QtyType::General then begin
                                    "Inv. Discount Amount" := InvDiscAmount;
                                    CalcInvDiscToInvoice();
                                end else
                                    "Inv. Disc. Amount to Invoice" := InvDiscAmount;
                            end else
                                InvDiscAmount := 0;
                            if QtyType = QtyType::General Then
                                if PurchaseHeader."Prices Including VAT" then begin
                                    if (VATAmountLine."Line Amount" - VATAmountLine."Invoice Discount Amount" = 0) or
                                       ("Line Amount" = 0)
                                    then begin
                                        VATAmount := 0;
                                        NewAmountIncludingVAT := 0;
                                    end else begin
                                        VATAmount :=
                                          TempVATAmountLineRemainder."VAT Amount" +
                                          VATAmountLine."VAT Amount" *
                                          ("Line Amount" - "Inv. Discount Amount") /
                                          (VATAmountLine."Line Amount" - VATAmountLine."Invoice Discount Amount");
                                        NewAmountIncludingVAT :=
                                          TempVATAmountLineRemainder."Amount Including VAT" +
                                          VATAmountLine."Amount Including VAT" *
                                          ("Line Amount" - "Inv. Discount Amount") /
                                          (VATAmountLine."Line Amount" - VATAmountLine."Invoice Discount Amount");
                                    end;
                                    NewAmount :=
                                      Round(NewAmountIncludingVAT, Currency1."Amount Rounding Precision") -
                                      Round(VATAmount, Currency1."Amount Rounding Precision");
                                    NewVATBaseAmount :=
                                      Round(
                                        NewAmount * (1 - PurchaseHeader."VAT Base Discount %" / 100),
                                        Currency1."Amount Rounding Precision");
                                end else begin
                                    if "VAT Calculation Type" = "VAT Calculation Type"::"Full VAT" then begin
                                        VATAmount := "Line Amount" - "Inv. Discount Amount";
                                        NewAmount := 0;
                                        NewVATBaseAmount := 0;
                                    end else begin
                                        NewAmount := "Line Amount" - "Inv. Discount Amount";
                                        NewVATBaseAmount :=
                                          Round(
                                            NewAmount * (1 - PurchaseHeader."VAT Base Discount %" / 100),
                                            Currency1."Amount Rounding Precision");
                                        if VATAmountLine."VAT Base" = 0 Then
                                            VATAmount := 0
                                        else
                                            VATAmount :=
                                              TempVATAmountLineRemainder."VAT Amount" +
                                              VATAmountLine."VAT Amount" * NewAmount / VATAmountLine."VAT Base";
                                    end;
                                    NewAmountIncludingVAT := NewAmount + Round(VATAmount, Currency1."Amount Rounding Precision");
                                end
                            else begin
                                if (VATAmountLine."Line Amount" - VATAmountLine."Invoice Discount Amount") = 0 Then
                                    VATDifference := 0
                                else
                                    VATDifference :=
                                      TempVATAmountLineRemainder."VAT Difference" +
                                      VATAmountLine."VAT Difference" * (LineAmountToInvoice - InvDiscAmount) /
                                      (VATAmountLine."Line Amount" - VATAmountLine."Invoice Discount Amount");
                                if LineAmountToInvoice = 0 Then
                                    "VAT Difference" := 0
                                else
                                    "VAT Difference" := Round(VATDifference, Currency1."Amount Rounding Precision");
                            end;

                            if QtyType = QtyType::General Then
                                UpdateBaseAmounts(NewAmount, Round(NewAmountIncludingVAT, Currency1."Amount Rounding Precision"), NewVATBaseAmount);
                            InitOutstanding();
                            if not ((Type = Type::"Charge (Item)") and ("Quantity Invoiced" <> "Qty. Assigned")) then begin
                                SetUpdateFromVAT(TRUE);
                                UpdateUnitCost();
                            end;
                            if Type = Type::"Charge (Item)" Then
                                UpdateItemChargeAssgnt();
                            Modify();
                            LineWasModified := true;

                            if ("Deferral Code" <> '') and (DeferralAmount <> GetDeferralAmount()) Then
                                UpdateDeferralAmounts();

                            TempVATAmountLineRemainder."Amount Including VAT" :=
                              NewAmountIncludingVAT - Round(NewAmountIncludingVAT, Currency1."Amount Rounding Precision");
                            TempVATAmountLineRemainder."VAT Amount" := VATAmount - NewAmountIncludingVAT + NewAmount;
                            TempVATAmountLineRemainder."VAT Difference" := VATDifference - "VAT Difference";
                            TempVATAmountLineRemainder.Modify();
                        end;
                    end;
                until PurchLine.Next() = 0;
        end;
    end;

#pragma warning disable AL0432
    /*procedure CalcVATAmountLines(QtyType: Option General,Invoicing,Shipping; var PurchaseHeader: Record "Purchase Header - Staging"; var PurchLine: Record "Purchase Line - Staging"; var VATAmountLine: Record "VAT Amount Line")
    var
        TempVATAmountLineRemainder: Record "VAT Amount Line" temporary;
#pragma warning restore AL0432
        TotalVATAmount: Decimal;
        QtyToHandle: Decimal;
        AmtToHandle: Decimal;
        RoundingLineInserted: Boolean;
    begin
        Currency.Initialize(PurchaseHeader."Currency Code");

        VATAmountLine.DeleteAll();

        // WITH PurchLine DO BEGIN
        if PurchLine.FindSet() then begin
            PurchLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchLine.SetRange("Document No.", PurchaseHeader."No.");
            if FindSet() Then
                repeat
                    if not ZeroAmountLine(QtyType) then begin
                        if (Type = Type::"G/L Account") and NOT "Prepayment Line" Then
                            RoundingLineInserted := ("No." = GetVPGInvRoundAcc(PurchaseHeader)) or RoundingLineInserted;
                        if "VAT Calculation Type" in
                           ["VAT Calculation Type"::"Reverse Charge VAT", "VAT Calculation Type"::"Sales Tax"]
                        Then
                            "VAT %" := 0;
                        if not VATAmountLine.Get(
                             "VAT Identifier", "VAT Calculation Type", "Tax Group Code", "Use Tax", "Line Amount" >= 0)
                        Then
                            // Dhaval Dangar
                            // VATAmountLine.InsertNewLine(
                            //   "VAT Identifier", "VAT Calculation Type", "Tax Group Code", "Use Tax", "VAT %", "Line Amount" >= 0, false);

                            // Dhaval Dangar

                        case QtyType of
                            QtyType::General:
                                // Dhaval Dangar
                                begin
                                    VATAmountLine.Quantity += PurchLine."Quantity (Base)";
                                    // NonDeductibleVAT.AddNonDedAmountsOfPurchLineToVATAmountLine(VATAmountLine, TempVATAmountLineRemainder, PurchLine, Currency, 1, 1);
                                    SumVATAmountLine(PurchaseHeader, PurchLine, VATAmountLine, QtyType, AmtToHandle, QtyToHandle);
                                end;
                            // begin
                            //     VATAmountLine.Quantity += "Quantity (Base)";
                            //     VATAmountLine.SumLine(
                            //       "Line Amount", "Inv. Discount Amount", "VAT Difference", "Allow Invoice Disc.", "Prepayment Line");
                            // end;
                            // Dhaval Dangar

                            QtyType::Invoicing:
                                begin
                                    case true of
                                        ("Document Type" IN ["Document Type"::Order, "Document Type"::Invoice]) and
                                      (not PurchaseHeader.Receive) and PurchaseHeader.Invoice and (not "Prepayment Line"):
                                            if "Receipt No." = '' then begin
                                                QtyToHandle := GetAbsMin("Qty. to Invoice", "Qty. Rcd. Not Invoiced");
                                                VATAmountLine.Quantity += GetAbsMin("Qty. to Invoice (Base)", "Qty. Rcd. Not Invoiced (Base)");
                                            end else begin
                                                QtyToHandle := "Qty. to Invoice";
                                                VATAmountLine.Quantity += "Qty. to Invoice (Base)";
                                            end;
                                        ("Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"]) and
                                      (not PurchaseHeader.Ship) and PurchaseHeader.Invoice:
                                            if "Return Shipment No." = '' then begin
                                                QtyToHandle := GetAbsMin("Qty. to Invoice", "Return Qty. Shipped Not Invd.");
                                                VATAmountLine.Quantity += GetAbsMin("Qty. to Invoice (Base)", "Ret. Qty. Shpd Not Invd.(Base)");
                                            end else begin
                                                QtyToHandle := "Qty. to Invoice";
                                                VATAmountLine.Quantity += "Qty. to Invoice (Base)";
                                            end;
                                        else begin
                                            QtyToHandle := "Qty. to Invoice";
                                            VATAmountLine.Quantity += "Qty. to Invoice (Base)";
                                        end;
                                    end;
                                    AmtToHandle := GetLineAmountToHandle(QtyToHandle);
                                    if PurchaseHeader."Invoice Discount Calculation" <> PurchaseHeader."Invoice Discount Calculation"::Amount Then
#pragma warning disable AL0432
                                        VATAmountLine.SumLine(
#pragma warning restore AL0432

                                          AmtToHandle, Round("Inv. Discount Amount" * QtyToHandle / Quantity, Currency."Amount Rounding Precision"),
                                          "VAT Difference", "Allow Invoice Disc.", "Prepayment Line")

                                    else
#pragma warning disable AL0432
                                        VATAmountLine.SumLine(
#pragma warning restore AL0432
                                          AmtToHandle, "Inv. Disc. Amount to Invoice", "VAT Difference", "Allow Invoice Disc.", "Prepayment Line");
                                end;
                            QtyType::Shipping:
                                begin
                                    if "Document Type" in
                                       ["Document Type"::"Return Order", "Document Type"::"Credit Memo"]
                                    then begin
                                        QtyToHandle := "Return Qty. to Ship";
                                        VATAmountLine.Quantity += "Return Qty. to Ship (Base)";
                                    end else begin
                                        QtyToHandle := "Qty. to Receive";
                                        VATAmountLine.Quantity += "Qty. to Receive (Base)";
                                    end;
                                    AmtToHandle := GetLineAmountToHandle(QtyToHandle);

                                    // Dhaval Dangar
                                    SumVATAmountLine(PurchaseHeader, PurchLine, VATAmountLine, QtyType, AmtToHandle, QtyToHandle);
                                    // VATAmountLine.SumLine(
                                    //   AmtToHandle, Round("Inv. Discount Amount" * QtyToHandle / Quantity, Currency."Amount Rounding Precision"),
                                    //   "VAT Difference", "Allow Invoice Disc.", "Prepayment Line");
                                    // Dhaval Dangar

                                end;
                            end;
                        TotalVATAmount += "Amount Including VAT" - Amount;
                    end;
                UNTIL PurchLine.Next() = 0;
        end;

        VATAmountLine.UpdateLines(
          TotalVATAmount, Currency, PurchaseHeader."Currency Factor", PurchaseHeader."Prices Including VAT",
          PurchaseHeader."VAT Base Discount %", PurchaseHeader."Tax Area Code", PurchaseHeader."Tax Liable", PurchaseHeader."Posting Date");

        if RoundingLineInserted and (TotalVATAmount <> 0) Then
            if VATAmountLine.Get(PurchLine."VAT Identifier", PurchLine."VAT Calculation Type",
                 PurchLine."Tax Group Code", PurchLine."Use Tax", PurchLine."Line Amount" >= 0)
            then begin
                VATAmountLine."VAT Amount" += TotalVATAmount;
                VATAmountLine."Amount Including VAT" += TotalVATAmount;
                VATAmountLine."Calculated VAT Amount" += TotalVATAmount;
                VATAmountLine.Modify();
            end;
    end;*/

    procedure UpdateWithWarehouseReceive()
    begin
        if Type = Type::Item Then
            case true of
                ("Document Type" in ["Document Type"::Quote, "Document Type"::Order]) and (Quantity >= 0):
                    if Location.RequireReceive("Location Code") Then
                        Validate("Qty. to Receive", 0)
                    else
                        Validate("Qty. to Receive", "Outstanding Quantity");
                ("Document Type" in ["Document Type"::Quote, "Document Type"::Order]) and (Quantity < 0):
                    if Location.RequireShipment("Location Code") Then
                        Validate("Qty. to Receive", 0)
                    else
                        Validate("Qty. to Receive", "Outstanding Quantity");
                ("Document Type" = "Document Type"::"Return Order") and (Quantity >= 0):
                    if Location.RequireShipment("Location Code") Then
                        Validate("Return Qty. to Ship", 0)
                    else
                        Validate("Return Qty. to Ship", "Outstanding Quantity");
                ("Document Type" = "Document Type"::"Return Order") and (Quantity < 0):
                    if Location.RequireReceive("Location Code") Then
                        Validate("Return Qty. to Ship", 0)
                    else
                        Validate("Return Qty. to Ship", "Outstanding Quantity");
            end;
        SetDefaultQuantity();
    end;

    local procedure CheckWarehouse()
    var
        Location2: Record Location;
        WhseSetup: Record "Warehouse Setup";
        ShowDialog: Option " ",Message,Error;
        DialogText: Text[50];
    begin
        if "Prod. Order No." <> '' Then
            exit;
        GetLocation("Location Code");
        if "Location Code" = '' then begin
            WhseSetup.Get();
            Location2."Require Shipment" := WhseSetup."Require Shipment";
            Location2."Require Pick" := WhseSetup."Require Pick";
            Location2."Require Receive" := WhseSetup."Require Receive";
            Location2."Require Put-away" := WhseSetup."Require Put-away";
        end else
            Location2 := Location;

        DialogText := Text033Lbl;
        if ("Document Type" in ["Document Type"::Order, "Document Type"::"Return Order"]) and
           Location2."Directed Put-away and Pick"
        then begin
            ShowDialog := ShowDialog::Error;
            if (("Document Type" = "Document Type"::Order) and (Quantity >= 0)) or
               (("Document Type" = "Document Type"::"Return Order") and (Quantity < 0))
            Then
                DialogText :=
                  DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Receive"))
            else
                DialogText :=
                  DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Shipment"));
        end else begin
            if (("Document Type" = "Document Type"::Order) and (Quantity >= 0) and
                (Location2."Require Receive" OR Location2."Require Put-away")) or
               (("Document Type" = "Document Type"::"Return Order") and (Quantity < 0) and
                (Location2."Require Receive" OR Location2."Require Put-away"))
            then begin
                if WhseValidateSourceLine.WhseLinesExist(
                     Database::"Purchase Line - Staging",
                     "Document Type".AsInteger(),
                     "Document No.",
                     "Line No.",
                     0,
                     Quantity)
                Then
                    ShowDialog := ShowDialog::Error
                else
                    if Location2."Require Receive" Then
                        ShowDialog := ShowDialog::Message;
                if Location2."Require Receive" Then
                    DialogText :=
                      DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Receive"))
                else begin
                    DialogText := Text034Lbl;
                    DialogText :=
                      DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Put-away"));
                end;
            end;

            if (("Document Type" = "Document Type"::Order) and (Quantity < 0) and
                (Location2."Require Shipment" or Location2."Require Pick")) or
               (("Document Type" = "Document Type"::"Return Order") and (Quantity >= 0) and
                (Location2."Require Shipment" or Location2."Require Pick"))
            then begin
                if WhseValidateSourceLine.WhseLinesExist(
                     Database::"Purchase Line - Staging",
                     "Document Type".AsInteger(),
                     "Document No.",
                     "Line No.",
                     0,
                     Quantity)
                Then
                    ShowDialog := ShowDialog::Error
                else
                    if Location2."Require Shipment" Then
                        ShowDialog := ShowDialog::Message;
                if Location2."Require Shipment" Then
                    DialogText :=
                      DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Shipment"))
                else begin
                    DialogText := Text034Lbl;
                    DialogText :=
                      DialogText + Location2.GetRequirementText(Location2.FieldNo("Require Pick"));
                end;
            end;
        end;

        case ShowDialog of
            ShowDialog::Message:
                Message(Text016Err + Text017Msg, DialogText, FieldCaption("Line No."), "Line No.");
            ShowDialog::Error:
                error(Text016Err, DialogText, FieldCaption("Line No."), "Line No.")
        end;

        HandleDedicatedBin(true);
    end;

    local procedure GetOverheadRateFCY(): Decimal
    var
        QtyPerUOM: Decimal;
    begin
        if "Prod. Order No." = '' Then
            QtyPerUOM := "Qty. per Unit of Measure"
        else begin
            GetItem();
            QtyPerUOM := UOMMgt.GetQtyPerUnitOfMeasure(Item, "Unit of Measure Code");
        END;

        exit(
          CurrExchRate.ExchangeAmtLCYToFCY(
            GetDate(), "Currency Code", "Overhead Rate" * QtyPerUOM, PurchHeader."Currency Factor"));
    end;

    procedure GetItemTranslation()
    var
        ItemTranslation: Record "Item Translation";
    begin
        GetPurchHeader();
        if ItemTranslation.Get("No.", "Variant Code", PurchHeader."Language Code") then begin
            Description := ItemTranslation.Description;
            "Description 2" := ItemTranslation."Description 2";
        end;
    end;

    local procedure GetGLSetup()
    begin
        if not GLSetupRead Then
            GLSetup.Get();
        GLSetupRead := true;
    end;

    local procedure GetPurchSetup()
    begin
        if not PurchSetupRead Then
            PurchSetup.Get();
        PurchSetupRead := true;
    end;

    procedure AdjustDateFormula(DateFormulatoAdjust: DateFormula): Text[30]
    begin
        if Format(DateFormulatoAdjust) <> '' Then
            exit(Format(DateFormulatoAdjust));
        Evaluate(DateFormulatoAdjust, '<0D>');
        exit(Format(DateFormulatoAdjust));
    end;

    local procedure GetLocation(LocationCode: Code[10])
    begin
        if LocationCode = '' Then
            Clear(Location)
        else
            if Location.Code <> LocationCode Then
                Location.Get(LocationCode);
    end;

    procedure RowID1(): Text[250]
    var
        ItemTrackingMgt: Codeunit "Item Tracking Management";
    begin
        exit(ItemTrackingMgt.ComposeRowID(Database::"Purchase Line - Staging", "Document Type".AsInteger(),
            "Document No.", '', 0, "Line No."));
    end;

    local procedure GetDefaultBin()
    var
        WMSManagement: Codeunit "WMS Management";
    begin
        if Type <> Type::Item Then
            exit;

        "Bin Code" := '';
        if "Drop Shipment" Then
            exit;

        if ("Location Code" <> '') and ("No." <> '') then begin
            GetLocation("Location Code");
            if Location."Bin Mandatory" and not Location."Directed Put-away and Pick" then begin
                WMSManagement.GetDefaultBin("No.", "Variant Code", "Location Code", "Bin Code");
                HandleDedicatedBin(false);
            end;
        end;
    end;

    procedure IsInbound(): Boolean
    begin
        case "Document Type" of
            "Document Type"::Order, "Document Type"::Invoice, "Document Type"::Quote, "Document Type"::"Blanket Order":
                exit("Quantity (Base)" > 0);
            "Document Type"::"Return Order", "Document Type"::"Credit Memo":
                exit("Quantity (Base)" < 0);
        end;

        exit(false);
    end;

    local procedure HandleDedicatedBin(IssueWarning: Boolean)
    var
        WhseIntegrationMgt: Codeunit "Whse. Integration Management";
    begin
        if not IsInbound() and ("Quantity (Base)" <> 0) Then
            WhseIntegrationMgt.CheckifBinDedicatedOnSrcDoc("Location Code", "Bin Code", IssueWarning);
    end;


    procedure CrossReferenceNoLookUp()
    var
        ItemCrossReference: Record "Item Reference";
    begin
        if Type = Type::Item then begin
            GetPurchHeader();
            ItemCrossReference.Reset();
            ItemCrossReference.SetCurrentKey("Reference Type", "Reference Type No.");
            ItemCrossReference.SetFilter(
              "Reference Type", '%1|%2',
              ItemCrossReference."Reference Type"::Vendor,
              ItemCrossReference."Reference Type"::" ");
            ItemCrossReference.SetFilter("Reference Type No.", '%1|%2', PurchHeader."Buy-from Vendor No.", '');
            if Page.RunModal(Page::"Item Reference List", ItemCrossReference) = Action::LookupOK then begin
                Validate("Cross-Reference No.", ItemCrossReference."Reference No.");
                //PurchPriceCalcMgt.FindPurchLinePrice(PurchHeader,Rec,FIELDNO("Cross-Reference No.")); //DAT001 - Commented
                //PurchPriceCalcMgt.FindPurchLineLineDisc(PurchHeader,Rec); //DAT001 - Commented
                Validate("Direct Unit Cost");
            end;
        end;
    end;

    procedure ItemExists(ItemNo: Code[20]): Boolean
    var
        Item2: Record Item;
    begin
        if Type = Type::Item Then
            if not Item2.Get(ItemNo) Then
                exit(false);
        exit(true);
    end;

    local procedure GetAbsMin(QtyToHandle: Decimal; QtyHandled: Decimal): Decimal
    begin
        if Abs(QtyHandled) < Abs(QtyToHandle) Then
            exit(QtyHandled);

        exit(QtyToHandle);
    end;

    local procedure CheckApplToItemLedgEntry(): Code[10]
    var
        ItemLedgEntry: Record "Item Ledger Entry";
        ApplyRec: Record "Item Application Entry";
        ItemTrackingLines: Page "Item Tracking Lines";
        ReturnedQty: Decimal;
        RemainingtobeReturnedQty: Decimal;
    begin
        if "Appl.-to Item Entry" = 0 Then
            exit;

        if "Receipt No." <> '' Then
            exit;

        TestField(Type, Type::Item);
        TestField(Quantity);
        if Signed(Quantity) > 0 Then
            TestField("Prod. Order No.", '');
        if "Document Type" IN ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] then begin
            if Quantity < 0 Then
                FieldError(Quantity, Text029Err);
        end else begin
            if Quantity > 0 Then
                FieldError(Quantity, Text030Err);
        end;
        ItemLedgEntry.Get("Appl.-to Item Entry");
        ItemLedgEntry.TestField(Positive, true);
        if ItemLedgEntry.TrackingExists Then
            error(Text040Err, ItemTrackingLines.Caption, FieldCaption("Appl.-to Item Entry"));

        ItemLedgEntry.TestField("Item No.", "No.");
        ItemLedgEntry.TestField("Variant Code", "Variant Code");

        // Track qty in both alternative and base UOM for better error checking and reporting
        if Abs("Quantity (Base)") > ItemLedgEntry.Quantity Then
            error(
              Text042Err,
              ItemLedgEntry.Quantity, ItemLedgEntry.FieldCaption("Document No."),
              ItemLedgEntry."Document No.");

        if "Document Type" in ["Document Type"::"Return Order", "Document Type"::"Credit Memo"] Then
            if Abs("Outstanding Qty. (Base)") > ItemLedgEntry."Remaining Quantity" then begin
                ReturnedQty := ApplyRec.Returned(ItemLedgEntry."Entry No.");
                RemainingtobeReturnedQty := ItemLedgEntry.Quantity - ReturnedQty;
                if not ("Qty. per Unit of Measure" = 0) then begin
                    ReturnedQty := Round(ReturnedQty / "Qty. per Unit of Measure", 0.00001);
                    RemainingtobeReturnedQty := Round(RemainingtobeReturnedQty / "Qty. per Unit of Measure", 0.00001);
                end;

                if ((("Qty. per Unit of Measure" = 0) and (RemainingtobeReturnedQty < Abs("Outstanding Qty. (Base)"))) or
                    (("Qty. per Unit of Measure" <> 0) and (RemainingtobeReturnedQty < Abs("Outstanding Quantity"))))
                Then
                    error(
                      Text035Err,
                      ReturnedQty, ItemLedgEntry.FieldCaption("Document No."),
                      ItemLedgEntry."Document No.", RemainingtobeReturnedQty);
            end;

        exit(ItemLedgEntry."Location Code");
    end;

    procedure CalcPrepaymentToDeduct()
    begin
        if ("Qty. to Invoice" <> 0) and ("Prepmt. Amt. Inv." <> 0) then begin
            GetPurchHeader();
            if ("Prepayment %" = 100) and not IsFinalInvoice() Then
                "Prepmt Amt to Deduct" := GetLineAmountToHandle("Qty. to Invoice")
            else
                "Prepmt Amt to Deduct" :=
                  Round(
                    ("Prepmt. Amt. Inv." - "Prepmt Amt Deducted") *
                    "Qty. to Invoice" / (Quantity - "Quantity Invoiced"), Currency."Amount Rounding Precision")
        end else
            "Prepmt Amt to Deduct" := 0
    end;

    procedure IsFinalInvoice(): Boolean
    begin
        EXIT("Qty. to Invoice" = Quantity - "Quantity Invoiced");
    end;

    procedure GetLineAmountToHandle(QtyToHandle: Decimal): Decimal
    var
        LineAmount: Decimal;
        LineDiscAmount: Decimal;
    begin
        if "Line Discount %" = 100 Then
            exit(0);

        GetPurchHeader();
        if "Prepmt Amt to Deduct" = 0 Then
            LineAmount := Round(QtyToHandle * "Direct Unit Cost", Currency."Amount Rounding Precision")
        else begin
            LineAmount := Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision");
            LineAmount := Round(QtyToHandle * LineAmount / Quantity, Currency."Amount Rounding Precision");
        end;

        if QtyToHandle <> Quantity Then
            LineDiscAmount := Round(LineAmount * "Line Discount %" / 100, Currency."Amount Rounding Precision")
        else
            LineDiscAmount := "Line Discount Amount";

        exit(LineAmount - LineDiscAmount);
    end;

    procedure JobTaskIsSet(): Boolean
    var
        JobTaskSet: Boolean;
    begin
        JobTaskSet := false;
        //OnBeforeJobTaskIsSet(Rec,JobTaskSet); //DAT001 - Commented

        exit(
          (("Job No." <> '') and ("Job Task No." <> '') and (Type IN [Type::"G/L Account", Type::Item])) or
          JobTaskSet);
    end;

    procedure CreateTempJobJnlLine(GetPrices: Boolean)
    begin
        GetPurchHeader();
        Clear(TempJobJnlLine);
        TempJobJnlLine.DontCheckStdCost();
        TempJobJnlLine.Validate("Job No.", "Job No.");
        TempJobJnlLine.Validate("Job Task No.", "Job Task No.");
        TempJobJnlLine.Validate("Posting Date", PurchHeader."Posting Date");
        TempJobJnlLine.SetCurrencyFactor("Job Currency Factor");
        if Type = Type::"G/L Account" Then
            TempJobJnlLine.Validate(Type, TempJobJnlLine.Type::"G/L Account")
        else
            TempJobJnlLine.Validate(Type, TempJobJnlLine.Type::Item);
        TempJobJnlLine.Validate("No.", "No.");
        TempJobJnlLine.Validate(Quantity, Quantity);
        TempJobJnlLine.Validate("Variant Code", "Variant Code");
        TempJobJnlLine.Validate("Unit of Measure Code", "Unit of Measure Code");

        if not GetPrices then begin
            if xRec."Line No." <> 0 then begin
                TempJobJnlLine."Unit Cost" := xRec."Unit Cost";
                TempJobJnlLine."Unit Cost (LCY)" := xRec."Unit Cost (LCY)";
                TempJobJnlLine."Unit Price" := xRec."Job Unit Price";
                TempJobJnlLine."Line Amount" := xRec."Job Line Amount";
                TempJobJnlLine."Line Discount %" := xRec."Job Line Discount %";
                TempJobJnlLine."Line Discount Amount" := xRec."Job Line Discount Amount";
            end else begin
                TempJobJnlLine."Unit Cost" := "Unit Cost";
                TempJobJnlLine."Unit Cost (LCY)" := "Unit Cost (LCY)";
                TempJobJnlLine."Unit Price" := "Job Unit Price";
                TempJobJnlLine."Line Amount" := "Job Line Amount";
                TempJobJnlLine."Line Discount %" := "Job Line Discount %";
                TempJobJnlLine."Line Discount Amount" := "Job Line Discount Amount";
            end;
            TempJobJnlLine.Validate("Unit Price");
        end else
            TempJobJnlLine.Validate("Unit Cost (LCY)", "Unit Cost (LCY)");

        //OnAfterCreateTempJobJnlLine(TempJobJnlLine,Rec,xRec,GetPrices,CurrFieldNo); //DAT001 - Commented
    end;

    procedure UpdateJobPrices()
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        if "Receipt No." = '' then begin
            "Job Unit Price" := TempJobJnlLine."Unit Price";
            "Job Total Price" := TempJobJnlLine."Total Price";
            "Job Unit Price (LCY)" := TempJobJnlLine."Unit Price (LCY)";
            "Job Total Price (LCY)" := TempJobJnlLine."Total Price (LCY)";
            "Job Line Amount (LCY)" := TempJobJnlLine."Line Amount (LCY)";
            "Job Line Disc. Amount (LCY)" := TempJobJnlLine."Line Discount Amount (LCY)";
            "Job Line Amount" := TempJobJnlLine."Line Amount";
            "Job Line Discount %" := TempJobJnlLine."Line Discount %";
            "Job Line Discount Amount" := TempJobJnlLine."Line Discount Amount";
        end else begin
            PurchRcptLine.Get("Receipt No.", "Receipt Line No.");
            "Job Unit Price" := PurchRcptLine."Job Unit Price";
            "Job Total Price" := PurchRcptLine."Job Total Price";
            "Job Unit Price (LCY)" := PurchRcptLine."Job Unit Price (LCY)";
            "Job Total Price (LCY)" := PurchRcptLine."Job Total Price (LCY)";
            "Job Line Amount (LCY)" := PurchRcptLine."Job Line Amount (LCY)";
            "Job Line Disc. Amount (LCY)" := PurchRcptLine."Job Line Disc. Amount (LCY)";
            "Job Line Amount" := PurchRcptLine."Job Line Amount";
            "Job Line Discount %" := PurchRcptLine."Job Line Discount %";
            "Job Line Discount Amount" := PurchRcptLine."Job Line Discount Amount";
        end;

        //OnAfterUpdateJobPrices(Rec,TempJobJnlLine,PurchRcptLine); //DAT001 - Commented
    end;

    procedure JobSetCurrencyFactor()
    begin
        GetPurchHeader();
        Clear(TempJobJnlLine);
        TempJobJnlLine.Validate("Job No.", "Job No.");
        TempJobJnlLine.Validate("Job Task No.", "Job Task No.");
        TempJobJnlLine.Validate("Posting Date", PurchHeader."Posting Date");
        "Job Currency Factor" := TempJobJnlLine."Currency Factor";
    end;

    procedure SetUpdateFromVAT(UpdateFromVAT2: Boolean)
    begin
        UpdateFromVAT := UpdateFromVAT2;
    end;

    procedure InitQtyToReceive2()
    begin
        "Qty. to Receive" := "Outstanding Quantity";
        "Qty. to Receive (Base)" := "Outstanding Qty. (Base)";

        "Qty. to Invoice" := MaxQtyToInvoice();
        "Qty. to Invoice (Base)" := MaxQtyToInvoiceBase();
        "VAT Difference" := 0;

        CalcInvDiscToInvoice();

        CalcPrepaymentToDeduct();

        if "Job Planning Line No." <> 0 Then
            Validate("Job Planning Line No.");
    end;

    procedure ClearQtyifBlank()
    begin
        if "Document Type" = "Document Type"::Order then begin
            GetPurchSetup();
            if PurchSetup."Default Qty. to Receive" = PurchSetup."Default Qty. to Receive"::Blank then begin
                "Qty. to Receive" := 0;
                "Qty. to Receive (Base)" := 0;
            end;
        end;
    end;

    procedure ShowLineComments()
    var
        PurchCommentLine: Record "Purch. Comment Line";
    begin
        TestField("Document No.");
        TestField("Line No.");
        PurchCommentLine.ShowComments("Document Type".AsInteger(), "Document No.", "Line No.");
    end;

    procedure SetDefaultQuantity()
    begin
        GetPurchSetup();
        if PurchSetup."Default Qty. to Receive" = PurchSetup."Default Qty. to Receive"::Blank then begin
            if ("Document Type" = "Document Type"::Order) or ("Document Type" = "Document Type"::Quote) then begin
                "Qty. to Receive" := 0;
                "Qty. to Receive (Base)" := 0;
                "Qty. to Invoice" := 0;
                "Qty. to Invoice (Base)" := 0;
            end;
            if "Document Type" = "Document Type"::"Return Order" then begin
                "Return Qty. to Ship" := 0;
                "Return Qty. to Ship (Base)" := 0;
                "Qty. to Invoice" := 0;
                "Qty. to Invoice (Base)" := 0;
            end;
        end;

        //OnAfterSetDefaultQuantity(Rec,xRec); //DAT001 - Commented
    end;

    procedure UpdatePrePaymentAmounts()
    var
        ReceiptLine: Record "Purch. Rcpt. Line";
        PurchOrderLine: Record "Purchase Line - Staging";
        PurchOrderHeader: Record "Purchase Header - Staging";
    begin
        if ("Document Type" <> "Document Type"::Invoice) or ("Prepayment %" = 0) Then
            exit;

        if not ReceiptLine.Get("Receipt No.", "Receipt Line No.") then begin
            "Prepmt Amt to Deduct" := 0;
            "Prepmt VAT Diff. to Deduct" := 0;
        end else
            if PurchOrderLine.Get(PurchOrderLine."Document Type"::Order, ReceiptLine."Order No.", ReceiptLine."Order Line No.") then begin
                if ("Prepayment %" = 100) and (Quantity <> PurchOrderLine.Quantity - PurchOrderLine."Quantity Invoiced") Then
                    "Prepmt Amt to Deduct" := "Line Amount"
                else
                    "Prepmt Amt to Deduct" :=
                      Round((PurchOrderLine."Prepmt. Amt. Inv." - PurchOrderLine."Prepmt Amt Deducted") *
                        Quantity / (PurchOrderLine.Quantity - PurchOrderLine."Quantity Invoiced"), Currency."Amount Rounding Precision");
                "Prepmt VAT Diff. to Deduct" := "Prepayment VAT Difference" - "Prepmt VAT Diff. Deducted";
                PurchOrderHeader.GET(PurchOrderHeader."Document Type"::Order, PurchOrderLine."Document No.");
            end else begin
                "Prepmt Amt to Deduct" := 0;
                "Prepmt VAT Diff. to Deduct" := 0;
            end;

        GetPurchHeader();
        PurchHeader.TestField("Prices Including VAT", PurchOrderHeader."Prices Including VAT");
        if PurchHeader."Prices Including VAT" then begin
            "Prepmt. Amt. Incl. VAT" := "Prepmt Amt to Deduct";
            "Prepayment Amount" :=
              Round(
                "Prepmt Amt to Deduct" / (1 + ("Prepayment VAT %" / 100)),
                Currency."Amount Rounding Precision");
        end else begin
            "Prepmt. Amt. Incl. VAT" :=
              Round(
                "Prepmt Amt to Deduct" * (1 + ("Prepayment VAT %" / 100)),
                Currency."Amount Rounding Precision");
            "Prepayment Amount" := "Prepmt Amt to Deduct";
        end;
        "Prepmt. Line Amount" := "Prepmt Amt to Deduct";
        "Prepmt. Amt. Inv." := "Prepmt. Line Amount";
        "Prepmt. VAT Base Amt." := "Prepayment Amount";
        "Prepmt. Amount Inv. Incl. VAT" := "Prepmt. Amt. Incl. VAT";
        "Prepmt Amt Deducted" := 0;
    end;

    procedure SetVendorItemNo()
    var
        ItemVend: Record "Item Vendor";
    begin
        GetItem();
        ItemVend.Init();
        ItemVend."Vendor No." := "Buy-from Vendor No.";
        ItemVend."Variant Code" := "Variant Code";
        Item.FindItemVend(ItemVend, "Location Code");
        Validate("Vendor Item No.", ItemVend."Vendor Item No.");
    end;

    procedure ZeroAmountLine(QtyType: Option General,Invoicing,Shipping): Boolean
    begin
        if Type = Type::" " Then
            exit(true);
        if Quantity = 0 Then
            exit(true);
        if "Direct Unit Cost" = 0 Then
            exit(true);
        if QtyType = QtyType::Invoicing Then
            if "Qty. to Invoice" = 0 Then
                exit(true);
        exit(false);
    end;

    procedure FilterLinesWithItemToPlan(var Item_Rec: Record Item; DocumentType: Option)
    begin
        Reset();
        SetCurrentKey("Document Type", Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Expected Receipt Date");
        SetRange("Document Type", DocumentType);
        SetRange(Type, Type::Item);
        SetRange("No.", Item_Rec."No.");
        SetFilter("Variant Code", Item_Rec.GetFilter("Variant Filter"));
        SetFilter("Location Code", Item_Rec.GetFilter("Location Filter"));
        SetFilter("Drop Shipment", Item_Rec.GetFilter("Drop Shipment Filter"));
        SetFilter("Expected Receipt Date", Item_Rec.GetFilter("Date Filter"));
        SetFilter("Shortcut Dimension 1 Code", Item_Rec.GetFilter("Global Dimension 1 Filter"));
        SetFilter("Shortcut Dimension 2 Code", Item_Rec.GetFilter("Global Dimension 2 Filter"));
        SetFilter("Outstanding Qty. (Base)", '<>0');
    end;

    procedure FindLinesWithItemToPlan(var Item_Rec: Record Item; DocumentType: Option): Boolean
    begin
        FilterLinesWithItemToPlan(Item_Rec, DocumentType);
        exit(find('-'));
    end;

    procedure LinesWithItemToPlanExist(var Item_Rec: Record Item; DocumentType: Option): Boolean
    begin
        FilterLinesWithItemToPlan(Item_Rec, DocumentType);
        exit(not IsEmpty);
    end;

    procedure GetVPGInvRoundAcc(var PurchaseHeader: Record "Purchase Header - Staging"): Code[20]
    var
        Vendor: Record Vendor;
        VendorPostingGroup: Record "Vendor Posting Group";
    begin
        GetPurchSetup();
        if PurchSetup."Invoice Rounding" Then
            if Vendor.Get(PurchaseHeader."Pay-to Vendor No.") Then
                VendorPostingGroup.Get(Vendor."Vendor Posting Group");

        exit(VendorPostingGroup."Invoice Rounding Account");
    end;

    local procedure CheckReceiptRelation()
    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
    begin
        PurchRcptLine.Get("Receipt No.", "Receipt Line No.");
        if (Quantity * PurchRcptLine."Qty. Rcd. Not Invoiced") < 0 Then
            FieldError("Qty. to Invoice", Text051Err);
        if Abs(Quantity) > Abs(PurchRcptLine."Qty. Rcd. Not Invoiced") Then
            error(Text052Err, PurchRcptLine."Document No.");
    end;

    local procedure CheckRetShptRelation()
    var
        ReturnShptLine: Record "Return Shipment Line";
    begin
        ReturnShptLine.Get("Return Shipment No.", "Return Shipment Line No.");
        if (Quantity * (ReturnShptLine.Quantity - ReturnShptLine."Quantity Invoiced")) < 0 Then
            FieldError("Qty. to Invoice", Text053Err);
        if Abs(Quantity) > Abs(ReturnShptLine.Quantity - ReturnShptLine."Quantity Invoiced") Then
            error(Text054Err, ReturnShptLine."Document No.");
    end;

    local procedure VerifyItemLineDim()
    begin
        if IsReceivedShippedItemDimChanged() Then
            ConfirmReceivedShippedItemDimChange();
    end;

    procedure IsReceivedShippedItemDimChanged(): Boolean
    begin
        exit(("Dimension Set ID" <> xRec."Dimension Set ID") and (Type = Type::Item) and
          (("Qty. Rcd. Not Invoiced" <> 0) or ("Return Qty. Shipped Not Invd." <> 0)));
    end;

    procedure ConfirmReceivedShippedItemDimChange(): Boolean
    begin
        if not Confirm(Text049Lbl, true, TableCaption) Then
            error(Text050Err);

        exit(true);
    end;

    procedure InitType()
    begin
        if "Document No." <> '' then begin
            if not PurchHeader.Get("Document Type", "Document No.") Then
                exit;
            if (PurchHeader.Status = PurchHeader.Status::Released) and
               (xRec.Type in [xRec.Type::Item, xRec.Type::"Fixed Asset"])
            Then
                Type := Type::" "
            else
                Type := xRec.Type;
        end;
    end;

    local procedure CheckWMS()
    begin
        if CurrFieldNo <> 0 Then
            CheckLocationOnWMS();
    end;

    procedure CheckLocationOnWMS()
    var
        DialogText: Text;
    begin
        if Type = Type::Item then begin
            DialogText := Text033Lbl;
            if "Quantity (Base)" <> 0 Then
                case "Document Type" of
                    "Document Type"::Invoice:
                        if "Receipt No." = '' Then
                            if Location.Get("Location Code") and Location."Directed Put-away and Pick" then begin
                                DialogText += Location.GetRequirementText(Location.FieldNo("Require Receive"));
                                error(Text016Err, DialogText, FieldCaption("Line No."), "Line No.");
                            end;
                    "Document Type"::"Credit Memo":
                        if "Return Shipment No." = '' Then
                            if Location.Get("Location Code") and Location."Directed Put-away and Pick" then begin
                                DialogText += Location.GetRequirementText(Location.FieldNo("Require Shipment"));
                                error(Text016Err, DialogText, FieldCaption("Line No."), "Line No.");
                            end;
                end;
        end;
    end;

    procedure IsServiceItem(): Boolean
    begin
        if Type <> Type::Item Then
            exit(false);
        if "No." = '' Then
            exit(false);
        GetItem();
        exit(Item.Type = Item.Type::Service);
    end;

    local procedure ReservEntryExist(): Boolean
    var
        NewReservEntry: Record "Reservation Entry";
    begin
        //ReservePurchLine.FilterReservFor(NewReservEntry,Rec); //DAT001 - Commented
        NewReservEntry.SetRange("Reservation Status", NewReservEntry."Reservation Status"::Reservation,
          NewReservEntry."Reservation Status"::Tracking);

        exit(not NewReservEntry.IsEmpty);
    end;

    local procedure ValidateReturnReasonCode(CallingFieldNo: Integer)
    var
        ReturnReason: Record "Return Reason";
    begin
        if CallingFieldNo = 0 Then
            exit;
        if "Return Reason Code" = '' Then
            UpdateDirectUnitCost(CallingFieldNo);

        if ReturnReason.Get("Return Reason Code") then begin
            if (CallingFieldNo <> FieldNo("Location Code")) and (ReturnReason."Default Location Code" <> '') Then
                Validate("Location Code", ReturnReason."Default Location Code");
            if ReturnReason."Inventory Value Zero" Then
                Validate("Direct Unit Cost", 0)
            else
                UpdateDirectUnitCost(CallingFieldNo);
        end;
    end;

    local procedure UpdateDimensionsFromJobTask()
    var
        SourceCodeSetup: Record "Source Code Setup";
        DimSetArrID: array[10] of Integer;
        DimValue1: Code[20];
        DimValue2: Code[20];
    begin
        SourceCodeSetup.Get();
        DimSetArrID[1] := "Dimension Set ID";
        DimSetArrID[2] :=
          DimMgt.CreateDimSetFromJobTaskDim("Job No.",
            "Job Task No.", DimValue1, DimValue2);
        //DimMgt.CreateDimForPurchLineWithHigherPriorities(
        //Rec,CurrFieldNo,DimSetArrID[3],DimValue1,DimValue2,SourceCodeSetup.Purchases,DATABASE::Job); //DAT001 - Commented

        "Dimension Set ID" :=
          DimMgt.GetCombinedDimensionSetID(
            DimSetArrID, DimValue1, DimValue2);

        "Shortcut Dimension 1 Code" := DimValue1;
        "Shortcut Dimension 2 Code" := DimValue2;
    end;

    local procedure UpdateItemCrossRef()
    begin
        //DistIntegration.EnterPurchaseItemCrossRef(Rec); //DAT001 - Commented
        UpdateICPartner();
    end;

    local procedure UpdateItemReference()
    begin
        UpdateItemCrossRef();
        if Type <> Type::Item Then
            exit;

        if "Cross-Reference No." = '' Then
            SetVendorItemNo()
        else
            Validate("Vendor Item No.", "Cross-Reference No.");
    end;

    local procedure UpdateICPartner()
    var
        ICPartner: Record "IC Partner";
        ItemCrossReference: Record "Item Reference";
    begin
        if PurchHeader."Send IC Document" and (PurchHeader."IC Direction" = PurchHeader."IC Direction"::Outgoing) Then
            case Type of
                Type::" ":
                    begin
                        // "IC Partner Ref. Type" := Type;
                        "IC Partner Ref. Type" := "IC Partner Ref. Type"::" ";
                        "IC Partner Reference" := "No.";
                    end;
                Type::"Charge (Item)":
                    begin
                        // "IC Partner Ref. Type" := Type;
                        "IC Partner Ref. Type" := "IC Partner Ref. Type"::"Charge (Item)";
                        "IC Partner Reference" := "No.";
                    end;
                Type::"G/L Account":
                    begin
                        // "IC Partner Ref. Type" := Type;
                        "IC Partner Ref. Type" := "IC Partner Ref. Type"::"G/L Account";
                        "IC Partner Reference" := GLAcc."Default IC Partner G/L Acc. No";
                    end;
                Type::Item:
                    begin
                        ICPartner.Get(PurchHeader."Buy-from IC Partner Code");
                        case ICPartner."Outbound Purch. Item No. Type" of
                            ICPartner."Outbound Purch. Item No. Type"::"Common Item No.":
                                Validate("IC Partner Ref. Type", "IC Partner Ref. Type"::"Common Item No.");
                            ICPartner."Outbound Purch. Item No. Type"::"Internal No.",
                            ICPartner."Outbound Purch. Item No. Type"::"Cross Reference":
                                begin
                                    if ICPartner."Outbound Purch. Item No. Type" = ICPartner."Outbound Purch. Item No. Type"::"Internal No." Then
                                        Validate("IC Partner Ref. Type", "IC Partner Ref. Type"::Item)
                                    else
                                        Validate("IC Partner Ref. Type", "IC Partner Ref. Type"::"Cross Reference");
                                    ItemCrossReference.SetRange("Reference Type", ItemCrossReference."Reference Type"::Vendor);
                                    ItemCrossReference.SetRange("Reference Type No.", "Buy-from Vendor No.");
                                    ItemCrossReference.SetRange("Item No.", "No.");
                                    ItemCrossReference.SetRange("Variant Code", "Variant Code");
                                    ItemCrossReference.SetRange("Unit of Measure", "Unit of Measure Code");
                                    if ItemCrossReference.FindFirst() Then
                                        "IC Partner Reference" := ItemCrossReference."Reference No."
                                    else
                                        "IC Partner Reference" := "No.";
                                end;
                            ICPartner."Outbound Purch. Item No. Type"::"Vendor Item No.":
                                begin
                                    "IC Partner Ref. Type" := "IC Partner Ref. Type"::"Vendor Item No.";
                                    "IC Partner Reference" := "Vendor Item No.";
                                end;
                        end;
                    end;
                Type::"Fixed Asset":
                    begin
                        "IC Partner Ref. Type" := "IC Partner Ref. Type"::" ";
                        "IC Partner Reference" := '';
                    end;
            end;
    end;

    local procedure CalcTotalAmtToAssign(TotalQtyToAssign: Decimal) TotalAmtToAssign: Decimal
    begin
        TotalAmtToAssign := ("Line Amount" - "Inv. Discount Amount") * TotalQtyToAssign / Quantity;

        if PurchHeader."Prices Including VAT" Then
            TotalAmtToAssign := TotalAmtToAssign / (1 + "VAT %" / 100) - "VAT Difference";

        TotalAmtToAssign := Round(TotalAmtToAssign, Currency."Amount Rounding Precision");
    end;

    procedure HasTypeToFillMandatoryFields(): Boolean
    begin
        exit(Type <> Type::" ");
    end;

    procedure GetDeferralAmount() DeferralAmount: Decimal
    begin
        if "VAT Base Amount" <> 0 Then
            DeferralAmount := "VAT Base Amount"
        else
            DeferralAmount := "Line Amount" - "Inv. Discount Amount";
    end;

    local procedure UpdateDeferralAmounts()
    var
        DeferralPostDate: Date;
        AdjustStartDate: Boolean;
    begin
        GetPurchHeader();
        DeferralPostDate := PurchHeader."Posting Date";
        AdjustStartDate := true;
        if "Document Type" = "Document Type"::"Return Order" then begin
            if "Returns Deferral Start Date" = 0D Then
                "Returns Deferral Start Date" := PurchHeader."Posting Date";
            DeferralPostDate := "Returns Deferral Start Date";
            AdjustStartDate := false;
        end;

        DeferralUtilities.RemoveOrSetDeferralSchedule(
          "Deferral Code", GetPurchDeferralDocType(), '', '',
          "Document Type".AsInteger(), "Document No.", "Line No.",
          GetDeferralAmount(), DeferralPostDate, Description, PurchHeader."Currency Code", AdjustStartDate);
    end;

    procedure ShowDeferrals(PostingDate: Date; CurrencyCode: Code[10]): Boolean
    begin
        exit(DeferralUtilities.OpenLineScheduleEdit(
            "Deferral Code", GetPurchDeferralDocType(), '', '',
            "Document Type".AsInteger(), "Document No.", "Line No.",
            GetDeferralAmount(), PostingDate, Description, CurrencyCode));
    end;

    local procedure InitDeferralCode()
    begin
        if "Document Type" in
           ["Document Type"::Order, "Document Type"::Invoice, "Document Type"::"Credit Memo", "Document Type"::"Return Order"]
        Then
            case Type of
                Type::"G/L Account":
                    Validate("Deferral Code", GLAcc."Default Deferral Template Code");
                Type::Item:
                    Validate("Deferral Code", Item."Default Deferral Template Code");
            end;
    end;

    procedure DefaultDeferralCode()
    begin
        case Type of
            Type::"G/L Account":
                begin
                    GLAcc.Get("No.");
                    InitDeferralCode();
                end;
            Type::Item:
                begin
                    GetItem();
                    InitDeferralCode();
                end;
        end;
    end;

    procedure IsCreditDocType(): Boolean
    begin
        EXIT("Document Type" IN ["Document Type"::"Return Order", "Document Type"::"Credit Memo"]);
    end;

    procedure IsInvoiceDocType(): Boolean
    begin
        exit("Document Type" in ["Document Type"::Order, "Document Type"::Invoice]);
    end;

    local procedure IsReceivedFromOcr(): Boolean
    var
        IncomingDocument: Record "Incoming Document";
    begin
        GetPurchHeader();
        if not IncomingDocument.Get(PurchHeader."Incoming Document Entry No.") Then
            exit(false);
        exit(IncomingDocument."OCR Status" = IncomingDocument."OCR Status"::Success);
    end;

    local procedure TestReturnFieldsZero()
    begin
        TestField("Return Qty. Shipped Not Invd.", 0);
        TestField("Return Qty. Shipped", 0);
        TestField("Return Shipment No.", '');
    end;

    procedure CanEditUnitOfMeasureCode(): Boolean
    var
        ItemUnitOfMeasure: Record "Item Unit of Measure";
    begin
        if (Type = Type::Item) and ("No." <> '') then begin
            ItemUnitOfMeasure.SetRange("Item No.", "No.");
            exit(ItemUnitOfMeasure.Count > 1);
        end;
        exit(true);
    end;

    procedure TestItemFields(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    begin
        TestField(Type, Type::Item);
        TestField("No.", ItemNo);
        TestField("Variant Code", VariantCode);
        TestField("Location Code", LocationCode);
    end;



    procedure ClearPurchaseHeader()
    begin
        clear(PurchHeader);
    end;

    procedure FormatType(): Text[20]
    begin
        if Type = Type::" " Then
            exit(CommentLbl);

        exit(format(Type));
    end;


    procedure RenameNo(LineType: Option; OldNo: Code[20]; NewNo: Code[20])
    begin
        Reset();
        SetRange(Type, LineType);
        SetRange("No.", OldNo);
        ModifyAll("No.", NewNo, true);
    end;

    local procedure UpdateLineDiscPct()
    var
        LineDiscountPct: Decimal;
    begin
        if Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") <> 0 then begin
            LineDiscountPct := Round(
                "Line Discount Amount" / Round(Quantity * "Direct Unit Cost", Currency."Amount Rounding Precision") * 100,
                0.00001);
            if not (LineDiscountPct in [0 .. 100]) Then
                error(LineDiscountPctErr);
            "Line Discount %" := LineDiscountPct;
        end else
            "Line Discount %" := 0;
    end;

    local procedure UpdateBaseAmounts(NewAmount: Decimal; NewAmountIncludingVAT: Decimal; NewVATBaseAmount: Decimal)
    begin
        Amount := NewAmount;
        "Amount Including VAT" := NewAmountIncludingVAT;
        "VAT Base Amount" := NewVATBaseAmount;
        if not PurchHeader."Prices Including VAT" and (Amount > 0) and (Amount < "Prepmt. Line Amount") Then
            "Prepmt. Line Amount" := Amount;
        if PurchHeader."Prices Including VAT" and ("Amount Including VAT" > 0) and ("Amount Including VAT" < "Prepmt. Line Amount") Then
            "Prepmt. Line Amount" := "Amount Including VAT";
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignFieldsForNo(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; PurchHeader: Record "Purchase Header - Staging")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignHeaderValues(var PurchLine: Record "Purchase Line - Staging"; PurchHeader: Record "Purchase Header - Staging")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignStdTxtValues(var PurchLine: Record "Purchase Line - Staging"; StandardText: Record "Standard Text")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignGLAccountValues(var PurchLine: Record "Purchase Line - Staging"; GLAccount: Record "G/L Account")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignItemValues(var PurchLine: Record "Purchase Line - Staging"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignItemChargeValues(var PurchLine: Record "Purchase Line - Staging"; ItemCharge: Record "Item Charge")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignFixedAssetValues(var PurchLine: Record "Purchase Line - Staging"; FixedAsset: Record "Fixed Asset")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterAssignItemUOM(var PurchLine: Record "Purchase Line - Staging"; Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateDirectUnitCost(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateDirectUnitCost(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; CalledByFieldNo: Integer; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeVerifyReservedQty(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; CalledByFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitOutstandingAmount(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; PurchHeader: Record "Purchase Header - Staging"; Currency: Record Currency)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitQtyToInvoice(var PurchLine: Record "Purchase Line - Staging"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitQtyToShip(var PurchLine: Record "Purchase Line - Staging"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitQtyToReceive(var PurchLine: Record "Purchase Line - Staging"; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetDefaultQuantity(var PurchLine: Record "Purchase Line - Staging"; var xPurchLine: Record "Purchase Line - Staging")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateAmounts(var PurchLine: Record "Purchase Line - Staging")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateUnitCost(var PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; PurchHeader: Record "Purchase Header - Staging"; Item: Record Item; StockkeepingUnit: Record "Stockkeeping Unit"; Currency: Record Currency; GLSetup: Record "General Ledger Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateJobPrices(var PurchLine: Record "Purchase Line - Staging"; JobJnlLine: Record "Job Journal Line"; PurchRcptLine: Record "Purch. Rcpt. Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeJobTaskIsSet(PurchLine: Record "Purchase Line - Staging"; var IsJobLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateTempJobJnlLine(var JobJournalLine: Record "Job Journal Line"; PurchLine: Record "Purchase Line - Staging"; xPurchLine: Record "Purchase Line - Staging"; GetPrices: Boolean; CurrFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateTypeOnCopyFromTempPurchLine(var PurchLine: Record "Purchase Line - Staging"; TempPurchaseLine: Record "Purchase Line - Staging" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnValidateNoOnCopyFromTempPurchLine(var PurchLine: Record "Purchase Line - Staging"; TempPurchaseLine: Record "Purchase Line - Staging" temporary)
    begin
    end;


    procedure AssignedItemCharge(): Boolean
    begin
        exit((Type = Type::"Charge (Item)") and ("No." <> '') and ("Qty. to Assign" < Quantity));
    end;

    local procedure AssignVATSetupFields()
    var
        CustomizedVATSetup: Record "Customized VAT Setup";
    begin
        CustomizedVATSetup.Reset();
        CustomizedVATSetup.SetRange("Tax Area Code", "Tax Area Code");
        CustomizedVATSetup.SetRange("Tax Group Code", "Tax Group Code");
        CustomizedVATSetup.SetFilter("From Date", '<=%1', PurchHeader."Posting Date");
        if CustomizedVATSetup.FindFirst() then begin
            "Reverse VAT Percentage" := CustomizedVATSetup."Reverse VAT percentage";
            "Base Percentage" := CustomizedVATSetup."Base Percentage";
            "VAT Calculation Based" := CustomizedVATSetup.Calculation;
            "Fixed Amount VAT" := CustomizedVATSetup."Fixed Amount";
        end;
    end;

    procedure GetPurchDeferralDocType(): Integer;
    var
        DeferralHeader: Record "Deferral Header";
    begin
        exit(DeferralHeader."Deferral Doc. Type"::Purchase.AsInteger());
    end;

    procedure TypeToTableID3(PurchaseLineStagingType: Enum "Purchase Line - Staging Type"): Integer;
    begin
        Case PurchaseLineStagingType of
            PurchaseLineStagingType::" ":
                exit(0);
            PurchaseLineStagingType::"G/L Account":
                exit(Database::"G/L Account");
            PurchaseLineStagingType::Item:
                exit(Database::Item);
            PurchaseLineStagingType::Resource:
                exit(Database::Resource);
            PurchaseLineStagingType::"Fixed Asset":
                EXIT(Database::"Fixed Asset");
            PurchaseLineStagingType::"Charge (Item)":
                exit(Database::"Item Charge");
        end;
    end;

#pragma warning disable AL0432
    local procedure SumVATAmountLine(var PurchaseHeader: Record "Purchase Header - Staging"; var PurchaseLine: Record "Purchase Line - Staging"; var VATAmountLine: Record "VAT Amount Line"; QtyType: Option General,Invoicing,Shipping; AmtToHandle: Decimal; QtyToHandle: Decimal)
#pragma warning restore AL0432
    begin
        case QtyType of
            QtyType::General:
                begin
                    VATAmountLine."Line Amount" += PurchaseLine."Line Amount";
                    if PurchaseLine."Allow Invoice Disc." then
                        VATAmountLine."Inv. Disc. Base Amount" += PurchaseLine."Line Amount";
                    VATAmountLine."Invoice Discount Amount" += PurchaseLine."Inv. Discount Amount";
                end;
            QtyType::Invoicing:
                if PurchaseHeader."Invoice Discount Calculation" <> PurchaseHeader."Invoice Discount Calculation"::Amount then begin
                    VATAmountLine."Line Amount" += AmtToHandle;
                    if PurchaseLine."Allow Invoice Disc." then
                        VATAmountLine."Inv. Disc. Base Amount" += AmtToHandle;
                    VATAmountLine."Invoice Discount Amount" += Round(PurchaseLine."Inv. Discount Amount" * QtyToHandle / PurchaseLine.Quantity, Currency."Amount Rounding Precision");
                end else begin
                    VATAmountLine."Line Amount" += AmtToHandle;
                    if PurchaseLine."Allow Invoice Disc." then
                        VATAmountLine."Inv. Disc. Base Amount" += AmtToHandle;
                    VATAmountLine."Invoice Discount Amount" += PurchaseLine."Inv. Disc. Amount to Invoice";
                end;
            QtyType::Shipping:
                begin
                    VATAmountLine."Line Amount" += AmtToHandle;
                    if PurchaseLine."Allow Invoice Disc." then
                        VATAmountLine."Inv. Disc. Base Amount" += AmtToHandle;
                    VATAmountLine."Invoice Discount Amount" += Round(PurchaseLine."Inv. Discount Amount" * QtyToHandle / PurchaseLine.Quantity, Currency."Amount Rounding Precision");
                end;
        end;
        VATAmountLine."VAT Difference" += PurchaseLine."VAT Difference";
        if PurchaseLine."Prepayment Line" then
            VATAmountLine."Includes Prepayment" := true;
        VATAmountLine.Modify();
    end;

    local procedure SendBlockedItemNotification()
    var
        NotificationLifecycleMgt: Codeunit "Notification Lifecycle Mgt.";
        NotificationToSend: Notification;
        BlockedItemNotificationMsg: Label 'Item %1 is blocked, but it is allowed on this type of document.', Comment = '%1 is Item No.';
    begin
        NotificationToSend.Id := GetBlockedItemNotificationID();
        NotificationToSend.Recall();
        NotificationToSend.Message := StrSubstNo(BlockedItemNotificationMsg, "No.");
        NotificationLifecycleMgt.SendNotification(NotificationToSend, RecordId);
    end;

    local procedure GetBlockedItemNotificationID(): Guid
    begin
        exit('963A9FD3-11E8-4CAA-BE3A-7F8CEC9EF8EC');
    end;

    local procedure UpdateUnitPriceLCYFromItem(Item: Record Item)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateUnitPriceLCYFromItem(Rec, Item, CurrFieldNo, IsHandled);
        if IsHandled then
            exit;

        "Unit Price (LCY)" := Item."Unit Price";
    end;

    procedure IsInventoriableItem(): Boolean
    var
        Item: Record Item;
    begin
        if Type <> Type::Item then
            exit(false);
        if "No." = '' then
            exit(false);
        Item.SetLoadFields(Type);
        GetItem(Item);
        exit(Item.IsInventoriableType());
    end;

    procedure CreateDimFromDefaultDim(FieldNo: Integer)
    var
        DefaultDimSource: List of [Dictionary of [Integer, Code[20]]];
        IsHandled: Boolean;
    begin
        InitDefaultDimensionSources(DefaultDimSource, FieldNo);
        if DimMgt.IsDefaultDimDefinedForTable(GetTableValuePair(FieldNo)) then
            CreateDim(DefaultDimSource);
    end;

    local procedure InitDefaultDimensionSources(var DefaultDimSource: List of [Dictionary of [Integer, Code[20]]]; FieldNo: Integer)
    begin
        DimMgt.AddDimSource(DefaultDimSource, DimMgt.PurchLineTypeToTableID(Rec.Type), Rec."No.", FieldNo = Rec.FieldNo("No."));
    end;

    procedure GetTableValuePair(FieldNo: Integer) TableValuePair: Dictionary of [Integer, Code[20]]
    begin
        case true of
            FieldNo = Rec.FieldNo("No."):
                TableValuePair.Add(DimMgt.PurchLineTypeToTableID(Type), Rec."No.");
            FieldNo = Rec.FieldNo("Responsibility Center"):
                TableValuePair.Add(Database::"Responsibility Center", Rec."Responsibility Center");
            FieldNo = Rec.FieldNo("Job No."):
                TableValuePair.Add(Database::Job, Rec."Job No.");
            FieldNo = Rec.FieldNo("Location Code"):
                TableValuePair.Add(Database::Location, Rec."Location Code");
        end;
    end;

    procedure CreateDim(DefaultDimSource: List of [Dictionary of [Integer, Code[20]]])
    var
        SourceCodeSetup: Record "Source Code Setup";
    begin
        SourceCodeSetup.Get();

        "Shortcut Dimension 1 Code" := '';
        "Shortcut Dimension 2 Code" := '';
        GetPurchHeader();
        "Dimension Set ID" :=
          DimMgt.GetRecDefaultDimID(
            Rec, CurrFieldNo, DefaultDimSource, SourceCodeSetup.Purchases,
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", PurchHeader."Dimension Set ID", Database::Vendor);
        DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateUnitPriceLCYFromItem(var PurchaseLineStaging: Record "Purchase Line - Staging"; Item: Record "Item"; CurrentFieldNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyFromItem(var PurchaseLineStaging: Record "Purchase Line - Staging"; var Item: Record Item; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromItemOnAfterCheck(var PurchaseLineStaging: Record "Purchase Line - Staging"; Item: Record Item; CallingFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromItemOnBeforeAssignUnitPriceLCY(var PurchaseLineStaging: Record "Purchase Line - Staging"; var GLSetup: Record "General Ledger Setup"; var VATPostingSetup: Record "VAT Posting Setup"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetItem(var Item: Record Item; var PurchaseLineStaging: Record "Purchase Line - Staging")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromItemOnAfterGetItemTranslation(var PurchaseLineStaging: Record "Purchase Line - Staging"; var Item: Record Item)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeShowReservationEntries(PurchaseLineStaging: Record "Purchase Line - Staging"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetReservationFilters(var ReservEntry: Record "Reservation Entry"; PurchaseLineStaging: Record "Purchase Line - Staging")
    begin
    end;


    procedure IsExtendedText(): Boolean
    begin
        exit((Type = Type::" ") and ("Attached to Line No." <> 0) and (Quantity = 0));
    end;
}