// report 50251 "Exxel Purchase Order"
// {
//     ApplicationArea = All;
//     Caption = 'Purchase Order';
//     DefaultLayout = RDLC;
//     RDLCLayout = 'Exxcel Objects/Layouts/PurchaseOrder.rdl';
//     UsageCategory = ReportsAndAnalysis;

//     dataset
//     {
//         dataitem("Purchase Header"; "Purchase Header")
//         {
//             DataItemTableView = sorting("Document Type", "No.") where("Document Type" = const(Order));
//             RequestFilterFields = "No.";

//             column(CompanyPicture; CompanyInformation.Picture) { }
//             column(CompanySignature; CompanyInformation."Company Signature") { }
//             column(IsReleased; "Purchase Header".Status = "Purchase Header".Status::Released) { }
//             column(CompanyName; CompanyInformation.Name) { }
//             column(CompanyAddress; CompanyInformation.Address) { }
//             column(CompanyAddress2; CompanyInformation."Address 2") { }
//             column(CompanyCity; CompanyInformation.City) { }
//             column(CompanyPostCode; CompanyInformation."Post Code") { }
//             column(CompanyCountry; CompanyInformation."Country/Region Code") { }
//             column(CompanyVATNo; CompanyInformation."VAT Registration No.") { }
//             column(CompanyPhone; CompanyInformation."Phone No.") { }
//             column(CompanyEmail; CompanyInformation."E-Mail") { }
//             column(CompanyHomePage; CompanyInformation."Home Page") { }
//             column(DocumentTitle; DocumentTitleLbl) { }
//             column(DocNo; "No.") { }
//             column(BuyFromVendorCaption; BuyFromVendorCaptionLbl) { }
//             column(DocDateLabel; OrderDateLabelLbl) { }
//             column(DocDate; "Order Date") { }
//             column(DueDateLabel; LeadTimeLabelLbl) { }
//             column(DueDate; Format("Lead Time Calculation")) { }
//             column(PaymentTermsLabel; PaymentTermsLabelLbl) { }
//             column(PaymentTerms; "Payment Terms Code") { }
//             column(ReferenceLabel; ReferenceLabelLbl) { }
//             column(Reference; "Your Reference") { }
//             column(BuyFromVendorName; "Buy-from Vendor Name") { }
//             column(BuyFromVendorAddress; "Buy-from Address") { }
//             column(BuyFromVendorAddress2; "Buy-from Address 2") { }
//             column(BuyFromVendorCity; "Buy-from City") { }
//             column(BuyFromVendorPostCode; "Buy-from Post Code") { }
//             column(BuyFromVendorCountry; "Buy-from Country/Region Code") { }
//             column(BuyFromVendorVATNo; "VAT Registration No.") { }
//             column(ExtraLabel; IncotermsLabelLbl) { }
//             column(ExtraValue; Incoterms) { }
//             column(DocSubtotal; Amount) { }
//             column(DocVAT; "Amount Including VAT" - Amount) { }
//             column(DocTotal; "Amount Including VAT") { }
//             column(CurrencyCode; GetCurrencyCode()) { }
//             column(AmountInWords; AmountInWordsMgt.GetAmountInWords("Amount Including VAT", GetCurrencyCode())) { }
//             column(TermsHtml; TermsHtml) { }

//             dataitem("Purchase Line"; "Purchase Line")
//             {
//                 DataItemTableView = sorting("Document Type", "Document No.", "Line No.");
//                 DataItemLink = "Document Type" = field("Document Type"), "Document No." = field("No.");

//                 column(LineNumber; "Line No." / 10000) { }
//                 column(ItemNo; "No.") { }
//                 column(Description; ReadLongDescription("Purchase Line")) { }
//                 column(Quantity; Quantity) { }
//                 column(UOM; "Unit of Measure Code") { }
//                 column(UnitPrice; "Direct Unit Cost") { }
//                 column(LineAmount; Amount) { }
//                 column(VATAmount; "Amount Including VAT" - Amount) { }
//                 column(LineAmountIncludingVAT; "Amount Including VAT") { }
//                 column(VATPercent; "VAT %") { }
//             }

//             trigger OnAfterGetRecord()
//             begin
//                 TermsHtml := BuildTermsHtml();
//             end;
//         }
//     }
//     requestpage
//     {
//         layout
//         {
//             area(Content)
//             {
//                 group(Options)
//                 {
//                     Caption = 'Options';
//                     field(Incoterms; Incoterms)
//                     {
//                         ApplicationArea = All;
//                         Caption = 'Incoterms';
//                     }

//                 }
//             }

//         }
//     }

//     trigger OnPreReport()
//     begin
//         if not CompanyInformation.Get() then
//             Error(CompanyInformationNotFoundErr);
//         CompanyInformation.CalcFields(Picture, "Company Signature");
//         if not GeneralLedgerSetup.Get() then
//             Error(GeneralLedgerSetupNotFoundErr);
//         if GeneralLedgerSetup."LCY Code" = '' then
//             Error(LocalCurrencyCodeNotFoundErr);
//     end;

