pageextension 50133 "PaymentJournal_DAT" extends "Payment Journal"
{
    PromotedActionCategories = 'New,Process,Report,Bank,Prepare,Approve,Page,Post/Print,Line,Account,Check,Post';

    actions
    {
        modify(Post)
        {
            Visible = false;
        }
        modify(Preview)
        {
            Visible = false;
        }
        modify("Post and &Print")
        {
            Visible = false;
        }
        addafter(PrintCheck)
        {
            action(PaymentVoucher)
            {
                ApplicationArea = all;
                Caption = 'Payment Voucher';
                Promoted = true;
                PromotedIsBig = true;
                Image = PaymentJournal;
                PromotedCategory = Report;
                ToolTip = 'Executes the Payment Voucher action.';

                trigger OnAction()
                var
                    GenJournalLine: Record "Gen. Journal Line";
                begin
                    //DAT001 <<
                    GenJournalLine.Reset();
                    GenJournalLine.SETRANGE("Journal Template Name", Rec."Journal Template Name");
                    GenJournalLine.SETRANGE("Journal Batch Name", Rec."Journal Batch Name");
                    GenJournalLine.SETRANGE("Line No.", Rec."Line No.");
                    GenJournalLine.SETRANGE("Document No.", Rec."Document No.");
                    IF GenJournalLine.FindFirst() THEN
                        REPORT.RUNMODAL(report::"Payment Journal", TRUE, FALSE, GenJournalLine);
                    //DAT001 >>
                end;
            }
        }
        addafter(Post)
        {
            action(Custom_Post)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'P&ost';
                Image = PostOrder;
                Promoted = true;
                PromotedOnly = true;
                PromotedIsBig = true;
                PromotedCategory = Category12;
                ShortCutKey = 'F9';
                ToolTip = 'Finalize the document or journal by posting the amounts and quantities to the related accounts in your company books.';

                trigger OnAction()
                begin
                    Rec.TESTFIELD("Payment Reference");
                    Rec.TESTFIELD("External Document No.");//BEGSuba 10022019
                                                           //BEGNIYAZ
                    IF CONFIRM(Text002Msg, FALSE, Rec."Document No.") THEN begin
                        Rec.SendToPosting(Codeunit::"Gen. Jnl.-Post");
                        CurrentJnlBatchName := Rec.GetRangeMax("Journal Batch Name");
                        SetJobQueueVisibility();
                        CurrPage.Update(false);
                    end
                end;
            }
            action(Custom_Preview)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Preview Posting';
                Image = ViewPostedOrder;
                Promoted = true;
                PromotedOnly = true;
                PromotedIsBig = true;
                PromotedCategory = Category12;
                ShortCutKey = 'Ctrl+Alt+F9';
                ToolTip = 'Review the different types of entries that will be created when you post the document or journal.';

                trigger OnAction()
                var
                    GenJnlPost: Codeunit "Gen. Jnl.-Post";
                begin
                    Rec.TESTFIELD("Payment Reference");
                    Rec.TESTFIELD("External Document No.");//BEGSuba 10022019
                    GenJnlPost.Preview(Rec);
                end;
            }
            action(Custom_Post_and_Print)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Post and &Print';
                Image = PostPrint;
                Promoted = true;
                PromotedOnly = true;
                PromotedIsBig = true;
                PromotedCategory = Category12;
                ShortCutKey = 'Shift+F9';
                ToolTip = 'Finalize and prepare to print the document or journal. The values and quantities are posted to the related accounts. A report request window where you can specify what to include on the print-out.';

                trigger OnAction()
                begin

                    Rec.TESTFIELD("Payment Reference");
                    Rec.TESTFIELD("External Document No.");//BEGSuba 10022019
                                                           //BEGNIYAZ
                    IF CONFIRM(Text002Msg, FALSE, Rec."Document No.") THEN
                        Rec.SendToPosting(Codeunit::"Gen. Jnl.-Post+Print");
                    CurrentJnlBatchName := Rec.GetRangeMax("Journal Batch Name");
                    SetJobQueueVisibility();
                    CurrPage.Update(false);
                end;
            }
        }
        modify("Test Report")
        {
            Promoted = true;
            PromotedOnly = true;
            PromotedIsBig = true;
            PromotedCategory = Category12;
        }
    }
    local procedure SetJobQueueVisibility()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        JobQueueVisible: Boolean;
        JobQueuesUsed: Boolean;
    begin
        JobQueueVisible := Rec."Job Queue Status" = Rec."Job Queue Status"::"Scheduled for Posting";
        JobQueuesUsed := GeneralLedgerSetup.JobQueueActive();
    end;

    var
        Text002Msg: Label 'Did you printed the Payment Voucher report?';
}