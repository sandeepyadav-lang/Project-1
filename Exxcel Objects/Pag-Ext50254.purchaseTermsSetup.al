pageextension 50254 "Purchase Terms Setup Page Ext" extends "Purchases & Payables Setup"
{
    layout
    {
        addlast(Content)
        {
            group(PurchaseTerms1)
            {
                Caption = 'Purchase Terms - Part 1';
                field(Terms1; Terms1)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(1, Terms1);
                    end;
                }
            }
            group(PurchaseTerms2)
            {
                Caption = 'Purchase Terms - Part 2';
                field(Terms2; Terms2)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(2, Terms2);
                    end;
                }
            }
            group(PurchaseTerms3)
            {
                Caption = 'Purchase Terms - Part 3';
                field(Terms3; Terms3)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(3, Terms3);
                    end;
                }
            }
            group(PurchaseTerms4)
            {
                Caption = 'Purchase Terms - Part 4';
                field(Terms4; Terms4)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(4, Terms4);
                    end;
                }
            }
            group(PurchaseTerms5)
            {
                Caption = 'Purchase Terms - Part 5';
                field(Terms5; Terms5)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(5, Terms5);
                    end;
                }
            }
            group(PurchaseTerms6)
            {
                Caption = 'Purchase Terms - Part 6';
                field(Terms6; Terms6)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(6, Terms6);
                    end;
                }
            }
            group(PurchaseTerms7)
            {
                Caption = 'Purchase Terms - Part 7';
                field(Terms7; Terms7)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(7, Terms7);
                    end;
                }
            }
            group(PurchaseTerms8)
            {
                Caption = 'Purchase Terms - Part 8';
                field(Terms8; Terms8)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(8, Terms8);
                    end;
                }
            }
            group(PurchaseTerms9)
            {
                Caption = 'Purchase Terms - Part 9';
                field(Terms9; Terms9)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(9, Terms9);
                    end;
                }
            }
            group(PurchaseTerms10)
            {
                Caption = 'Purchase Terms - Part 10';
                field(Terms10; Terms10)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(10, Terms10);
                    end;
                }
            }
            group(PurchaseTerms11)
            {
                Caption = 'Purchase Terms - Part 11';
                field(Terms11; Terms11)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(11, Terms11);
                    end;
                }
            }
            group(PurchaseTerms12)
            {
                Caption = 'Purchase Terms - Part 12';
                field(Terms12; Terms12)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(12, Terms12);
                    end;
                }
            }
            group(PurchaseTerms13)
            {
                Caption = 'Purchase Terms - Part 13';
                field(Terms13; Terms13)
                {
                    ApplicationArea = All;
                    ExtendedDatatype = RichContent;
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        SaveTerms(13, Terms13);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        Rec.CalcFields("Purchase Terms 1", "Purchase Terms 2", "Purchase Terms 3", "Purchase Terms 4", "Purchase Terms 5", "Purchase Terms 6", "Purchase Terms 7", "Purchase Terms 8", "Purchase Terms 9", "Purchase Terms 10", "Purchase Terms 11", "Purchase Terms 12", "Purchase Terms 13");
        Terms1 := ReadTerms(1);
        Terms2 := ReadTerms(2);
        Terms3 := ReadTerms(3);
        Terms4 := ReadTerms(4);
        Terms5 := ReadTerms(5);
        Terms6 := ReadTerms(6);
        Terms7 := ReadTerms(7);
        Terms8 := ReadTerms(8);
        Terms9 := ReadTerms(9);
        Terms10 := ReadTerms(10);
        Terms11 := ReadTerms(11);
        Terms12 := ReadTerms(12);
        Terms13 := ReadTerms(13);
    end;

    local procedure ReadTerms(TermsNo: Integer): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStr: InStream;
    begin
        case TermsNo of
            1:
                begin
                    if not Rec."Purchase Terms 1".HasValue() then
                        exit('');
                    Rec."Purchase Terms 1".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            2:
                begin
                    if not Rec."Purchase Terms 2".HasValue() then
                        exit('');
                    Rec."Purchase Terms 2".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            3:
                begin
                    if not Rec."Purchase Terms 3".HasValue() then
                        exit('');
                    Rec."Purchase Terms 3".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            4:
                begin
                    if not Rec."Purchase Terms 4".HasValue() then
                        exit('');
                    Rec."Purchase Terms 4".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            5:
                begin
                    if not Rec."Purchase Terms 5".HasValue() then
                        exit('');
                    Rec."Purchase Terms 5".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            6:
                begin
                    if not Rec."Purchase Terms 6".HasValue() then
                        exit('');
                    Rec."Purchase Terms 6".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            7:
                begin
                    if not Rec."Purchase Terms 7".HasValue() then
                        exit('');
                    Rec."Purchase Terms 7".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            8:
                begin
                    if not Rec."Purchase Terms 8".HasValue() then
                        exit('');
                    Rec."Purchase Terms 8".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            9:
                begin
                    if not Rec."Purchase Terms 9".HasValue() then
                        exit('');
                    Rec."Purchase Terms 9".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            10:
                begin
                    if not Rec."Purchase Terms 10".HasValue() then
                        exit('');
                    Rec."Purchase Terms 10".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            11:
                begin
                    if not Rec."Purchase Terms 11".HasValue() then
                        exit('');
                    Rec."Purchase Terms 11".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            12:
                begin
                    if not Rec."Purchase Terms 12".HasValue() then
                        exit('');
                    Rec."Purchase Terms 12".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            13:
                begin
                    if not Rec."Purchase Terms 13".HasValue() then
                        exit('');
                    Rec."Purchase Terms 13".CreateInStream(InStr, TextEncoding::UTF8);
                end;
            else
                Error(UnsupportedTermsNoErr, TermsNo);
        end;

        exit(TypeHelper.ReadAsTextWithSeparator(InStr, TypeHelper.LFSeparator()));
    end;

    local procedure SaveTerms(TermsNo: Integer; TermsText: Text)
    var
        OutStr: OutStream;
    begin
        case TermsNo of
            1:
                begin
                    Clear(Rec."Purchase Terms 1");
                    Rec."Purchase Terms 1".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            2:
                begin
                    Clear(Rec."Purchase Terms 2");
                    Rec."Purchase Terms 2".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            3:
                begin
                    Clear(Rec."Purchase Terms 3");
                    Rec."Purchase Terms 3".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            4:
                begin
                    Clear(Rec."Purchase Terms 4");
                    Rec."Purchase Terms 4".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            5:
                begin
                    Clear(Rec."Purchase Terms 5");
                    Rec."Purchase Terms 5".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            6:
                begin
                    Clear(Rec."Purchase Terms 6");
                    Rec."Purchase Terms 6".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            7:
                begin
                    Clear(Rec."Purchase Terms 7");
                    Rec."Purchase Terms 7".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            8:
                begin
                    Clear(Rec."Purchase Terms 8");
                    Rec."Purchase Terms 8".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            9:
                begin
                    Clear(Rec."Purchase Terms 9");
                    Rec."Purchase Terms 9".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            10:
                begin
                    Clear(Rec."Purchase Terms 10");
                    Rec."Purchase Terms 10".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            11:
                begin
                    Clear(Rec."Purchase Terms 11");
                    Rec."Purchase Terms 11".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            12:
                begin
                    Clear(Rec."Purchase Terms 12");
                    Rec."Purchase Terms 12".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            13:
                begin
                    Clear(Rec."Purchase Terms 13");
                    Rec."Purchase Terms 13".CreateOutStream(OutStr, TextEncoding::UTF8);
                end;
            else
                Error(UnsupportedTermsNoErr, TermsNo);
        end;

        OutStr.WriteText(TermsText);
        CurrPage.SaveRecord();
    end;

    var
        UnsupportedTermsNoErr: Label 'Unsupported purchase terms part: %1.';
        Terms1: Text;
        Terms2: Text;
        Terms3: Text;
        Terms4: Text;
        Terms5: Text;
        Terms6: Text;
        Terms7: Text;
        Terms8: Text;
        Terms9: Text;
        Terms10: Text;
        Terms11: Text;
        Terms12: Text;
        Terms13: Text;
}