//     local procedure GetCurrencyCode(): Code[10]
//     begin
//         if "Purchase Header"."Currency Code" <> '' then
//             exit("Purchase Header"."Currency Code");

//         exit(GeneralLedgerSetup."LCY Code");
//     end;

//     local procedure ReadLongDescription(var PurchaseLine: Record "Purchase Line"): Text
//     var
//         TypeHelper: Codeunit "Type Helper";
//         InStr: InStream;
//     begin
//         PurchaseLine.CalcFields("Long Description");
//         if not PurchaseLine."Long Description".HasValue() then
//             exit(PurchaseLine.Description);
//         PurchaseLine."Long Description".CreateInStream(InStr, TextEncoding::UTF8);
//         exit(TypeHelper.ReadAsTextWithSeparator(InStr, TypeHelper.LFSeparator()));
//     end;

//     local procedure BuildTermsHtml(): Text
//     var
//         TermsContent: Text;
//     begin
//         Clear(VendorRecord);
//         if VendorRecord.Get("Purchase Header"."Buy-from Vendor No.") then
//             VendorRecord.CalcFields("Purchase Terms 1", "Purchase Terms 2", "Purchase Terms 3", "Purchase Terms 4", "Purchase Terms 5", "Purchase Terms 6", "Purchase Terms 7", "Purchase Terms 8", "Purchase Terms 9", "Purchase Terms 10", "Purchase Terms 11", "Purchase Terms 12", "Purchase Terms 13");

//         Clear(PurchasesPayablesSetup);
//         if PurchasesPayablesSetup.Get() then
//             PurchasesPayablesSetup.CalcFields("Purchase Terms 1", "Purchase Terms 2", "Purchase Terms 3", "Purchase Terms 4", "Purchase Terms 5", "Purchase Terms 6", "Purchase Terms 7", "Purchase Terms 8", "Purchase Terms 9", "Purchase Terms 10", "Purchase Terms 11", "Purchase Terms 12", "Purchase Terms 13");

//         AppendTerm(TermsContent, '1. Definitions', ReadVendorTerm(1), ReadSetupTerm(1));
//         AppendTerm(TermsContent, '2. Agreement', ReadVendorTerm(2), ReadSetupTerm(2));
//         AppendTerm(TermsContent, '3. Delivery of Goods and Services', ReadVendorTerm(3), ReadSetupTerm(3));
//         AppendTerm(TermsContent, '4. Liquidated or Ascertained Damages', ReadVendorTerm(4), ReadSetupTerm(4));
//         AppendTerm(TermsContent, '5. Inspection and Acceptance of Goods', ReadVendorTerm(5), ReadSetupTerm(5));
//         AppendTerm(TermsContent, '6. Price/Payment Terms', ReadVendorTerm(6), ReadSetupTerm(6));
//         AppendTerm(TermsContent, '7. Taxes', ReadVendorTerm(7), ReadSetupTerm(7));
//         AppendTerm(TermsContent, '8. Product Warranties', ReadVendorTerm(8), ReadSetupTerm(8));
//         AppendTerm(TermsContent, '9. Warranty Remedies', ReadVendorTerm(9), ReadSetupTerm(9));
//         AppendTerm(TermsContent, '10. Confidentiality', ReadVendorTerm(10), ReadSetupTerm(10));
//         AppendTerm(TermsContent, '11. Waivers', ReadVendorTerm(11), ReadSetupTerm(11));
//         AppendTerm(TermsContent, '12. Termination', ReadVendorTerm(12), ReadSetupTerm(12));
//         AppendTerm(TermsContent, '13. Governing Law', ReadVendorTerm(13), ReadSetupTerm(13));

//         if TermsContent = '' then
//             exit('');

//         exit('<div style="font-family:Cambria;font-size:10pt;font-weight:bold;color:#333333;text-align:center;">TERMS &amp; CONDITIONS OF PURCHASE</div><br />' + TermsContent);
//     end;

//     local procedure ReadVendorTerm(TermsNo: Integer): Text
//     var
//         TypeHelper: Codeunit "Type Helper";
//         InStr: InStream;
//     begin
//         case TermsNo of
//             1:
//                 begin
//                     if not VendorRecord."Purchase Terms 1".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 1".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             2:
//                 begin
//                     if not VendorRecord."Purchase Terms 2".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 2".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             3:
//                 begin
//                     if not VendorRecord."Purchase Terms 3".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 3".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             4:
//                 begin
//                     if not VendorRecord."Purchase Terms 4".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 4".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             5:
//                 begin
//                     if not VendorRecord."Purchase Terms 5".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 5".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             6:
//                 begin
//                     if not VendorRecord."Purchase Terms 6".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 6".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             7:
//                 begin
//                     if not VendorRecord."Purchase Terms 7".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 7".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             8:
//                 begin
//                     if not VendorRecord."Purchase Terms 8".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 8".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             9:
//                 begin
//                     if not VendorRecord."Purchase Terms 9".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 9".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             10:
//                 begin
//                     if not VendorRecord."Purchase Terms 10".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 10".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             11:
//                 begin
//                     if not VendorRecord."Purchase Terms 11".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 11".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             12:
//                 begin
//                     if not VendorRecord."Purchase Terms 12".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 12".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             13:
//                 begin
//                     if not VendorRecord."Purchase Terms 13".HasValue() then
//                         exit('');
//                     VendorRecord."Purchase Terms 13".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             else
//                 Error(UnsupportedTermsNoErr, TermsNo);
//         end;

