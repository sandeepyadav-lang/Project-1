report 50101 "Future Transaction Report"
{
    // //PTA 03/10/18 V01 Created Report for Future Transaction
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    RDLCLayout = './Src/Report/Custom Reports/Layouts/FutureTransactionReport.rdl';


    dataset
    {
        dataitem(Customer; "G/L Entry")
        {
            DataItemTableView = where("Source Type" = filter(Customer),
                                      "Document Type" = filter(Invoice),
                                      "Debit Amount" = filter(> 0));
            column(COMPANYNAME; CompanyName)
            {
            }
            // column(CurrReport_PAGENO; CurrReport.PageNo())
            // {
            // }
            column(PAGENOCaption; PAGENOCaptionLbl)
            {
            }
            column(DebitAmount_Customer; "Debit Amount")
            {
            }
            column(CreditAmount_Customer; "Credit Amount")
            {
            }
            column(PostingDate_Customer; Format("Posting Date"))
            {
            }
            column(DocumentType_Customer; "Document Type")
            {
            }
            column(DocumentNoCustomer; "Document No.")
            {
            }
            column(SourceType_Customer; "Source Type")
            {
            }
            column(SourceNo_Customer; "Source No.")
            {
            }
            column(g_txtBookingRefValue_Customer; g_txtBookingRefValue)
            {
            }
            column(g_txtVoucherNoValue_Customer; g_txtVoucherNoValue)
            {
            }
            column(g_cdeCurrCode_Customer; g_cdeCurrCode)
            {
            }
            column(g_decLineAmt_Customer; g_decLineAmt)
            {
            }
            column(g_decLineAmtBase_Customer; g_decLineAmtBase)
            {
            }
            column(PeriodIn_Customer; Date2DMY("Posting Date", 2))
            {
            }

            trigger OnAfterGetRecord()
            begin
                if g_txtTransactionNo = Customer."Transaction No." then
                    CurrReport.Skip();
                g_txtTransactionNo := Customer."Transaction No.";


                Clear(g_recSalesInvoiceHeader);
                if not g_recSalesInvoiceHeader.Get(Customer."Document No.") then
                    CurrReport.Skip();


                g_recSalesReceivablesSetup.Get();
                Clear(g_txtBookingRefValue);
                Clear(g_recDimensionSetEntry);
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", Customer."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Booking Reference");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_txtBookingRefValue := g_recDimensionSetEntry."Dimension Value Name";
                end;

                g_recSalesReceivablesSetup.Get();
                Clear(g_txtVoucherNoValue);
                Clear(g_recDimensionSetEntry);
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", Customer."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Voucher No.");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_txtVoucherNoValue := g_recDimensionSetEntry."Dimension Value Name";
                end;


                Clear(g_cdeCurrCode);

                g_recGeneralLedgerSetup.Get();
                if g_recSalesInvoiceHeader."Currency Code" <> '' then
                    g_cdeCurrCode := g_recSalesInvoiceHeader."Currency Code"
                else
                    g_cdeCurrCode := g_recGeneralLedgerSetup."LCY Code";

                Clear(g_decDocCF);
                if g_cdeCurrCode = '' then
                    g_decDocCF := 1
                else
                    g_decDocCF := g_recSalesInvoiceHeader."Currency Factor";


                Clear(g_decLineAmt);
                Clear(g_decLineAmtBase);
                g_recSalesInvoiceLine.Reset();
                g_recSalesInvoiceLine.SetRange("Document No.", g_recSalesInvoiceHeader."No.");
                if g_recSalesInvoiceLine.FindSet() then
                    repeat
                        g_decLineAmt += g_recSalesInvoiceLine."Line Amount";

                        if g_cdeCurrCode <> g_recGeneralLedgerSetup."LCY Code" then
                            g_decLineAmtBase += g_recCurrencyExchangeRate.ExchangeAmtFCYToLCY(g_recSalesInvoiceHeader."Posting Date", CopyStr(g_cdeCurrCode, 1, 10), g_recSalesInvoiceLine."Line Amount", g_decDocCF)
                        else
                            g_decLineAmtBase += g_recSalesInvoiceLine."Line Amount"
                    until g_recSalesInvoiceLine.Next() = 0;
            end;
        }
        dataitem(Vendor; "G/L Entry")
        {
            DataItemTableView = where("Source Type" = filter(Vendor),
                                      "Document Type" = filter(Invoice),
                                      "Credit Amount" = filter(> 0));
            column(DebitAmount_Vendor; "Debit Amount")
            {
            }
            column(CreditAmount_Vendor; "Credit Amount")
            {
            }
            column(PostingDate_Vendor; FORMAT("Posting Date"))
            {
            }
            column(DocumentType_Vendor; "Document Type")
            {
            }
            column(DocumentNo_Vendor; "Document No.")
            {
            }
            column(SourceType_Vendor; "Source Type")
            {
            }
            column(SourceNo_Vendor; "Source No.")
            {
            }
            column(g_txtBookingRefValue_Vendor; g_txtBookingRefValue)
            {
            }
            column(g_txtVoucherNoValue_Vendor; g_txtVoucherNoValue)
            {
            }
            column(g_cdeCurrCode_Vendor; g_cdeCurrCode)
            {
            }
            column(g_decLineAmt_Vendor; g_decLineAmt)
            {
            }
            column(g_decLineAmtBase_Vendor; g_decLineAmtBase)
            {
            }
            column(PeriodIn_Vendor; Date2DMY("Posting Date", 2))
            {
            }

            trigger OnAfterGetRecord()
            begin
                g_recSalesReceivablesSetup.Get();
                Clear(g_txtBookingRefValue);
                Clear(g_recDimensionSetEntry);
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", Customer."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Booking Reference");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_txtBookingRefValue := g_recDimensionSetEntry."Dimension Value Name";
                end;

                g_recSalesReceivablesSetup.Get();
                Clear(g_txtVoucherNoValue);
                Clear(g_recDimensionSetEntry);
                g_recDimensionSetEntry.Reset();
                g_recDimensionSetEntry.SetRange("Dimension Set ID", Customer."Dimension Set ID");
                g_recDimensionSetEntry.SetRange("Dimension Code", g_recSalesReceivablesSetup."Voucher No.");
                if g_recDimensionSetEntry.FindFirst() then begin
                    g_recDimensionSetEntry.CalcFields(g_recDimensionSetEntry."Dimension Value Name");
                    g_txtVoucherNoValue := g_recDimensionSetEntry."Dimension Value Name";
                end;

                Clear(g_recPurchInvHeader);
                if not g_recPurchInvHeader.Get(Vendor."Document No.") then
                    CurrReport.Skip();


                Clear(g_cdeCurrCode);

                g_recGeneralLedgerSetup.Get();
                if g_recPurchInvHeader."Currency Code" <> '' then
                    g_cdeCurrCode := g_recPurchInvHeader."Currency Code"
                else
                    g_cdeCurrCode := g_recGeneralLedgerSetup."LCY Code";

                Clear(g_decDocCF);
                if g_cdeCurrCode = '' then
                    g_decDocCF := 1
                else
                    g_decDocCF := g_recPurchInvHeader."Currency Factor";


                Clear(g_decLineAmt);
                Clear(g_decLineAmtBase);
                g_recPurchInvLine.Reset();
                g_recPurchInvLine.SetRange("Document No.", g_recPurchInvHeader."No.");
                if g_recPurchInvLine.FindSet() then
                    repeat
                        g_decLineAmt += g_recPurchInvLine."Line Amount";

                        if g_cdeCurrCode <> g_recGeneralLedgerSetup."LCY Code" then
                            g_decLineAmtBase += g_recCurrencyExchangeRate.ExchangeAmtFCYToLCY(g_recPurchInvHeader."Posting Date", CopyStr(g_cdeCurrCode, 1, 10), g_recPurchInvLine."Line Amount", g_decDocCF)
                        else
                            g_decLineAmtBase += g_recPurchInvLine."Line Amount"
                    until g_recPurchInvLine.Next() = 0;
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
        ReportTitleLbl = 'Future Transaction Report';
        LedgerLbl = 'Ledger';
        CodeLbl = 'Code';
        TranDateLbl = 'Tran Date';
        ReferenceLbl = 'Reference';
        TransactionLbl = 'Transaction';
        CurrencyLbl = 'Currency';
        DebitLbl = 'Debit';
        CreditLbl = 'Credit';
        DebitBaseLbl = 'Debit Base';
        CreditBaseLbl = 'Credit Base';
        PeriodInLbl = 'Period-In';
        PeriodOutLbl = 'Period-Out';
        TotalGLLbl = 'Total For GL Account';
        BalanceAmtLbl = 'Balance Amount';
    }

    var
        g_recSalesReceivablesSetup: Record "Sales & Receivables Setup";
        g_recDimensionSetEntry: Record "Dimension Set Entry";
        g_recGeneralLedgerSetup: Record "General Ledger Setup";
        g_recSalesInvoiceHeader: Record "Sales Invoice Header";
        g_recSalesInvoiceLine: Record "Sales Invoice Line";
        g_recPurchInvHeader: Record "Purch. Inv. Header";
        g_recPurchInvLine: Record "Purch. Inv. Line";
        g_recCurrencyExchangeRate: Record "Currency Exchange Rate";
        g_txtBookingRefValue: Text;
        g_txtVoucherNoValue: Text;
        g_cdeCurrCode: Code[20];
        g_decLineAmt: Decimal;
        g_decLineAmtBase: Decimal;
        PAGENOCaptionLbl: Label 'Page';
        g_decDocCF: Decimal;
        g_txtTransactionNo: Integer;
}