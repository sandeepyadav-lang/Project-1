codeunit 50114 "Dialog Management"
{

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateShortcutDimCode, '', false, false)]
    procedure OnBeforeValidateShortcutDimCode(var PurchaseHeader: Record "Purchase Header"; var IsHandled: Boolean)
    begin
        if IsHideDiglog() then begin
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateEvent, "Shortcut Dimension 1 Code", false, false)]
    procedure OnBeforeValidateEvent_ShortcutDimension1Code(var Rec: Record "Purchase Header")
    begin
        if IsHideDiglog() then begin
            ValidateShortcutDimCode(Rec, 1, Rec."Shortcut Dimension 1 Code");
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeValidateEvent, "Shortcut Dimension 2 Code", false, false)]
    procedure OnBeforeValidateEvent_ShortcutDimension2Code(var Rec: Record "Purchase Header")
    begin
        if IsHideDiglog() then begin
            ValidateShortcutDimCode(Rec, 2, Rec."Shortcut Dimension 2 Code");
        end;
    end;

    procedure ValidateShortcutDimCode(var PurchaseHeader: Record "Purchase Header"; FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
        IsHandled: Boolean;
        DimMgt: Codeunit DimensionManagement;
    begin

        OldDimSetID := PurchaseHeader."Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber, ShortcutDimCode, PurchaseHeader."Dimension Set ID");
        if PurchaseHeader."No." <> '' then
            PurchaseHeader.Modify();

        if OldDimSetID <> PurchaseHeader."Dimension Set ID" then begin

            if PurchaseHeader.PurchLinesExist() then
                UpdateAllLineDim(PurchaseHeader, PurchaseHeader."Dimension Set ID", OldDimSetID);
        end;
    end;

    procedure UpdateAllLineDim(var PurchaseHeader: Record "Purchase Header"; NewParentDimSetID: Integer; OldParentDimSetID: Integer)
    var
        PurchLine: Record "Purchase Line";
        xPurchaseLine: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        DimMgt: Codeunit DimensionManagement;
        NewDimSetID: Integer;
        ReceivedShippedItemLineDimChangeConfirmed: Boolean;
        IsHandled: Boolean;
        DefaultAnswer: Boolean;
    begin
        if NewParentDimSetID = OldParentDimSetID then
            exit;
        PurchLine.Reset();
        PurchLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchLine.LockTable();
        if PurchLine.Find('-') then
            repeat
                NewDimSetID := DimMgt.GetDeltaDimSetID(PurchLine."Dimension Set ID", NewParentDimSetID, OldParentDimSetID);
                if PurchLine."Dimension Set ID" <> NewDimSetID then begin
                    xPurchaseLine := PurchLine;
                    PurchLine."Dimension Set ID" := NewDimSetID;

                    if not PurchaseHeader.GetHideValidationDialog() and GuiAllowed then
                        VerifyReceivedShippedItemLineDimChange(ReceivedShippedItemLineDimChangeConfirmed, PurchLine);

                    DimMgt.UpdateGlobalDimFromDimSetID(
                      PurchLine."Dimension Set ID", PurchLine."Shortcut Dimension 1 Code", PurchLine."Shortcut Dimension 2 Code");
                    PurchLine.Modify();
                end;
            until PurchLine.Next() = 0;
    end;

    local procedure VerifyReceivedShippedItemLineDimChange(var ReceivedShippedItemLineDimChangeConfirmed: Boolean; var PurchLine: Record "Purchase Line")
    begin
        if PurchLine.IsReceivedShippedItemDimChanged() then
            if not ReceivedShippedItemLineDimChangeConfirmed then
                ReceivedShippedItemLineDimChangeConfirmed := PurchLine.ConfirmReceivedShippedItemDimChange();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnUpdateAllLineDimOnBeforeConfirmUpdateAllLineDim, '', false, false)]
    local procedure OnUpdateAllLineDimOnBeforeConfirmUpdateAllLineDim(var PurchaseHeader: Record "Purchase Header"; var DefaultAnswer: Boolean)
    begin
        if IsHideDiglog() then begin
            DefaultAnswer := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforePriceMessageIfPurchLinesExist, '', false, false)]
    local procedure OnBeforePriceMessageIfPurchLinesExist(var PurchaseHeader: Record "Purchase Header"; ChangedFieldName: Text[100]; var IsHandled: Boolean)
    begin
        if IsHideDiglog() then begin
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnRecreatePurchLinesOnBeforeConfirm, '', false, false)]
    local procedure OnRecreatePurchLinesOnBeforeConfirm(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; ChangedFieldName: Text[100]; HideValidationDialog: Boolean; var Confirmed: Boolean; var IsHandled: Boolean)
    begin
        if IsHideDiglog() then begin
            IsHandled := true;
            Confirmed := true;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnBeforeConfirmUpdateField, '', false, false)]
    local procedure OnBeforeConfirmUpdateField(var PurchaseHeader: Record "Purchase Header"; xPurchaseHeader: Record "Purchase Header"; UpdatingFieldNo: Integer; CurrentFieldNo: Integer; var Result: Boolean; var IsHandled: Boolean)
    begin
        if IsHideDiglog() then begin
            IsHandled := true;
            Result := true
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Package Card", OnBeforeActionEvent, 'ApplyPackage', false, false)]
    local procedure OnBeforeActionEventConfigPackageCard_ApplyPackage(var Rec: Record "Config. Package")
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if not (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := true;
            CompanyInformation.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Package Card", OnAfterActionEvent, 'ApplyPackage', false, false)]
    local procedure OnAfterActionEventConfigPackageCard_ApplyPackage(var Rec: Record "Config. Package")
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := false;
            CompanyInformation.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Package Subform", OnBeforeActionEvent, 'ApplyData', false, false)]
    local procedure OnBeforeActionEventConfigPackageSubform_ApplyData()
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if not (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := true;
            CompanyInformation.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Package Subform", OnAfterActionEvent, 'ApplyData', false, false)]
    local procedure OnAfterActionEventConfigPackageSubform_ApplyData()
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := false;
            CompanyInformation.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Packages", OnBeforeActionEvent, 'ApplyPackage', false, false)]
    local procedure OnBeforeActionEventConfigPackages_ApplyPackage()
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if not (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := true;
            CompanyInformation.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"Config. Packages", OnAfterActionEvent, 'ApplyPackage', false, false)]
    local procedure OnAfterActionEventConfigPackages_ApplyPackage()
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if (CompanyInformation."Hide Diglog") then begin
            CompanyInformation."Hide Diglog" := false;
            CompanyInformation.Modify();
        end;
    end;

    local procedure IsHideDiglog(): Boolean
    var
        CompanyInformation: Record "Company Information";
    begin
        Clear(CompanyInformation);
        CompanyInformation.Get();
        if CompanyInformation."Hide Diglog" then
            exit(true)
        else
            exit(false);
    end;
}