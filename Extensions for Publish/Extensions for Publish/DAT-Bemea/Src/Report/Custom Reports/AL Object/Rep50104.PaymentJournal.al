report 50104 "Payment Journal"
{
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/PaymentJournal.rdl';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem("Gen. Journal Line"; "Gen. Journal Line")
        {
            DataItemTableView = sorting("Journal Template Name", "Journal Batch Name", "Line No.")
                                order(Ascending);
            RequestFilterFields = "Journal Template Name", "Journal Batch Name", "Document No.", "Line No.";
            column(Name_CompanyInformation; CompanyInformation.Name)
            {
            }
            column(Picture_CompanyInformation; CompanyInformation.Picture)
            {
            }
            column(Address_CompanyInformation; CompanyInformation.Address)
            {
            }
            column(Address2_CompanyInformation; CompanyInformation."Address 2")
            {
            }
            column(City_CompanyInformation; CompanyInformation.City)
            {
            }
            column(PostCode_CompanyInformation; CompanyInformation."Post Code")
            {
            }
            column(County_CompanyInformation; CompanyInformation.County)
            {
            }
            column(No_Vendor; Vendor."No.")
            {
            }
            column(Name_Vendor; Vendor.Name)
            {
            }
            column(DocumentNo_GenJournalLine; "Document No.")
            {
            }
            column(PostingDate_GenJournalLine; Format("Posting Date"))
            {
            }
            column(Description_GenJournalLine; Description)
            {
            }
            column(Amount_GenJournalLine; Abs(Amount))
            {
            }
            column(AmountInWords; AmountInWords[1] + AmountInWords[2])
            {
            }
            column(PaymentRefNo; "Gen. Journal Line"."Payment Reference")
            {
            }
            column(PaymentMethodCode; "Gen. Journal Line"."Payment Method Code")
            {
            }
            column(USERID; User)
            {
            }
            dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
            {
                DataItemLink = "Applies-to ID" = field("Document No."),
                               "Vendor No." = field("Account No.");
                DataItemTableView = sorting("Entry No.")
                                    order(Ascending);
                column(EntryNo_VendorLedgerEntry; "Entry No.")
                {
                }
                column(DocumentNo_VendorLedgerEntry; "Document No.")
                {
                }
                column(Description_VendorLedgerEntry; Description)
                {
                }
                column(AmounttoApply_VendorLedgerEntry; "Vendor Ledger Entry"."Amount to Apply")
                {
                }
                column(SrNo; SrNo)
                {
                }
                column(Reference; Reference)
                {
                }
                column(ExtDocNo; "External Document No.")
                {
                }
                column(BookingRef; recPurch."Booking ID Filter")
                {
                }
                column(UnAppliedAmt; UnAppliedAmt)
                {
                }
                column(amt; amt)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    SrNo += 1;
                    if Reference <> '' then
                        if DimensionSetEntry.Get("Vendor Ledger Entry"."Dimension Set ID", GeneralLedgerSetup."Shortcut Dimension 3 Code") then
                            Reference := DimensionSetEntry."Dimension Value Code";

                    UnAppliedAmt += Abs("Vendor Ledger Entry"."Amount to Apply");
                    if UnAppliedAmt >= "Gen. Journal Line".Amount then
                        amt := 0
                    else
                        amt := UnAppliedAmt - "Gen. Journal Line".Amount;


                    recPurch.Reset();
                    recPurch.SetRange("No.", "Vendor Ledger Entry"."Document No.");
                    if recPurch.FindSet() then;
                end;

                trigger OnPreDataItem()
                begin
                    UnAppliedAmt := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Clear(SrNo);
                if "Gen. Journal Line"."Account Type" = "Gen. Journal Line"."Account Type"::Vendor then
                    Vendor.Get("Gen. Journal Line"."Account No.");

                CheckTranslationManagement.InitTextVariable();
                CheckTranslationManagement.FormatNoText(AmountInWords, "Gen. Journal Line".Amount, "Gen. Journal Line"."Currency Code");

                Clear(Reference);
                if "Gen. Journal Line"."Applies-to Doc. No." <> '' then
                    Reference := "Gen. Journal Line"."Applies-to Doc. No.";

                UnAppliedAmt := "Gen. Journal Line".Amount;

                recUser.Reset();
                recUser.SetRange("User Name", UserId);
                if recUser.FindSet() then;
                User := recUser."Full Name";
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
        ReportHeader_Lbl = 'Payment Voucher';
        DocumentNo_Lbl = 'Document No';
        SourceNo_Lbl = 'Source No';
        SourceName_Lbl = 'Source Name';
        Amount_Lbl = 'Amount';
        SrNo_Lbl = 'Sr. No.';
        Description_Lbl = 'Description';
        AmountinWord_Lbl = 'Amount In Word';
        PVNo_Lbl = 'P.V. No.';
        PaymentRef_Lbl = 'Payment Ref.';
        PaymentType_Lbl = 'Payment Type';
        PaymentDate_Lbl = 'Payment Date';
        Supplier_Lbl = 'Supplier';
        Accountant_Lbl = 'Accountant';
        HeadofFinance_Lbl = 'Head of Finance';
        FirstAuthoriser_Lbl = '1st Authoriser';
        SecondAuthoriser_Lbl = '2nd Authoriser';
        BookingRef_Lbl = 'Booking Ref.';
        Reference_Lbl = 'Reference';
    }

    trigger OnPreReport()
    begin
        CompanyInformation.Get();
        CompanyInformation.CalcFields(Picture);
        GeneralLedgerSetup.Get();
    end;

    var
        CompanyInformation: Record "Company Information";
        Vendor: Record Vendor;
        DimensionSetEntry: Record "Dimension Set Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        recUser: Record user;
        recPurch: Record "Purch. Inv. Header";
        CheckTranslationManagement: Report Check;
        AmountInWords: array[2] of Text;
        SrNo: Integer;
        Reference: Code[20];
        UnAppliedAmt: Decimal;
        amt: Decimal;
        User: Code[100];
}