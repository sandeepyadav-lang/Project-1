// codeunit 50104 "Staging Cancel Status Job"
// {
//     TableNo = "Job Queue Entry";

//     trigger OnRun()
//     var
//         StagingLine: Record "Purchase Line - Staging";
//     begin
//         StagingLine.SetRange(Reversed, false);
//         if not StagingLine.FindSet(true) then
//             exit;

//         repeat
//             if AllOriginalEntriesReversed(StagingLine."Document No.") then begin
//                 StagingLine.Reversed := true;
//                 StagingLine.Modify();
//             end;
//         until StagingLine.Next() = 0;
//     end;

//     local procedure AllOriginalEntriesReversed(DocumentNo: Code[20]): Boolean
//     var
//         GLEntry: Record "G/L Entry";
//     begin
//         if DocumentNo = '' then
//             exit(false);

//         GLEntry.SetRange("Document No.", DocumentNo);
//         GLEntry.SetRange("Reversed Entry No.", 0);
//         if not GLEntry.FindSet() then
//             exit(false);

//         repeat
//             if not GLEntry.Reversed then
//                 exit(false);
//         until GLEntry.Next() = 0;

//         exit(true);
//     end;
// }