//         exit(TypeHelper.ReadAsTextWithSeparator(InStr, TypeHelper.LFSeparator()));
//     end;

//     local procedure ReadSetupTerm(TermsNo: Integer): Text
//     var
//         TypeHelper: Codeunit "Type Helper";
//         InStr: InStream;
//     begin
//         case TermsNo of
//             1:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 1".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 1".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             2:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 2".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 2".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             3:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 3".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 3".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             4:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 4".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 4".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             5:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 5".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 5".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             6:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 6".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 6".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             7:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 7".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 7".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             8:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 8".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 8".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             9:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 9".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 9".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             10:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 10".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 10".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             11:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 11".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 11".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             12:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 12".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 12".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             13:
//                 begin
//                     if not PurchasesPayablesSetup."Purchase Terms 13".HasValue() then
//                         exit('');
//                     PurchasesPayablesSetup."Purchase Terms 13".CreateInStream(InStr, TextEncoding::UTF8);
//                 end;
//             else
//                 Error(UnsupportedTermsNoErr, TermsNo);
//         end;

//         exit(TypeHelper.ReadAsTextWithSeparator(InStr, TypeHelper.LFSeparator()));
//     end;

//     local procedure AppendTerm(var TermsContent: Text; Heading: Text; VendorTerms: Text; SetupTerms: Text)
//     var
//         Regex: Codeunit Regex;
//         SectionContent: Text;
//     begin
//         SectionContent := VendorTerms;
//         if not HasVisibleContent(SectionContent) then
//             SectionContent := SetupTerms;

//         if not HasVisibleContent(SectionContent) then
//             exit;

//         SectionContent := Regex.Replace(SectionContent, '(?i)(font-size\s*:\s*)[^;>"]+', '$1 7.5pt');
//         if TermsContent <> '' then
//             TermsContent += '<br />';
//         TermsContent += '<p style="font-family:Cambria;font-size:11pt;font-weight:bold;color:#333333;">' + Heading + '</p>';
//         TermsContent += SectionContent;
//     end;

//     local procedure HasVisibleContent(Content: Text): Boolean
//     var
//         Character: Text[1];
//         Index: Integer;
//         InHtmlTag: Boolean;
//     begin
//         Content := LowerCase(Content);
//         Content := Content.Replace('&nbsp;', '');
//         Content := Content.Replace('&#160;', '');
//         Content := Content.Replace('&#xA0;', '');

//         if StrPos(Content, '<img') > 0 then
//             exit(true);

//         for Index := 1 to StrLen(Content) do begin
//             Character := CopyStr(Content, Index, 1);
//             if Character = '<' then
//                 InHtmlTag := true
//             else
//                 if Character = '>' then
//                     InHtmlTag := false
//                 else
//                     if not InHtmlTag and (Character > ' ') then
//                         exit(true);
//         end;

//         exit(false);
//     end;

//     var
//         CompanyInformation: Record "Company Information";
//         GeneralLedgerSetup: Record "General Ledger Setup";
//         VendorRecord: Record Vendor;
//         PurchasesPayablesSetup: Record "Purchases & Payables Setup";
//         AmountInWordsMgt: Codeunit "Exxel Amount In Words";
//         UnsupportedTermsNoErr: Label 'Unsupported purchase terms part: %1.';
//         TermsHtml: Text;
//         Incoterms: Text[100];
//         DocumentTitleLbl: Label 'Purchase Order';
//         BuyFromVendorCaptionLbl: Label 'Vendor';
//         OrderDateLabelLbl: Label 'P.O. Date:';
//         LeadTimeLabelLbl: Label 'Lead time:';
//         ReferenceLabelLbl: Label 'P.O.#:';
//         IncotermsLabelLbl: Label 'Incoterms:';
//         PaymentTermsLabelLbl: Label 'Payment Terms:';
//         CompanyInformationNotFoundErr: Label 'Company Information is not set up.';
//         GeneralLedgerSetupNotFoundErr: Label 'General Ledger Setup is not set up.';
//         LocalCurrencyCodeNotFoundErr: Label 'The local currency code is not set up in General Ledger Setup.';
// }
