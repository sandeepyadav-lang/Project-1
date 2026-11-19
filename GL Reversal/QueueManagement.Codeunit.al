// codeunit 50102 "Staging Cancel Scheduler"
// {
//     procedure Schedule()
//     var
//         JobQueueEntry: Record "Job Queue Entry";
//     begin
//         JobQueueEntry."Object Type to Run" := JobQueueEntry."Object Type to Run"::Codeunit;
//         JobQueueEntry."Object ID to Run" := Codeunit::"Staging Cancel Status Job";
//         JobQueueEntry."Earliest Start Date/Time" := CurrentDateTime();
//         JobQueueEntry."Maximum No. of Attempts to Run" := 1;
//         JobQueueEntry.Description := JobDescriptionLbl;
//         Codeunit.Run(Codeunit::"Job Queue - Enqueue", JobQueueEntry);
//         Message(ScheduledMsg);
//     end;

//     var
//         JobDescriptionLbl: Label 'Check staging G/L reversal status';
//         ScheduledMsg: Label 'The G/L reversal status check was added to the job queue.';
// }
