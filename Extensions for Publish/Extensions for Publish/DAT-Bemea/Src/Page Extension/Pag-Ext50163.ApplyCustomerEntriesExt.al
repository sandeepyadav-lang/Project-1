pageextension 50163 ApplyCustomerEntriesExt extends "Apply Customer Entries"
{
    layout
    {
        addafter(Positive)
        {
            field("Booking ID Filter"; Rec."Booking ID Filter")
            {
                ApplicationArea = all;
                Editable = false;
                Caption = 'Booking ID Filter';
                ToolTip = 'Specifies the value of the Booking ID Filter field.';
            }
        }
    }
}