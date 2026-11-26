codeunit 50111 "Copy Document Mgt. DAT"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Copy Document Mgt.", OnCopyPurchInvLinesToDocOnAfterTransferFields, '', false, false)]
    local procedure "Copy Document Mgt._OnCopyPurchInvLinesToDocOnAfterTransferFields"(var FromPurchaseLine: Record "Purchase Line"; var FromPurchaseHeader: Record "Purchase Header"; var ToPurchaseHeader: Record "Purchase Header"; FromPurchInvHeader: Record "Purch. Inv. Header"; var FromPurchInvLine: Record "Purch. Inv. Line")
    begin
        FromPurchaseLine."Customised PO No." := FromPurchInvLine."Customised PO No.";//Beg.viki
        FromPurchInvLine."Customised PO Line No." := FromPurchInvLine."Customised PO Line No.";//Beg.viki
    end;
}