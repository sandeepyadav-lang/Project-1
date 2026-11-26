codeunit 50116 "Job Queue - Receipt Allo. Mgt."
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
            'Receipt Allocation Management':
                begin
                    ReceiptAllocationHeader.Reset();
                    if ReceiptAllocationHeader.FindSet() then
                        repeat
                            ReceiptAllocationManagement.Run(ReceiptAllocationHeader)
                        until ReceiptAllocationHeader.Next() = 0;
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