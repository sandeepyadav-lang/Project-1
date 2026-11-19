report 50107 "Exxel Sales Order"
{
    ApplicationArea = All;
    Caption = 'Sales Order';
    DefaultLayout = RDLC;
    RDLCLayout = 'Exxcel Objects/Layouts/SalesOrder.rdl';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
            RequestFilterFields = "No.";

            column(CompanyPicture; CompanyInformation.Picture) { }
            column(CompanyName; CompanyInformation.Name) { }
            column(CompanyAddress; CompanyInformation.Address) { }
            column(CompanyAddress2; CompanyInformation."Address 2") { }
            column(CompanyCity; CompanyInformation.City) { }
            column(CompanyPostCode; CompanyInformation."Post Code") { }
            column(CompanyCountry; CompanyInformation."Country/Region Code") { }
            column(CompanyVATNo; CompanyInformation."VAT Registration No.") { }
            column(CompanyPhone; CompanyInformation."Phone No.") { }
            column(CompanyEmail; CompanyInformation."E-Mail") { }
            column(CompanyHomePage; CompanyInformation."Home Page") { }
            column(DocumentTitle; DocumentTitleLbl) { }
            column(DocNo; "No.") { }
            column(HeaderReferenceLabel; HeaderReferenceLabelLbl) { }
            column(HeaderReference; "Your Reference") { }
            column(ShipToCaption; ShipToCaptionLbl) { }
            column(DocDateLabel; DateLabelLbl) { }
            column(DocDate; "Order Date") { }
            column(DueDateLabel; '') { }
            column(DueDate; '') { }
            column(PaymentTerms; '') { }
            column(ReferenceLabel; OrderReferenceLabelLbl) { }
            column(Reference; "No.") { }
            column(BuyFromVendorAddress; "Sell-to Address") { }
            column(BuyFromVendorCity; "Sell-to City") { }
            column(BuyFromVendorPostCode; "Sell-to Post Code") { }
            column(BuyFromVendorCountry; "Sell-to Country/Region Code") { }
            column(BuyFromVendorContact; "Sell-to Contact") { }
            column(BuyFromVendorPhone; CustomerRecord."Phone No.") { }
            column(BuyFromVendorEmail; CustomerRecord."E-Mail") { }
            column(ShipToAddress; "Ship-to Address") { }
            column(ShipToAddress2; "Ship-to Address 2") { }
            column(ShipToCity; "Ship-to City") { }
            column(ShipToPostCode; "Ship-to Post Code") { }
            column(ShipToCountry; "Ship-to Country/Region Code") { }
            column(ShipToContact; "Ship-to Contact") { }
            column(ShipToPhone; "Ship-to Phone No.") { }
            column(ShipToEmail; LocationRecord."E-Mail") { }

            dataitem("Sales Line"; "Sales Line")
            {
                DataItemTableView = sorting("Document Type", "Document No.", "Line No.");
                DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");

                column(LineNumber; "Line No." / 10000) { }
                column(ItemNo; "No.") { }
                column(Description; Description) { }
                column(Remarks; GetSalesLineComments("Sales Line")) { }
                column(HSCode; GetSalesLineHSCode("Sales Line")) { }
                column(Quantity; Quantity) { }
                column(UOM; "Unit of Measure Code") { }
            }

            dataitem(PackingSummaryLine; "Sales Order Packing Line")
            {
                DataItemLink = "Sales Order No." = field("No.");
                DataItemTableView = sorting("Sales Order No.", "Line No.");

                column(PackingLineNo; "Line No.") { }
                column(PackingBoxNo; "Box No.") { }
                column(PackingWeightKG; "Weight KG") { }
                column(PackingDimensions; "Dimensions (Cm)") { }
            }

            trigger OnAfterGetRecord()
            begin
                Clear(LocationRecord);
                if not LocationRecord.Get("Location Code") then
                    Clear(LocationRecord);
                Clear(CustomerRecord);
                if not CustomerRecord.Get("Sell-to Customer No.") then
                    Clear(CustomerRecord);
            end;
        }
    }

    trigger OnPreReport()
    begin
        if not CompanyInformation.Get() then
            Error(CompanyInformationNotFoundErr);
        CompanyInformation.CalcFields(Picture);
    end;

    local procedure GetSalesLineComments(SalesLine: Record "Sales Line"): Text
    var
        SalesCommentLine: Record "Sales Comment Line";
        Comments: TextBuilder;
        FirstComment: Boolean;
    begin
        SalesCommentLine.SetRange("Document Type", SalesCommentLine."Document Type"::Order);
        SalesCommentLine.SetRange("No.", SalesLine."Document No.");
        SalesCommentLine.SetRange("Document Line No.", SalesLine."Line No.");

        FirstComment := true;
        if SalesCommentLine.FindSet() then
            repeat
                if not FirstComment then
                    Comments.AppendLine();
                Comments.Append(SalesCommentLine.Comment);
                FirstComment := false;
            until SalesCommentLine.Next() = 0;

        exit(Comments.ToText());
    end;

    local procedure GetSalesLineHSCode(SalesLine: Record "Sales Line"): Code[20]
    var
        ItemRecord: Record Item;
    begin
        if (SalesLine.Type <> SalesLine.Type::Item) or (SalesLine."No." = '') then
            exit('');
        if not ItemRecord.Get(SalesLine."No.") then
            exit('');

        exit(ItemRecord."Tariff No.");
    end;

    var
        CompanyInformation: Record "Company Information";
        LocationRecord: Record Location;
        CustomerRecord: Record Customer;
        DocumentTitleLbl: Label 'Sales Order';
        ShipToCaptionLbl: Label 'To';
        HeaderReferenceLabelLbl: Label 'Ref:';
        DateLabelLbl: Label 'Date:';
        OrderReferenceLabelLbl: Label 'SO:';
        CompanyInformationNotFoundErr: Label 'Company Information is not set up.';
}
