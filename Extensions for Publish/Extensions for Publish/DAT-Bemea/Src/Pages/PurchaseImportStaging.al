page 50139 "Purchase Import Staging"
{
    Editable = true;
    PageType = List;
    SourceTable = "Purchase Import Staging";
    Caption = 'Purchase Import Staging';
    CardPageId = "Purchase Import Staging Card";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                // ---- Excel Import Template columns (in template order) ----
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("LINE_NO."; Rec."LINE_NO.")
                {
                    ApplicationArea = All;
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
                // ---- Other visible fields ----
                field(ENTRY_ID; Rec.ENTRY_ID)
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
                    Visible = false;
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
            action(ImportFromExcel)
            {
                Caption = 'Import from Excel';
                Image = ImportExcel;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;
                ToolTip = 'Import staging lines from the Excel template.';

                trigger OnAction()
                var
                    PurchImportStagingExcel: Codeunit "Purch. Import Staging Excel";
                begin
                    PurchImportStagingExcel.ImportFromExcel();
                    CurrPage.Update(false);
                end;
            }

        }
    }

    var
        CompInfo: Record "Company Information";
        PostCode: Record "Post Code";
        recStaging: Record "Staging Table";
}
