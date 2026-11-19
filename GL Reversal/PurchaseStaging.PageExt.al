// pageextension 50112 "Staging Cancel Status" extends "Purchase Line - Staging"
// {
//     layout
//     {
//         addlast(Group)
//         {
//             field(Cancel; Rec.Reversed)
//             {
//                 ApplicationArea = All;
//                 Caption = 'Cancel';
//                 Editable = false;
//                 ToolTip = 'Indicates whether the matching original G/L entries have been reversed.';
//             }
//         }
//     }

//     actions
//     {
//         addlast(Processing)
//         {
//             action(ReverseRelatedGLEntries)
//             {
//                 ApplicationArea = All;
//                 Caption = 'Reverse Related G/L Entries';
//                 Image = ReverseRegister;
//                 Scope = Repeater;
//                 ToolTip = 'Reverses the complete G/L transactions matching the selected staging lines.';

//                 trigger OnAction()
//                 var
//                     SelectedLines: Record "Purchase Line - Staging";
//                     ReversalManagement: Codeunit "Staging Reversal Management";
//                 begin
//                     CurrPage.SetSelectionFilter(SelectedLines);
//                     ReversalManagement.ReverseSelected(SelectedLines);
//                     CurrPage.Update(false);
//                 end;
//             }
//             action(CheckGLReversalStatus)
//             {
//                 ApplicationArea = All;
//                 Caption = 'Check G/L Reversal Status';
//                 Image = Refresh;
//                 ToolTip = 'Queues a check that marks Cancel for staging lines whose original G/L entries are already reversed.';

//                 trigger OnAction()
//                 var
//                     StatusScheduler: Codeunit "Staging Cancel Scheduler";
//                 begin
//                     StatusScheduler.Schedule();
//                 end;
//             }
//         }
//     }
// }
