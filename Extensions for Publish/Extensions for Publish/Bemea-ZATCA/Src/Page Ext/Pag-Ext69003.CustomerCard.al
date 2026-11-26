pageextension 69003 "Customer Card" extends "Customer Card"
{
    layout
    {
        addafter(AddressDetails)
        {
            group(AddressDetailsArabic)
            {
                Caption = 'Arabic Address Details';
                field("Arabic Name"; Rec."Arabic Name")
                {
                    Caption = 'Name';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field("Arabic Address"; Rec."Arabic Address")
                {
                    Caption = 'Address';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Address field.';
                }
                field("Arabic Address 2"; Rec."Arabic Address 2")
                {
                    Caption = 'Address 2';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Address 2 field.';
                }
                field("Arabic City"; Rec."Arabic City")
                {
                    Caption = 'City';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the City field.';
                }
                field("Arabic Country"; Rec."Arabic Country")
                {
                    Caption = 'Country';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Country field.';
                }
                field("PO Box"; Rec."PO Box")
                {
                    Caption = 'PO Box';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PO Box field.';
                }
            }
        }
        addlast(content)
        {
            group(ZATCA)
            {
                field("Client ID"; Rec."Client ID")
                {
                    ApplicationArea = All;
                    Visible = true;
                    ToolTip = 'Specifies the value of the Client ID field.';
                }
                field("Client ID Type"; Rec."Client ID Type")
                {
                    ApplicationArea = All;
                    Visible = true;
                    ToolTip = 'Specifies the value of the Client ID Type field.';
                }
                field("Client No"; Rec."Client No")
                {
                    ApplicationArea = All;
                    Visible = true;
                    ToolTip = 'Specifies the value of the Client No field.';
                }
            }
        }


        addafter(Name)
        {
            field(Type; Rec.Type)
            {
                Caption = 'Type';
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Type field.';
            }
        }
    }
}