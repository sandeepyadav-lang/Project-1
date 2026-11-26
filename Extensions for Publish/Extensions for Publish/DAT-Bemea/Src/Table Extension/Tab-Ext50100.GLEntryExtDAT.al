tableextension 50100 GLEntryExt_DAT extends "G/L Entry"
{
    fields
    {
        field(50001; TRX_Date; Date)
        {
            Caption = 'TRX_Date';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50002; SRVDTFRM; Date)
        {
            Caption = 'SRVDTFRM';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50003; "Booking ID Filter"; Code[20])
        {
            Caption = 'Booking ID Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50004; "Voucher No Filter"; Code[20])
        {
            Caption = 'Voucher No Filter';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50005; "Agent Reference"; Text[50])
        {
            Caption = 'Agent Reference';
            Description = 'BEGNIYAZ';
            DataClassification = ToBeClassified;
        }
        field(50006; "Staging Line No."; Integer)
        {
            Caption = 'Staging Line No.';
            Description = 'DAT001';
            DataClassification = ToBeClassified;
        }
        // field(50009; "Customer/Supplier Name"; Text[50])
        field(50009; "Customer/Supplier Name"; Text[100])
        {
            Caption = 'Customer/Supplier Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50011; "Item Type Code"; Code[30])
        {
            Caption = 'Item Type Code';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50012; "Org.System Line No."; Integer)
        {
            Caption = 'Org.System Line No.';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50100; "User Created Name"; Text[50])
        {
            Caption = 'User Created Name';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50101; "User Created Date"; DateTime)
        {
            Caption = 'User Created Date';
            Description = '//BEGSuba';
            DataClassification = ToBeClassified;
        }
        field(50102; "From Template"; Boolean)
        {
            Caption = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            DataClassification = ToBeClassified;
        }
        field(50103; "From Template Post"; Boolean)
        {
            CaptionML = ENU = 'From Template';
            Description = 'Pradeep@BEG/24.12.2020';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = Lookup("Vendor Ledger Entry"."From Template" WHERE("Document No." = FIELD("Document No.")));
        }
    }

    // procedure UpdateGLentriesFIeldsValue(GenJournalLine: Record "Gen. Journal Line");
    // var
    //     GLEntry: Record "G/L Entry";
    // begin
    //     if GenJournalLine."Tax Area Code" = '' then begin
    //         GLEntry.Reset();
    //         GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
    //         GLEntry.SetFilter("Tax Area Code", '%1', '');
    //         if GLEntry.FindSet() then begin
    //             SalesInvoiceHeader.Reset();
    //             SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
    //             //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
    //             if SalesInvoiceHeader.FindFirst() then begin
    //                 //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
    //                 GLEntry.ModifyAll("Tax Area Code", SalesInvoiceHeader."Tax Area Code");
    //                 exit;
    //             end;
    //             SalesCrMemoHeader.Reset();
    //             SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
    //             //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
    //             if SalesCrMemoHeader.FindFirst() then begin
    //                 //GenJnLineField."Tax Area Code":=SalesCrMemoHeader."Tax Area Code";
    //                 GLEntry.ModifyAll("Tax Area Code", SalesCrMemoHeader."Tax Area Code");
    //                 exit;
    //             end;

    //             PurchInvHeader.Reset();
    //             PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
    //             //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
    //             if PurchInvHeader.FindFirst() then begin
    //                 //GenJnLineField."Tax Area Code":=recPH."Tax Area Code";
    //                 GLEntry.ModifyAll("Tax Area Code", PurchInvHeader."Tax Area Code");
    //                 exit;
    //             end;

    //             PurchCrMemoHdr.Reset();
    //             PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
    //             //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
    //             if PurchCrMemoHdr.FindFirst() then begin
    //                 //GenJnLineField."Tax Area Code":=PurchCrMemoHdr."Tax Area Code";
    //                 GLEntry.ModifyAll("Tax Area Code", PurchCrMemoHdr."Tax Area Code");
    //                 exit;
    //             end;
    //         end;
    //     end;
    //     //UpdateFromTemplate(GenJnLineField);
    // end;

    procedure UpdateGLentriesTRXDateValue(GenJournalLine: Record "Gen. Journal Line"): Date;
    var
        GLEntry: Record "G/L Entry";
    begin
        if GenJournalLine.TRX_Date = 0D then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader.TRX_Date);

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(SalesCrMemoHeader.TRX_Date);


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(PurchInvHeader.TRX_Date);


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(PurchCrMemoHdr.TRX_Date);

            end;
        end;
    end;

    procedure UpdateGLentriesSRVdateValue(GenJournalLine: Record "Gen. Journal Line"): Date;
    var
        GLEntry: Record "G/L Entry";
    Begin
        if GenJournalLine.SRVDTFRM = 0D then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader.SRVDTFRM);

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(SalesCrMemoHeader.SRVDTFRM);


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(PurchInvHeader.SRVDTFRM);


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(PurchCrMemoHdr.SRVDTFRM);
            END;
        END;
    END;

    procedure UpdateGLentriesBookingIDValue(GenJournalLine: Record "Gen. Journal Line"): Code[50];
    var
        GLEntry: Record "G/L Entry";
    Begin
        if GenJournalLine."Booking ID Filter" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER("Booking ID Filter",'%1','');
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader."Booking ID Filter");
                //recGLE.MODIFYALL("Booking ID Filter",recSH."Booking ID Filter");
                //EXIT;

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=SalesCrMemoHeader."Tax Area Code";
                    exit(SalesCrMemoHeader."Booking ID Filter");
                //recGLE.MODIFYALL("Booking ID Filter",SalesCrMemoHeader."Booking ID Filter");
                //EXIT;


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recPH."Tax Area Code";
                    exit(PurchInvHeader."Booking ID Filter");
                //recGLE.MODIFYALL("Booking ID Filter",recPH."Booking ID Filter");
                //EXIT;


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    //GenJnLineField."Tax Area Code":=PurchCrMemoHdr."Tax Area Code";
                    exit(PurchInvHeader."Booking ID Filter");
                //recGLE.MODIFYALL("Booking ID Filter",PurchCrMemoHdr."Booking ID Filter");
                //EXIT;

            end;
        end;
    end;

    procedure UpdateGLentriesVoucherValue(GenJournalLine: Record "Gen. Journal Line"): Code[50];
    var
        GLEntry: Record "G/L Entry";
    begin
        if GenJournalLine."Voucher No Filter" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader."Voucher No Filter");

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(SalesCrMemoHeader."Voucher No Filter");


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //PurchInvHeader.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(PurchInvHeader."Voucher No Filter");


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(PurchCrMemoHdr."Voucher No Filter");

            end;
        end;
    end;

    procedure UpdateGLentriesAgentRefValue(GenJournalLine: Record "Gen. Journal Line"): Text[100];
    var
        GLEntry: Record "G/L Entry";
    begin
        if GenJournalLine."Agent Reference" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader."Agent Reference");

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(SalesCrMemoHeader."Agent Reference");


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(PurchInvHeader."Agent Reference");


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(PurchCrMemoHdr."Agent Reference");

            end;
        end;
    end;

    procedure UpdateGLentriesCustSuppValue(GenJournalLine: Record "Gen. Journal Line"): Text[100];
    var
        GLEntry: Record "G/L Entry";
    Begin
        if GenJournalLine."Customer/Supplier Name" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(SalesInvoiceHeader."Sell-to Customer Name");

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(SalesCrMemoHeader."Sell-to Customer Name");


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(PurchInvHeader."Buy-from Vendor Name");


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(PurchCrMemoHdr."Buy-from Vendor Name");
            end;
        end;
    end;

    procedure UpdateGLentriesTaxAreCode(GenJournalLine: Record "Gen. Journal Line"): Code[10];
    var
        GLEntry: Record "G/L Entry";
    begin
        if GenJournalLine."Tax Area Code" = '' then begin
            GLEntry.Reset();
            GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
            //recGLE.SETFILTER(TRX_Date,'%1',0D);
            if not GLEntry.IsEmpty() then begin
                SalesInvoiceHeader.Reset();
                SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesInvoiceHeader.FindFirst() then
                    //GenJnLineField."Tax Area Code":=recSH."Tax Area Code";
                    exit(CopyStr(SalesInvoiceHeader."Tax Area Code", 1, 10));

                SalesCrMemoHeader.Reset();
                SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if SalesCrMemoHeader.FindFirst() then
                    exit(CopyStr(SalesCrMemoHeader."Tax Area Code", 1, 10));


                PurchInvHeader.Reset();
                PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
                //recPH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchInvHeader.FindFirst() then
                    exit(CopyStr(PurchInvHeader."Tax Area Code", 1, 10));


                PurchCrMemoHdr.Reset();
                PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
                //recSH.SETRANGE("Document Type",GenJnLineField."Document Type");
                if PurchCrMemoHdr.FindFirst() then
                    exit(CopyStr(PurchCrMemoHdr."Tax Area Code", 1, 10));
            end;
        end;
    end;

    procedure UpdateFromTemplate(GenJournalLine: Record "Gen. Journal Line");
    var
        GLEntry: Record "G/L Entry";
    begin
        GLEntry.Reset();
        GLEntry.SetRange("Document No.", GenJournalLine."Document No.");
        //recGLE.SETFILTER("From Template",'%1',FALSE);
        if GLEntry.FindSet() then begin
            SalesInvoiceHeader.Reset();
            SalesInvoiceHeader.SetRange("No.", GenJournalLine."Document No.");
            if SalesInvoiceHeader.FindFirst() then begin
                if SalesInvoiceHeader."From Template" = true then
                    GLEntry.ModifyAll("From Template", SalesInvoiceHeader."From Template");
                exit;
            end;
            SalesCrMemoHeader.Reset();
            SalesCrMemoHeader.SetRange("No.", GenJournalLine."Document No.");
            if SalesCrMemoHeader.FindFirst() then begin
                if SalesCrMemoHeader."From Template" = true then
                    GLEntry.ModifyAll("From Template", SalesCrMemoHeader."From Template");
                exit;
            end;

            PurchInvHeader.Reset();
            PurchInvHeader.SetRange("No.", GenJournalLine."Document No.");
            if PurchInvHeader.FindFirst() then begin
                if PurchInvHeader."From Template" = true then
                    GLEntry.ModifyAll("From Template", PurchInvHeader."From Template");
                exit;
            end;

            PurchCrMemoHdr.Reset();
            PurchCrMemoHdr.SetRange("No.", GenJournalLine."Document No.");
            if PurchCrMemoHdr.FindFirst() then begin
                if PurchCrMemoHdr."From Template" = true then
                    GLEntry.ModifyAll("From Template", PurchCrMemoHdr."From Template");
                exit;
            end;
        end;
    end;

    var
        User: Record User;
        Vendor: Record Vendor;
        SalesInvoiceHeader: Record "Sales Invoice Header";
        PurchInvHeader: Record "Purch. Inv. Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.";
}