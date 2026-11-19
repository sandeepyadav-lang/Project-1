// tableextension 50102 "Customer Ledger Entry" extends "Cust. Ledger Entry"
// {
//     fields
//     {
//         field(50099; "User Id"; Code[50])
//         {
//             Caption = 'User Id';
//             FieldClass = FlowField;
//             CalcFormula = Lookup("Vendor Ledger Entry"."User ID" WHERE("Document No." = FIELD("Document No.")));
//         }
//         field(50100; "User Created Name"; Text[50])
//         {
//             Caption = 'User Created Name';
//             Description = '//BEGSuba';
//             DataClassification = ToBeClassified;
//         }
//     }
// }
