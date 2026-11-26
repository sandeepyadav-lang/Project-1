report 50114 "Update GL Entries"
{
    Permissions = TableData "G/L Entry" = rm;
    ApplicationArea = all;
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    dataset
    {
        dataitem("G/L Entry"; "G/L Entry")
        {
            DataItemTableView = where("Source Type" = filter(Vendor | Customer));
            RequestFilterFields = "Source Type", "Document No.";

            trigger OnAfterGetRecord()
            var
                Customer: Record Customer;
                Vendor: Record Vendor;
            begin
                if "G/L Entry"."Source Type" = "G/L Entry"."Source Type"::Customer then
                    if Customer.Get("G/L Entry"."Source No.") then
                        "G/L Entry"."Customer/Supplier Name" := Customer.Name;
                // "G/L Entry"."Customer/Supplier Name" := CopyStr(Customer.Name, 1, 50);
                if "G/L Entry"."Source Type" = "G/L Entry"."Source Type"::Vendor then
                    if Vendor.Get("G/L Entry"."Source No.") then
                        "G/L Entry"."Customer/Supplier Name" := Vendor.Name;
                // "G/L Entry"."Customer/Supplier Name" := CopyStr(Vendor.Name, 1, 50);
                "G/L Entry".Modify();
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
    }

    trigger OnPostReport()
    begin
        Message('Data update Successfully.');
    end;
}