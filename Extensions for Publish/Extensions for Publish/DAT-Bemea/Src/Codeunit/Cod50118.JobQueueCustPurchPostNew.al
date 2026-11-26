codeunit 50118 "Job Queue Cust Purch.Post New"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        CompanyInformation: Record "Company Information";
        StageRec2: Record "Staging Table";
        StagingTechnoHeaven2: Record "Staging Techno Heaven";
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        PurchaseLineStaging: Record "Purchase Line - Staging";
        ReceiptAllocationHeader: Record "Receipt Allocation Header";
        PurchaseHeaderStaging: Record "Purchase Header - Staging";
        RunAutoProcess: Codeunit "Run Auto Process";
        StagingTechnoHavenAutoProcess: Codeunit "StagingTechnoHaven-AutoProcess";
        ReceiptAllocationManagement: Codeunit "Receipt Allocation Management";
        CustomisedPurchPost: Codeunit "Customised Purch. - Post";
        CustomisedPurchPostnew: Codeunit "Customised Purch. - Post-new";
        PurchOrdNo: Code[50];
    begin
        GblNo := '';
        case Rec."Parameter String" of
            'Customised Purch. - Post-new':
                begin
                    PurchaseHeaderStaging.Reset();
                    if PurchaseHeaderStaging.FindSet() then
                        repeat
                            CustomisedPurchPostnew.Run(PurchaseHeaderStaging)
                        until PurchaseHeaderStaging.Next() = 0;
                end;
        end;
    end;

    var
        StagRec: Record "Staging Table";
        StagingTechnoHeaven: Record "Staging Techno Heaven";
        GPostCode: Record "Post Code";
        GblNo: Code[50];

    // [Scope('Internal')]
    procedure SetGblDocNo(GblDocNo: Code[50])
    begin
        GblNo := GblDocNo;
    end;
}