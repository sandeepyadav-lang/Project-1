pageextension 69012 PostedSalesCreditMemos extends "Posted Sales Credit Memos"
{
    actions
    {
        addafter("&Print")
        {
            action("Update ZATCA")
            {
                ApplicationArea = All;
                Image = UpdateDescription;
                Promoted = true;
                Visible = Visible;
                PromotedCategory = Category4;
                ToolTip = 'Executes the Update ZATCA action.';

                trigger OnAction()
                var
                    SalesCrMemoHeader: Record "Sales Cr.Memo Header";
                    ZATCAEInvoice: Codeunit "ZATCA E-Invoice";
                begin
                    SalesCrMemoHeader.Reset();
                    CurrPage.SetSelectionFilter(SalesCrMemoHeader);
                    if SalesCrMemoHeader.FindSet() then
                        repeat
                            ZATCAEInvoice.UpdateSalesCreditMemo(SalesCrMemoHeader);
                        until SalesCrMemoHeader.Next() = 0;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
    begin
        Visiblity();
    end;

    trigger OnAfterGetRecord()
    var
    begin
        Visiblity();
    end;

    procedure Visiblity()
    var
        CompanyInformation: record "Company Information";
    begin
        CompanyInformation.Get();
        if companyinformation.ZATCA = true then
            Visible := true
        else
            visible := false;
    end;

    var
        Visible: boolean;
}