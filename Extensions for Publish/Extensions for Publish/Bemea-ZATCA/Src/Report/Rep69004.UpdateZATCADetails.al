report 69004 "Update ZATCA Details"
{
    Caption = 'Update ZATCA Details';
    ProcessingOnly = true;
    Permissions = tabledata "Sales Invoice Line" = rimd, tabledata "Sales Cr.Memo Line" = rimd, tabledata "Sales Invoice Header" = rimd;

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(CurrentValues)
                {
                    Caption = 'Current Values';
                    field(OldZATCATaxExemptReasonCode; OldZATCATaxExemptReasonCode)
                    {
                        Caption = 'ZATCA Tax Exempt. Reason Code';
                        ApplicationArea = all;
                        Editable = false;
                        ToolTip = 'Specifies the value of the ZATCA Tax Exempt. Reason Code field.';
                    }
                    field(OldZATCATaxExemptionReason; OldZATCATaxExemptionReason)
                    {
                        Caption = 'ZATCA Tax Exemption Reason';
                        ApplicationArea = all;
                        Editable = false;
                        ToolTip = 'Specifies the value of the ZATCA Tax Exemption Reason field.';
                    }
                    field(OldZATCATaxCategory; OldZATCATaxCategory)
                    {
                        Caption = 'ZATCA Tax Category';
                        ApplicationArea = all;
                        Editable = false;
                        ToolTip = 'Specifies the value of the ZATCA Tax Category field.';
                    }
                }
                group(NewValues)
                {
                    Caption = 'New Values';
                    field(NewZATCATaxExemptReasonCode; NewZATCATaxExemptReasonCode)
                    {
                        Caption = 'ZATCA Tax Exempt. Reason Code';
                        TableRelation = "ZATCA ZERO TAX RATE RE";
                        ApplicationArea = all;
                        ToolTip = 'Specifies the value of the ZATCA Tax Exempt. Reason Code field.';

                        trigger OnValidate()
                        var
                            ZATCAZEROTAXRATERE: Record "ZATCA ZERO TAX RATE RE";
                        begin
                            if NewZATCATaxExemptReasonCode <> '' then begin
                                Clear(ZATCAZEROTAXRATERE);
                                ZATCAZEROTAXRATERE.Get(NewZATCATaxExemptReasonCode);
                                NewZATCATaxExemptionReason := ZATCAZEROTAXRATERE.Description;
                                NewZATCATaxCategory := ZATCAZEROTAXRATERE."Tax Category";
                            end;
                        end;
                    }
                    field(NewZATCATaxExemptionReason; NewZATCATaxExemptionReason)
                    {
                        Caption = 'ZATCA Tax Exemption Reason';
                        ApplicationArea = all;
                        Editable = false;
                        ToolTip = 'Specifies the value of the ZATCA Tax Exemption Reason field.';
                    }
                    field(NewZATCATaxCategory; NewZATCATaxCategory)
                    {
                        Caption = 'ZATCA Tax Category';
                        ApplicationArea = all;
                        Editable = false;
                        ToolTip = 'Specifies the value of the ZATCA Tax Category field.';
                    }
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        if Is_Credit_Memo then
            UpdatePostedSalesCreditmemo()
        else
            UpdatePostedSalesInvoice();
    end;

    var
        SalesInvoiceLine: Record "Sales Invoice Line";
        SalesCrMemoLine: Record "Sales Cr.Memo Line";
        OldZATCATaxExemptReasonCode: Text[50];
        OldZATCATaxExemptionReason: Text[200];
        OldZATCATaxCategory: Text[50];
        NewZATCATaxExemptReasonCode: Text[50];
        NewZATCATaxExemptionReason: Text[200];
        NewZATCATaxCategory: Text[50];
        Is_Credit_Memo: Boolean;

    procedure SetPostedSalesInvoice(var Rec_SalesInvoiceLine: Record "Sales Invoice Line")
    begin
        OldZATCATaxExemptReasonCode := Rec_SalesInvoiceLine."ZATCA Tax Exempt. Reason Code";
        OldZATCATaxExemptionReason := Rec_SalesInvoiceLine."ZATCA Tax Exemption Reason";
        OldZATCATaxCategory := Rec_SalesInvoiceLine."ZATCA Tax Category";
        SalesInvoiceLine.Reset();
        SalesInvoiceLine.SetRange("Document No.", Rec_SalesInvoiceLine."Document No.");
        SalesInvoiceLine.SetRange("Line No.", Rec_SalesInvoiceLine."Line No.");
    end;

    procedure SetPostedSalesCreditMemo(var Rec_SalesCrMemoLine: Record "Sales Cr.Memo Line")
    begin
        OldZATCATaxExemptReasonCode := Rec_SalesCrMemoLine."ZATCA Tax Exempt. Reason Code";
        OldZATCATaxExemptionReason := Rec_SalesCrMemoLine."ZATCA Tax Exemption Reason";
        OldZATCATaxCategory := Rec_SalesCrMemoLine."ZATCA Tax Category";
        SalesCrMemoLine.Reset();
        SalesCrMemoLine.SetRange("Document No.", Rec_SalesCrMemoLine."Document No.");
        SalesCrMemoLine.SetRange("Line No.", Rec_SalesCrMemoLine."Line No.");
    end;

    procedure SetDocument(IsCreditmemo: Boolean)
    begin
        Is_Credit_Memo := IsCreditmemo;
    end;

    local procedure UpdatePostedSalesInvoice()
    var
        IsModified: Boolean;
    begin
        IsModified := false;
        if SalesInvoiceLine.FindSet() then
            repeat
                if SalesInvoiceLine."ZATCA Tax Exempt. Reason Code" <> NewZATCATaxExemptReasonCode then begin
                    SalesInvoiceLine.Validate("ZATCA Tax Exempt. Reason Code", NewZATCATaxExemptReasonCode);
                    IsModified := true;
                end;

                if SalesInvoiceLine."ZATCA Tax Exemption Reason" <> NewZATCATaxExemptionReason then begin
                    SalesInvoiceLine.Validate("ZATCA Tax Exemption Reason", NewZATCATaxExemptionReason);
                    IsModified := true;
                end;

                if SalesInvoiceLine."ZATCA Tax Category" <> NewZATCATaxCategory then begin
                    SalesInvoiceLine.Validate("ZATCA Tax Category", NewZATCATaxCategory);
                    IsModified := true;
                end;

                if IsModified then
                    SalesInvoiceLine.Modify();
            until SalesInvoiceLine.Next() = 0;
    end;

    local procedure UpdatePostedSalesCreditmemo()
    var
        IsModified: Boolean;
    begin
        IsModified := false;
        if SalesCrMemoLine.FindSet() then
            repeat
                if SalesCrMemoLine."ZATCA Tax Exempt. Reason Code" <> NewZATCATaxExemptReasonCode then begin
                    SalesCrMemoLine.Validate("ZATCA Tax Exempt. Reason Code", NewZATCATaxExemptReasonCode);
                    IsModified := true;
                end;

                if SalesCrMemoLine."ZATCA Tax Exemption Reason" <> NewZATCATaxExemptionReason then begin
                    SalesCrMemoLine.Validate("ZATCA Tax Exemption Reason", NewZATCATaxExemptionReason);
                    IsModified := true;
                end;

                if SalesCrMemoLine."ZATCA Tax Category" <> NewZATCATaxCategory then begin
                    SalesCrMemoLine.Validate("ZATCA Tax Category", NewZATCATaxCategory);
                    IsModified := true;
                end;

                if IsModified then
                    SalesCrMemoLine.Modify();
            until SalesCrMemoLine.Next() = 0;
    end;
}