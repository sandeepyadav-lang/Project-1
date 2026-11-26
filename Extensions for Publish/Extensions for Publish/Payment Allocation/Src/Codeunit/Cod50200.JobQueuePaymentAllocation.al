codeunit 50200 "Job Queue - Payment Allocation"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var
        PaymentAllocationHeader: Record "Payment Allocation Header";
        PaymentAllocationManagement: Codeunit "Payment Allocation Management";
    begin
        case Rec."Parameter String" of
            'Payment Allocation Management':
                begin
                    PaymentAllocationHeader.Reset();
                    if PaymentAllocationHeader.FindSet() then
                        repeat
                            PaymentAllocationManagement.Run(PaymentAllocationHeader)
                        until PaymentAllocationHeader.Next() = 0;
                end;
        end;
    end;
}