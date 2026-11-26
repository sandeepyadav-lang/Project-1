codeunit 50148 "Custom Code Management"
{
    PROCEDURE RunWorkflowEntriesPage(RecordIDInput: RecordID; TableId: Integer; DocumentType: Enum "Approval Document Type"; DocumentNo: Code[20]);
    VAR
        ApprovalEntry: Record "Approval Entry";
        WorkflowWebhookEntry: Record "Workflow Webhook Entry";
        Approvals_Page: Page Approvals;
        WorkflowWebhookEntries: Page "Workflow Webhook Entries";
        ApprovalEntries: Page "Approval Entries";
    BEGIN
        // if we are looking at a particular record, we want to see only record related workflow entries
        IF DocumentNo <> '' THEN BEGIN
            ApprovalEntry.SETRANGE("Record ID to Approve", RecordIDInput);
            WorkflowWebhookEntry.SETRANGE("Record ID", RecordIDInput);
            // if we have flows created by multiple applications, start generic page filtered for this RecordID
            IF ApprovalEntry.FindFirst() AND WorkflowWebhookEntry.FindFirst() THEN BEGIN
                Approvals_Page.Setfilters(RecordIDInput);
                Approvals_Page.Run();
            END ELSE BEGIN
                // otherwise, open the page filtered for this record that corresponds to the type of the flow
                IF not WorkflowWebhookEntry.IsEmpty THEN BEGIN
                    WorkflowWebhookEntries.Setfilters(RecordIDInput);
                    WorkflowWebhookEntries.Run();
                    EXIT;
                END;

                IF not ApprovalEntry.IsEmpty THEN BEGIN
                    ApprovalEntries.SetRecordFilters(TableId, DocumentType, DocumentNo);
                    ApprovalEntries.Run();
                    EXIT;
                END;

                // if no workflow exist, show (empty) joint workflows page
                Approvals_Page.Setfilters(RecordIDInput);
                Approvals_Page.Run();
            END
        END ELSE
            // otherwise, open the page with all workflow entries
            Approvals_Page.Run();
    END;

    PROCEDURE IsFoundationEnabled(): Boolean;
    VAR
        ApplicationAreaSetup1: Record "Application Area Setup";
    BEGIN
        IF NOT GetApplicationAreaSetupRec(ApplicationAreaSetup1) THEN
            EXIT(FALSE);

        EXIT(ApplicationAreaSetup1.Basic OR ApplicationAreaSetup1.Suite);
    END;

    PROCEDURE IsLocationEnabled(): Boolean;
    VAR
        ApplicationAreaSetup: Record "Application Area Setup";
    BEGIN
        IF NOT GetApplicationAreaSetupRec(ApplicationAreaSetup) THEN
            EXIT(FALSE);

        EXIT(ApplicationAreaSetup.Location);
    END;

    LOCAL PROCEDURE GetApplicationAreaSetupRec(VAR ApplicationAreaSetupL_Rec: Record "Application Area Setup"): Boolean;
    BEGIN
        IF NOT ApplicationAreaSetupL_Rec.GET('', '', USERID) THEN
            IF NOT ApplicationAreaSetupL_Rec.GET('', GetCurrentProfileIDNoError()) THEN
                EXIT(GetApplicationAreaSetupRecFromCompany(ApplicationAreaSetupL_Rec));
        EXIT(TRUE);
    END;

    LOCAL PROCEDURE GetApplicationAreaSetupRecFromCompany(VAR ApplicationAreaSetupL_Rec: Record "Application Area Setup"): Boolean;
    BEGIN
        IF NOT ApplicationAreaSetupL_Rec.Get(COMPANYNAME) THEN
            EXIT(ApplicationAreaSetupL_Rec.Get());
        EXIT(TRUE);
    END;

    PROCEDURE GetCurrentProfileIDNoError(): Code[30];
    VAR
        UserPersonalization: Record "User Personalization";
        Profile: Record "All Profile";
    BEGIN
        IF UserPersonalization.GET(UserSecurityId()) THEN
            IF UserPersonalization."Profile ID" <> '' THEN
                EXIT(UserPersonalization."Profile ID");

        Profile.SETRANGE("Default Role Center", TRUE);
        IF Profile.FindFirst() THEN
            EXIT(Profile."Profile ID");

        EXIT('');
    END;

    PROCEDURE IsAllDisabled(): Boolean;
    BEGIN
        EXIT(NOT IsAnyEnabled());
    END;

    LOCAL PROCEDURE IsAnyEnabled(): Boolean;
    VAR
        ApplicationAreaSetup: Record "Application Area Setup";
    BEGIN
        IF NOT GetApplicationAreaSetupRec(ApplicationAreaSetup) THEN
            EXIT(FALSE);
        EXIT(SelectedAppAreaCount(ApplicationAreaSetup) > 0);
    END;

    LOCAL PROCEDURE SelectedAppAreaCount(ApplicationAreaSetup: Record "Application Area Setup"): Integer;
    VAR
        Field: Record Field;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        Count: Integer;
    BEGIN
        RecRef.GETTABLE(ApplicationAreaSetup);

        Field.SETFILTER("No.", '%1..', GetFirstPublicAppAreaFieldNo());
        IF FindFields(RecRef.Number, Field) THEN
            REPEAT
                FieldRef := RecRef.FIELD(Field."No.");
                IF FieldRef.VALUE THEN
                    Count += 1;
            UNTIL Field.NEXT() = 0;
        EXIT(Count);
    END;

    PROCEDURE GetFirstPublicAppAreaFieldNo(): Integer;
    VAR
        ApplicationAreaSetup: Record "Application Area Setup";
    BEGIN
        EXIT(ApplicationAreaSetup.FIELDNO(Basic));
    END;

    PROCEDURE FindFields(TableNo: Integer; VAR Field: Record Field): Boolean;
    BEGIN

        Field.SETFILTER(ObsoleteState, '<>%1', Field.ObsoleteState::Removed);
        EXIT(Field.FINDSET());
    END;
}