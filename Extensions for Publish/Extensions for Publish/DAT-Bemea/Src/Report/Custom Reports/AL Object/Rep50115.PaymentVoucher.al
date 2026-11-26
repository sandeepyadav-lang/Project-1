report 50115 "Payment Voucher"
{
    DefaultLayout = RDLC;
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/PaymentVoucher.rdl';

    dataset
    {
        dataitem("Vendor Ledger Entry"; "Vendor Ledger Entry")
        {
            DataItemTableView = sorting("Document Type", "Vendor No.", "Posting Date", "Currency Code")
                                where("Document Type" = filter(Payment | Refund));
            RequestFilterFields = "Vendor No.", "Posting Date", "Document No.";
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
            column(PaymentRefNo; "Vendor Ledger Entry"."Payment Reference")
            {
            }
            column(ExtDocNo; "External Document No.")
            {
            }
            column(PaymentMethodCode; "Vendor Ledger Entry"."Payment Method Code")
            {
            }
            column(BookingRef; recPurch."Booking ID Filter")
            {
            }
            column(Amount_VendorLedgerEntry; "Vendor Ledger Entry".Amount)
            {
            }
            column(UnAppliedAmt; UnAppliedAmt)
            {
            }
            column(PostingDate_VendorLedgerEntry; "Vendor Ledger Entry"."Posting Date")
            {
            }
            column(amt; amt)
            {
            }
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
            column(USERID; User)
            {
            }
            column(No_Vendor; "Vendor Ledger Entry"."Vendor No.")
            {
            }
            column(Name_Vendor; "Vendor Ledger Entry"."Vendor Name")
            {
            }
            column(AmountInWords; AmountInWords[1] + AmountInWords[2])
            {
            }
            dataitem(PageLoop; Integer)
            {
                DataItemTableView = sorting(Number)
                                    where(Number = const(1));
                column(VendAddr6; VendAddr[6])
                {
                }
                column(VendAddr7; VendAddr[7])
                {
                }
                column(VendAddr8; VendAddr[8])
                {
                }
                column(VendAddr4; VendAddr[4])
                {
                }
                column(VendAddr5; VendAddr[5])
                {
                }
                column(VendAddr3; VendAddr[3])
                {
                }
                column(VendAddr1; VendAddr[1])
                {
                }
                column(VendAddr2; VendAddr[2])
                {
                }
                column(VendNo_VendLedgEntry; "Vendor Ledger Entry"."Vendor No.")
                {
                    IncludeCaption = true;
                }
                column(DocDate_VendLedgEntry; Format("Vendor Ledger Entry"."Document Date", 0, 4))
                {
                }
                column(CompanyAddr1; CompanyAddr[1])
                {
                }
                column(CompanyAddr2; CompanyAddr[2])
                {
                }
                column(CompanyAddr3; CompanyAddr[3])
                {
                }
                column(CompanyAddr4; CompanyAddr[4])
                {
                }
                column(CompanyAddr5; CompanyAddr[5])
                {
                }
                column(CompanyAddr6; CompanyAddr[6])
                {
                }
                column(PhoneNo; CompanyInformation."Phone No.")
                {
                }
#pragma warning disable AL0432
                column(HomePage; CompanyInformation."Home Page")
#pragma warning restore AL0432
                {
                }
                column(Email; CompanyInformation."E-Mail")
                {
                }
                column(VATRegistrationNo; CompanyInformation."VAT Registration No.")
                {
                }
                column(GiroNo; CompanyInformation."Giro No.")
                {
                }
                column(BankName; CompanyInformation."Bank Name")
                {
                }
                column(BankAccountNo; CompanyInformation."Bank Account No.")
                {
                }
                column(ReportTitle; ReportTitle)
                {
                }
                column(DocNo_VendLedgEntry; "Vendor Ledger Entry"."Document No.")
                {
                }
                column(PymtDiscTitle; PaymentDiscountTitle)
                {
                }
                column(CompanyInfoPhoneNoCaption; CompanyInfoPhoneNoCaptionLbl)
                {
                }
                column(CompanyInfoGiroNoCaption; CompanyInfoGiroNoCaptionLbl)
                {
                }
                column(CompanyInfoBankNameCaption; CompanyInfoBankNameCaptionLbl)
                {
                }
                column(CompanyInfoBankAccNoCaption; CompanyInfoBankAccNoCaptionLbl)
                {
                }
                column(RcptNoCaption; RcptNoCaptionLbl)
                {
                }
                column(CompanyInfoVATRegNoCaption; CompanyInfoVATRegNoCaptionLbl)
                {
                }
                column(PostingDateCaption; PostingDateCaptionLbl)
                {
                }
                column(AmtCaption; AmtCaptionLbl)
                {
                }
                column(PymtAmtSpecCaption; PymtAmtSpecCaptionLbl)
                {
                }
                column(PymtTolInvCurrCaption; PymtTolInvCurrCaptionLbl)
                {
                }
                dataitem(DetailedVendorLedgEntry1; "Detailed Vendor Ledg. Entry")
                {
                    DataItemLink = "Applied Vend. Ledger Entry No." = field("Entry No.");
                    DataItemLinkReference = "Vendor Ledger Entry";
                    DataItemTableView = sorting("Applied Vend. Ledger Entry No.", "Entry Type")
                                        where(Unapplied = const(false));
                    column(AppliedVLENo_DtldVendLedgEntry; "Applied Vend. Ledger Entry No.")
                    {
                    }
                    dataitem(VendLedgEntry1; "Vendor Ledger Entry")
                    {
                        DataItemLink = "Entry No." = field("Vendor Ledger Entry No.");
                        DataItemLinkReference = DetailedVendorLedgEntry1;
                        DataItemTableView = sorting("Entry No.");
                        column(SrNo_VLE1; SrNo_VLE1)
                        {
                        }
                        column(PostingDate_VendLedgEntry1; Format("Posting Date"))
                        {
                        }
                        column(DocType_VendLedgEntry1; "Document Type")
                        {
                            IncludeCaption = true;
                        }
                        column(DocNo_VendLedgEntry1; "Document No.")
                        {
                            IncludeCaption = true;
                        }
                        column(Description_VendLedgEntry1; Description)
                        {
                            IncludeCaption = true;
                        }
                        column(NegShowAmountVendLedgEntry1; -NegShowAmountVendLedgEntry1)
                        {
                        }
                        column(CurrCode_VendLedgEntry1; CurrencyCode("Currency Code"))
                        {
                        }
                        column(NegPmtDiscInvCurrVendLedgEntry1; -NegPmtDiscInvCurrVendLedgEntry1)
                        {
                        }
                        column(NegPmtTolInvCurrVendLedgEntry1; -NegPmtTolInvCurrVendLedgEntry1)
                        {
                        }
                        column(BookingRefVendorLedgerEntry1; VendLedgEntry1."Booking ID Filter")
                        {
                        }
                        column(Document_No_VendorLedgerEntry1; VendLedgEntry1."Document No.")
                        {
                        }
                        column(ExternalDocNo_VendorLedgerEntry1; VendLedgEntry1."External Document No.")
                        {
                        }
                        column(VendLedTotal; VendLedTotal)
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if "Entry No." = "Vendor Ledger Entry"."Entry No." then
                                CurrReport.Skip();
                            SrNo_VLE1 += 1;
                            NegPmtDiscInvCurrVendLedgEntry1 := 0;
                            NegPmtTolInvCurrVendLedgEntry1 := 0;
                            PmtDiscPmtCurr := 0;
                            PmtTolPmtCurr := 0;

                            NegShowAmountVendLedgEntry1 := -DetailedVendorLedgEntry1.Amount;

                            if "Vendor Ledger Entry"."Currency Code" <> "Currency Code" then begin
                                NegPmtDiscInvCurrVendLedgEntry1 := Round("Pmt. Disc. Rcd.(LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                                NegPmtTolInvCurrVendLedgEntry1 := Round("Pmt. Tolerance (LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                                AppliedAmount :=
                                  Round(
                                    -DetailedVendorLedgEntry1.Amount / "Original Currency Factor" * "Vendor Ledger Entry"."Original Currency Factor",
                                    Currency."Amount Rounding Precision");
                            end else begin
                                NegPmtDiscInvCurrVendLedgEntry1 := Round("Pmt. Disc. Rcd.(LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                                NegPmtTolInvCurrVendLedgEntry1 := Round("Pmt. Tolerance (LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                                AppliedAmount := -DetailedVendorLedgEntry1.Amount;
                            end;

                            PmtDiscPmtCurr := Round("Pmt. Disc. Rcd.(LCY)" * "Vendor Ledger Entry"."Original Currency Factor");

                            PmtTolPmtCurr := Round("Pmt. Tolerance (LCY)" * "Vendor Ledger Entry"."Original Currency Factor");

                            RemainingAmount := (RemainingAmount - AppliedAmount) + PmtDiscPmtCurr + PmtTolPmtCurr;

                            VendLedTotal += DetailedVendorLedgEntry1.Amount;

                            CheckTranslationManagement.InitTextVariable();
                            CheckTranslationManagement.FormatNoText(AmountInWords, VendLedTotal, "Vendor Ledger Entry"."Currency Code");

                        end;
                    }
                    dataitem("<Vendor Ledger Entry3>"; "Vendor Ledger Entry")
                    {
                        DataItemLink = "Closed by Entry No." = field("Vendor Ledger Entry No.");
                        DataItemTableView = sorting("Entry No.")
                                            order(Ascending);
                        column(Document_No_VendorLedgerEntry3; "<Vendor Ledger Entry3>"."Document No.")
                        {
                        }
                        column(BookingRefVendorLedgerEntry3; "<Vendor Ledger Entry3>"."Booking ID Filter")
                        {
                        }
                        column(ExtDocNo3; "<Vendor Ledger Entry3>"."External Document No.")
                        {
                        }
                        column(Original_Amount; "<Vendor Ledger Entry3>"."Original Amount")
                        {
                        }
                    }
                }
                dataitem(DetailedVendorLedgEntry2; "Detailed Vendor Ledg. Entry")
                {
                    DataItemLink = "Vendor Ledger Entry No." = field("Entry No.");
                    DataItemLinkReference = "Vendor Ledger Entry";
                    DataItemTableView = sorting("Vendor Ledger Entry No.", "Entry Type", "Posting Date")
                                        where(Unapplied = const(false));
                    column(SrNo_Detail; SrNo_Detail)
                    {
                    }
                    column(Amount_DetailedVendorLedgerEntry; DetailedVendorLedgEntry2.Amount)
                    {
                    }
                    column(Entry_No_Detailed_Vendor_Ledger_Entry; DetailedVendorLedgEntry2."Entry No.")
                    {
                    }
                    column(VLENo_DtldVendLedgEntry; "Vendor Ledger Entry No.")
                    {
                    }
                    dataitem(VendLedgEntry2; "Vendor Ledger Entry")
                    {
                        DataItemLink = "Entry No." = field("Applied Vend. Ledger Entry No.");
                        DataItemLinkReference = DetailedVendorLedgEntry2;
                        DataItemTableView = sorting("Entry No.");
                        column(NegAppliedAmt; -AppliedAmount)
                        {
                        }
                        column(Description_VendLedgEntry2; Description)
                        {
                        }
                        column(DocNo_VendLedgEntry2; "Document No.")
                        {
                        }
                        column(DocType_VendLedgEntry2; "Document Type")
                        {
                        }
                        column(PostingDate_VendLedgEntry2; Format("Posting Date"))
                        {
                        }
                        column(CurrCode_VendLedgEntry2; CurrencyCode("Currency Code"))
                        {
                        }
                        column(NegPmtDiscInvCurrVendLedgEntry2; -NegPmtDiscInvCurrVendLedgEntry1)
                        {
                        }
                        column(NegPmtTolInvCurr1VendLedgEntry2; -NegPmtTolInvCurrVendLedgEntry1)
                        {
                        }
                        column(BookingRefVendorLedgerEntry2; VendLedgEntry2."Booking ID Filter")
                        {
                        }
                        column(Document_No_VendorLedgerEntry2; VendLedgEntry2."Document No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if "Entry No." = "Vendor Ledger Entry"."Entry No." then
                                CurrReport.Skip();

                            NegPmtDiscInvCurrVendLedgEntry1 := 0;
                            NegPmtTolInvCurrVendLedgEntry1 := 0;
                            PmtDiscPmtCurr := 0;
                            PmtTolPmtCurr := 0;

                            NegShowAmountVendLedgEntry1 := DetailedVendorLedgEntry2.Amount;

                            if "Vendor Ledger Entry"."Currency Code" <> "Currency Code" then begin
                                NegPmtDiscInvCurrVendLedgEntry1 := Round("Pmt. Disc. Rcd.(LCY)" * "Original Currency Factor");
                                NegPmtTolInvCurrVendLedgEntry1 := Round("Pmt. Tolerance (LCY)" * "Original Currency Factor");
                            end else begin
                                NegPmtDiscInvCurrVendLedgEntry1 := Round("Pmt. Disc. Rcd.(LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                                NegPmtTolInvCurrVendLedgEntry1 := Round("Pmt. Tolerance (LCY)" * "Vendor Ledger Entry"."Original Currency Factor");
                            end;

                            PmtDiscPmtCurr := Round("Pmt. Disc. Rcd.(LCY)" * "Vendor Ledger Entry"."Original Currency Factor");

                            PmtTolPmtCurr := Round("Pmt. Tolerance (LCY)" * "Vendor Ledger Entry"."Original Currency Factor");

                            AppliedAmount := DetailedVendorLedgEntry2.Amount;
                            RemainingAmount := (RemainingAmount - AppliedAmount) + PmtDiscPmtCurr + PmtTolPmtCurr;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        SrNo_Detail := SrNo_Detail + 1;
                    end;

                    trigger OnPreDataItem()
                    begin
                        Clear(SrNo_Detail);
                    end;
                }
                dataitem(Total; Integer)
                {
                    DataItemTableView = sorting(Number)
                                        where(Number = const(1));
                    column(NegRemainingAmt; -RemainingAmount)
                    {
                    }
                    column(CurrCode_VendLedgEntry; CurrencyCode("Vendor Ledger Entry"."Currency Code"))
                    {
                    }
                    column(NegOriginalAmt_VendLedgEntry; -"Vendor Ledger Entry"."Original Amount")
                    {
                    }
                    column(ExtDocNo_VendLedgEntry; "Vendor Ledger Entry"."External Document No.")
                    {
                    }
                    column(PymtAmtNotAllocatedCaption; PymtAmtNotAllocatedCaptionLbl)
                    {
                    }
                    column(PymtAmtCaption; PymtAmtCaptionLbl)
                    {
                    }
                    column(ExternalDocNoCaption; ExternalDocNoCaptionLbl)
                    {
                    }
                }
            }

            trigger OnAfterGetRecord()
            begin
                Vend.Get("Vendor No.");
                FormatAddr.Vendor(VendAddr, Vend);
                if not Currency.Get("Currency Code") then
                    Currency.InitRoundingPrecision();

                if "Document Type" = "Document Type"::Payment then begin
                    ReportTitle := Text004Txt;
                    PaymentDiscountTitle := Text007Txt;
                end else begin
                    ReportTitle := Text003Txt;
                    PaymentDiscountTitle := Text006Txt;
                end;
                CalcFields(Amount);
                CalcFields("Original Amount");
                RemainingAmount := -"Original Amount";
                //*********************************************
                SrNo += 1;
                if Reference <> '' then
                    if DimensionSetEntry.Get("Vendor Ledger Entry"."Dimension Set ID", GeneralLedgerSetup."Shortcut Dimension 3 Code") then
                        Reference := DimensionSetEntry."Dimension Value Code";

                UnAppliedAmt += Abs("Vendor Ledger Entry"."Amount to Apply");
                //IF UnAppliedAmt >= "Gen. Journal Line".Amount THEN
                // amt := 0
                //ELSE
                //amt := UnAppliedAmt - "Gen. Journal Line".Amount;


                recPurch.Reset();
                recPurch.SetRange("No.", "Vendor Ledger Entry"."Document No.");
                if recPurch.FindSet() then;

                CheckTranslationManagement.InitTextVariable();
                CheckTranslationManagement.FormatNoText(AmountInWords, "Vendor Ledger Entry".Amount, "Vendor Ledger Entry"."Currency Code");

                recUser.Reset();
                recUser.SetRange("User Name", UserId);
                if recUser.FindSet() then;
                User := recUser."Full Name";
            end;

            trigger OnPreDataItem()
            begin
                UnAppliedAmt := 0;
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
        Clear(SrNo_VLE1);
    end;

    var
        CompanyInformation: Record "Company Information";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Vend: Record Vendor;
        Currency: Record Currency;
        DimensionSetEntry: Record "Dimension Set Entry";
        recPurch: Record "Purch. Inv. Header";
        recUser: Record User;
        CheckTranslationManagement: Report check;
        FormatAddr: Codeunit "Format Address";
        ReportTitle: Text[30];
        PaymentDiscountTitle: Text[30];
        CompanyAddr: array[8] of Text[50];
        VendAddr: array[8] of Text[50];
        RemainingAmount: Decimal;
        AppliedAmount: Decimal;
        NegPmtDiscInvCurrVendLedgEntry1: Decimal;
        NegPmtTolInvCurrVendLedgEntry1: Decimal;
        PmtDiscPmtCurr: Decimal;
        PmtTolPmtCurr: Decimal;
        NegShowAmountVendLedgEntry1: Decimal;
        Text003Txt: Label 'Payment Receipt';
        Text004Txt: Label 'Payment Voucher';
        Text006Txt: Label 'Payment Discount Given';
        Text007Txt: Label 'Payment Discount Received';
        CompanyInfoPhoneNoCaptionLbl: Label 'Phone No.';
        CompanyInfoGiroNoCaptionLbl: Label 'Giro No.';
        CompanyInfoBankNameCaptionLbl: Label 'Bank';
        CompanyInfoBankAccNoCaptionLbl: Label 'Account No.';
        RcptNoCaptionLbl: Label 'Receipt No.';
        CompanyInfoVATRegNoCaptionLbl: Label 'GST Registration No.';
        PostingDateCaptionLbl: Label 'Posting Date';
        AmtCaptionLbl: Label 'Amount';
        PymtAmtSpecCaptionLbl: Label 'Payment Amount Specification';
        PymtTolInvCurrCaptionLbl: Label 'Payment Tolerance';
        PymtAmtNotAllocatedCaptionLbl: Label 'Payment Amount Not Allocated';
        PymtAmtCaptionLbl: Label 'Payment Amount';
        ExternalDocNoCaptionLbl: Label 'External Document No.';
        UnAppliedAmt: Decimal;
        SrNo: Integer;
        Reference: Code[20];
        AmountInWords: array[2] of Text;
        User: Code[100];
        amt: Decimal;
        SrNo_Detail: Integer;
        SrNo_VLE1: Integer;
        VendLedTotal: Decimal;

    local procedure CurrencyCode(SrcCurrCode: Code[10]): Code[10]
    begin
        if SrcCurrCode = '' then
            exit(GeneralLedgerSetup."LCY Code");
        exit(SrcCurrCode);
    end;
}