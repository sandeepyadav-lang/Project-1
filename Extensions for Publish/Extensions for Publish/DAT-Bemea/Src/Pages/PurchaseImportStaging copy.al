page 50140 "Purchase Import Staging Card"
{
    Editable = true;
    PageType = Card;
    SourceTable = "Purchase Import Staging";
    Caption = 'Purchase Import Staging';
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;

                }
                field("LINE_NO."; Rec."LINE_NO.")
                {
                    ApplicationArea = All;
                }
                field(ENTRY_ID; Rec.ENTRY_ID)
                {
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(TRX_DATE; Rec.TRX_DATE)
                {
                    ApplicationArea = All;
                }
                field(CURRENCY_CODE_SH; Rec.CURRENCY_CODE_SH)
                {
                    ApplicationArea = All;
                }
                field(DATA_SOURCE; Rec.DATA_SOURCE)
                {
                    ApplicationArea = All;
                }
                field(SRVTYPCOD; Rec.SRVTYPCOD)
                {
                    ApplicationArea = All;
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    ApplicationArea = All;
                }
                field("Purchase Cost incl all Taxes"; Rec."Purchase Cost incl all Taxes")
                {
                    ApplicationArea = All;
                }
                field(BOOKING_ID; Rec.BOOKING_ID)
                {
                    ApplicationArea = All;
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = All;
                }
                field(SUPCOD; Rec.SUPCOD)
                {
                    ApplicationArea = All;
                }
                field(SRVDSTCIT; Rec.SRVDSTCIT)
                {
                    ApplicationArea = All;
                }
                field(SRVCODDSC; Rec.SRVCODDSC)
                {
                    ApplicationArea = All;
                }
                field(UPDDT; Rec.UPDDT)
                {
                    ApplicationArea = All;
                }
                field(PSTDT; Rec.PSTDT)
                {
                    ApplicationArea = All;
                }
                field("Voucher Number"; Rec."Voucher Number")
                {
                    ApplicationArea = All;
                }
                field(Sucess; Rec.Sucess)
                {
                    ApplicationArea = All;
                }
                // ---- Hidden from front end (as per requirement) ----
                field("Business Entity"; Rec."Business Entity")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(DUE_DATE; Rec.DUE_DATE)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(TRANSACTION_ID; Rec.TRANSACTION_ID)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("User Defined 2_SL"; Rec."User Defined 2_SL")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(PAXNAM; Rec.PAXNAM)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(ORIG_SYSTEM_REF_LINE_ID; Rec.ORIG_SYSTEM_REF_LINE_ID)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Booked Under Company"; Rec."Booked Under Company")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(ProcessNew)
            {
                Caption = 'Process';
                Image = Post;
                Promoted = true;
                ApplicationArea = all;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Executes the Process action.';

                trigger OnAction()
                var
                    RunAutoProcess: Codeunit "Test Run Auto Process";
                begin
                    RunAutoProcess.SetManual(true);
                    RunAutoProcess.Run(Rec);
                end;
            }
        }
    }

    var
        CompInfo: Record "Company Information";
        PostCode: Record "Post Code";
        recStaging: Record "Staging Table";
}
