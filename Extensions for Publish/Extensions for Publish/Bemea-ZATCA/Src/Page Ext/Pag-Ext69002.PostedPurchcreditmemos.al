pageextension 69002 PostedPurchcreditmemos extends "Posted Purchase Credit Memo"
{

    layout
    {
        addafter(IncomingDocAttachFactBox)
        {
            part("QR Code"; "Sales Cr. ZATCA QR Code")
            {
                Caption = 'ZATCA QR Code';
                SubPageLink = "No." = field("No.");
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        addafter("&Print")
        {
            action("Generate ZATCA E-Invoice")
            {
                ApplicationArea = Basic, Suite;
                Image = ExportFile;
                // Promoted = true;
                // PromotedCategory = Category10;
                ToolTip = 'Specifies the function through which Json file will be generated.';
                trigger OnAction()
                var
                    PurchCRHeader: Record "Purch. Cr. Memo Hdr.";
                //eInvoiceManagement: Codeunit "Zatca Purch. E-Invoice Mgt.";
                begin
                    PurchCRHeader.Reset();
                    PurchCRHeader.SetRange("No.", Rec."No.");
                    if not PurchCRHeader.IsEmpty then ;
                        // Clear(eInvoiceManagement);
                        // PurchCRHeader.Mark(true);
                        // eInvoiceManagement.SetCrMemoHeader(PurchCRHeader);
                        // eInvoiceManagement.Run();
                   
                end;
            }
        }
    }
}