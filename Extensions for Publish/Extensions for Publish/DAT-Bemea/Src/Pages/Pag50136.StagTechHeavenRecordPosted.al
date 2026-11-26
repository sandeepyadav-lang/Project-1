page 50136 "Stag Tech Heaven Record Posted"
{
    ApplicationArea = All;
    Caption = 'Stag Tech Heaven Record Posted';
    PageType = List;
    SourceTable = "Staging Techno Heaven";
    SourceTableView = where(Sucess = filter(true));
    Editable = false;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(ENTRY_ID; Rec.ENTRY_ID)
                {
                    ToolTip = 'Specifies the value of the ENTRY_ID field.', Comment = '%';
                }
                field(CUSTOMER_NO; Rec.CUSTOMER_NO)
                {
                    ToolTip = 'Specifies the value of the CUSTOMER_NO field.', Comment = '%';
                }
                field(TRX_DATE; Rec.TRX_DATE)
                {
                    ToolTip = 'Specifies the value of the TRX_DATE field.', Comment = '%';
                }
                field(GL_DATE; Rec.GL_DATE)
                {
                    ToolTip = 'Specifies the value of the GL_DATE field.', Comment = '%';
                }
                field(DUE_DATE; Rec.DUE_DATE)
                {
                    ToolTip = 'Specifies the value of the DUE_DATE field.', Comment = '%';
                }
                field(CURRENCY_CODE_SH; Rec.CURRENCY_CODE_SH)
                {
                    ToolTip = 'Specifies the value of the CURRENCY_CODE_SH field.', Comment = '%';
                }
                field(CONVERSION_RATE_SH; Rec.CONVERSION_RATE_SH)
                {
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_SH field.', Comment = '%';
                }
                field(SALESPERSON_CODE; Rec.SALESPERSON_CODE)
                {
                    ToolTip = 'Specifies the value of the SALESPERSON_CODE field.', Comment = '%';
                }
                field(TRANSACTION_ID; Rec.TRANSACTION_ID)
                {
                    ToolTip = 'Specifies the value of the TRANSACTION_ID field.', Comment = '%';
                }
                field(DATA_SOURCE; Rec.DATA_SOURCE)
                {
                    ToolTip = 'Specifies the value of the DATA_SOURCE field.', Comment = '%';
                }
                field("LINE_NO."; Rec."LINE_NO.")
                {
                    ToolTip = 'Specifies the value of the LINE_NO. field.', Comment = '%';
                }
                field(TRX_NUMBER; Rec.TRX_NUMBER)
                {
                    ToolTip = 'Specifies the value of the TRX_NUMBER field.', Comment = '%';
                }
                field(SRVTYPCOD; Rec.SRVTYPCOD)
                {
                    ToolTip = 'Specifies the value of the SRVTYPCOD field.', Comment = '%';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    ToolTip = 'Specifies the value of the SRVDTFRM field.', Comment = '%';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ToolTip = 'Specifies the value of the Unit of Measure field.', Comment = '%';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.', Comment = '%';
                }
                field("Sales Price incl all Taxes"; Rec."Sales Price incl all Taxes")
                {
                    ToolTip = 'Specifies the value of the Sales Price incl all Taxes field.', Comment = '%';
                }
                field("Purchase Cost incl all Taxes"; Rec."Purchase Cost incl all Taxes")
                {
                    ToolTip = 'Specifies the value of the Purchase Cost incl all Taxes field.', Comment = '%';
                }
                field("Business Entity"; Rec."Business Entity")
                {
                    ToolTip = 'Specifies the value of the Business Entity field.', Comment = '%';
                }
                field(BOOKING_ID; Rec.BOOKING_ID)
                {
                    ToolTip = 'Specifies the value of the BOOKING_ID field.', Comment = '%';
                }
                field("Voucher Number"; Rec."Voucher Number")
                {
                    ToolTip = 'Specifies the value of the Voucher Number field.', Comment = '%';
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ToolTip = 'Specifies the value of the Branch Code field.', Comment = '%';
                }
                field("Department Code"; Rec."Department Code")
                {
                    ToolTip = 'Specifies the value of the Department Code field.', Comment = '%';
                }
                field("Media Code"; Rec."Media Code")
                {
                    ToolTip = 'Specifies the value of the Media Code field.', Comment = '%';
                }
                field("User Defined 1_SL"; Rec."User Defined 1_SL")
                {
                    ToolTip = 'Specifies the value of the User Defined 1_SL field.', Comment = '%';
                }
                field("User Defined 2_SL"; Rec."User Defined 2_SL")
                {
                    ToolTip = 'Specifies the value of the User Defined 2_SL field.', Comment = '%';
                }
                field("User Defined 3_SL"; Rec."User Defined 3_SL")
                {
                    ToolTip = 'Specifies the value of the User Defined 3_SL field.', Comment = '%';
                }
                field("User Defined 4_SL"; Rec."User Defined 4_SL")
                {
                    ToolTip = 'Specifies the value of the User Defined 4_SL field.', Comment = '%';
                }
                field(CANCELLED_TRX_NUMBER_SL; Rec.CANCELLED_TRX_NUMBER_SL)
                {
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_SL field.', Comment = '%';
                }
                field(CANCELLED_TRX_DATE_SL; Rec.CANCELLED_TRX_DATE_SL)
                {
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_SL field.', Comment = '%';
                }
                field(ORIGINAL_TRX_MODIFIED_SL; Rec.ORIGINAL_TRX_MODIFIED_SL)
                {
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_SL field.', Comment = '%';
                }
                field(ORIGINAL_TRX_NUMBER_SL; Rec.ORIGINAL_TRX_NUMBER_SL)
                {
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_SL field.', Comment = '%';
                }
                field(SUPCOD; Rec.SUPCOD)
                {
                    ToolTip = 'Specifies the value of the SUPCOD field.', Comment = '%';
                }
                field(PONO; Rec.PONO)
                {
                    ToolTip = 'Specifies the value of the PONO field.', Comment = '%';
                }
                field(PAXNAM; Rec.PAXNAM)
                {
                    ToolTip = 'Specifies the value of the PAXNAM field.', Comment = '%';
                }
                field(CURCOD_PH; Rec.CURCOD_PH)
                {
                    ToolTip = 'Specifies the value of the CURCOD_PH field.', Comment = '%';
                }
                field(CONVERSION_RATE_PH; Rec.CONVERSION_RATE_PH)
                {
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_PH field.', Comment = '%';
                }
                field(NO_OF_ADULT; Rec.NO_OF_ADULT)
                {
                    ToolTip = 'Specifies the value of the NO_OF_ADULT field.', Comment = '%';
                }
                field(NO_OF_CHILD; Rec.NO_OF_CHILD)
                {
                    ToolTip = 'Specifies the value of the NO_OF_CHILD field.', Comment = '%';
                }
                field(NO_OF_INFANT; Rec.NO_OF_INFANT)
                {
                    ToolTip = 'Specifies the value of the NO_OF_INFANT field.', Comment = '%';
                }
                field(NO_OF_ROOMS; Rec.NO_OF_ROOMS)
                {
                    ToolTip = 'Specifies the value of the NO_OF_ROOMS field.', Comment = '%';
                }
                field(NO_OF_NIGHTS; Rec.NO_OF_NIGHTS)
                {
                    ToolTip = 'Specifies the value of the NO_OF_NIGHTS field.', Comment = '%';
                }
                field("User Defined 1_for Purchases"; Rec."User Defined 1_for Purchases")
                {
                    ToolTip = 'Specifies the value of the User Defined 1_for Purchases field.', Comment = '%';
                }
                field("User Defined 2_for Purchases"; Rec."User Defined 2_for Purchases")
                {
                    ToolTip = 'Specifies the value of the User Defined 2_for Purchases field.', Comment = '%';
                }
                field("User Defined 3_for Purchases"; Rec."User Defined 3_for Purchases")
                {
                    ToolTip = 'Specifies the value of the User Defined 3_for Purchases field.', Comment = '%';
                }
                field("User Defined 4_for Purchases"; Rec."User Defined 4_for Purchases")
                {
                    ToolTip = 'Specifies the value of the User Defined 4_for Purchases field.', Comment = '%';
                }
                field(CANCELLED_TRX_NUMBER_PL; Rec.CANCELLED_TRX_NUMBER_PL)
                {
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_PL field.', Comment = '%';
                }
                field(CANCELLED_TRX_DATE_PL; Rec.CANCELLED_TRX_DATE_PL)
                {
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_PL field.', Comment = '%';
                }
                field(ORIGINAL_TRX_MODIFIED_PL; Rec.ORIGINAL_TRX_MODIFIED_PL)
                {
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_PL field.', Comment = '%';
                }
                field(ORIGINAL_TRX_NUMBER_PL; Rec.ORIGINAL_TRX_NUMBER_PL)
                {
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_PL field.', Comment = '%';
                }
                field(Sucess; Rec.Sucess)
                {
                    ToolTip = 'Specifies the value of the Sucess field.', Comment = '%';
                }
                field(ErrorDesc; Rec.ErrorDesc)
                {
                    ToolTip = 'Specifies the value of the ErrorDesc field.', Comment = '%';
                }
                field(INTERFACE_LINE_CONTEXT; Rec.INTERFACE_LINE_CONTEXT)
                {
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_CONTEXT field.', Comment = '%';
                }
                field(INTERFACE_LINE_ATTRIBUTE_1; Rec.INTERFACE_LINE_ATTRIBUTE_1)
                {
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_1 field.', Comment = '%';
                }
                field(INTERFACE_LINE_ATTRIBUTE_2; Rec.INTERFACE_LINE_ATTRIBUTE_2)
                {
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_2 field.', Comment = '%';
                }
                field(INTERFACE_LINE_ATTRIBUTE_3; Rec.INTERFACE_LINE_ATTRIBUTE_3)
                {
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_3 field.', Comment = '%';
                }
                field(BATCH_SOURCE_NAME; Rec.BATCH_SOURCE_NAME)
                {
                    ToolTip = 'Specifies the value of the BATCH_SOURCE_NAME field.', Comment = '%';
                }
                field(DESCRIPTION; Rec.DESCRIPTION)
                {
                    ToolTip = 'Specifies the value of the DESCRIPTION field.', Comment = '%';
                }
                field(FUNCTIONAL_CURR_AMOUNT; Rec.FUNCTIONAL_CURR_AMOUNT)
                {
                    ToolTip = 'Specifies the value of the FUNCTIONAL_CURR_AMOUNT field.', Comment = '%';
                }
                field(CUST_TRX_TYPE_NAME; Rec.CUST_TRX_TYPE_NAME)
                {
                    ToolTip = 'Specifies the value of the CUST_TRX_TYPE_NAME field.', Comment = '%';
                }
                field(ORIG_SYSTEM_BATCH_NAME; Rec.ORIG_SYSTEM_BATCH_NAME)
                {
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BATCH_NAME field.', Comment = '%';
                }
                field(CONVERSION_TYPE; Rec.CONVERSION_TYPE)
                {
                    ToolTip = 'Specifies the value of the CONVERSION_TYPE field.', Comment = '%';
                }
                field(CONVERSION_DATE; Rec.CONVERSION_DATE)
                {
                    ToolTip = 'Specifies the value of the CONVERSION_DATE field.', Comment = '%';
                }
                field(PURCHASE_ORDER; Rec.PURCHASE_ORDER)
                {
                    ToolTip = 'Specifies the value of the PURCHASE_ORDER field.', Comment = '%';
                }
                field(ATTRIBUTE1; Rec.ATTRIBUTE1)
                {
                    ToolTip = 'Specifies the value of the ATTRIBUTE1 field.', Comment = '%';
                }
                field(ACCOUNT_CLASS; Rec.ACCOUNT_CLASS)
                {
                    ToolTip = 'Specifies the value of the ACCOUNT_CLASS field.', Comment = '%';
                }
                field(SEGMENT1; Rec.SEGMENT1)
                {
                    ToolTip = 'Specifies the value of the SEGMENT1 field.', Comment = '%';
                }
                field(SEGMENT2; Rec.SEGMENT2)
                {
                    ToolTip = 'Specifies the value of the SEGMENT2 field.', Comment = '%';
                }
                field(SEGMENT3; Rec.SEGMENT3)
                {
                    ToolTip = 'Specifies the value of the SEGMENT3 field.', Comment = '%';
                }
                field(SEGMENT4; Rec.SEGMENT4)
                {
                    ToolTip = 'Specifies the value of the SEGMENT4 field.', Comment = '%';
                }
                field(SEGMENT5; Rec.SEGMENT5)
                {
                    ToolTip = 'Specifies the value of the SEGMENT5 field.', Comment = '%';
                }
                field(DR_AMOUNT; Rec.DR_AMOUNT)
                {
                    ToolTip = 'Specifies the value of the DR_AMOUNT field.', Comment = '%';
                }
                field(CR_AMOUNT; Rec.CR_AMOUNT)
                {
                    ToolTip = 'Specifies the value of the CR_AMOUNT field.', Comment = '%';
                }
                field(SRVDRN; Rec.SRVDRN)
                {
                    ToolTip = 'Specifies the value of the SRVDRN field.', Comment = '%';
                }
                field(SRVDTTO; Rec.SRVDTTO)
                {
                    ToolTip = 'Specifies the value of the SRVDTTO field.', Comment = '%';
                }
                field(SRVDSTCIT; Rec.SRVDSTCIT)
                {
                    ToolTip = 'Specifies the value of the SRVDSTCIT field.', Comment = '%';
                }
                field(SRVDSTCTY; Rec.SRVDSTCTY)
                {
                    ToolTip = 'Specifies the value of the SRVDSTCTY field.', Comment = '%';
                }
                field(POTYPCODDSC; Rec.POTYPCODDSC)
                {
                    ToolTip = 'Specifies the value of the POTYPCODDSC field.', Comment = '%';
                }
                field(SRVTYPCODDSC; Rec.SRVTYPCODDSC)
                {
                    ToolTip = 'Specifies the value of the SRVTYPCODDSC field.', Comment = '%';
                }
                field(SRVCODDSC; Rec.SRVCODDSC)
                {
                    ToolTip = 'Specifies the value of the SRVCODDSC field.', Comment = '%';
                }
                field(HSHTOT; Rec.HSHTOT)
                {
                    ToolTip = 'Specifies the value of the HSHTOT field.', Comment = '%';
                }
                field(TAX_AMOUNT; Rec.TAX_AMOUNT)
                {
                    ToolTip = 'Specifies the value of the TAX_AMOUNT field.', Comment = '%';
                }
                field(INFFDRLIAHDRSEQID; Rec.INFFDRLIAHDRSEQID)
                {
                    ToolTip = 'Specifies the value of the INFFDRLIAHDRSEQID field.', Comment = '%';
                }
                field(INFLIAHDRSEQID; Rec.INFLIAHDRSEQID)
                {
                    ToolTip = 'Specifies the value of the INFLIAHDRSEQID field.', Comment = '%';
                }
                field(FDRCOD; Rec.FDRCOD)
                {
                    ToolTip = 'Specifies the value of the FDRCOD field.', Comment = '%';
                }
                field(DTOFDWNLD; Rec.DTOFDWNLD)
                {
                    ToolTip = 'Specifies the value of the DTOFDWNLD field.', Comment = '%';
                }
                field(PAXCNT; Rec.PAXCNT)
                {
                    ToolTip = 'Specifies the value of the PAXCNT field.', Comment = '%';
                }
                field(CRBY; Rec.CRBY)
                {
                    ToolTip = 'Specifies the value of the CRBY field.', Comment = '%';
                }
                field(UPDDT; Rec.UPDDT)
                {
                    ToolTip = 'Specifies the value of the UPDDT field.', Comment = '%';
                }
                field(UPDBY; Rec.UPDBY)
                {
                    ToolTip = 'Specifies the value of the UPDBY field.', Comment = '%';
                }
                field(VERNO; Rec.VERNO)
                {
                    ToolTip = 'Specifies the value of the VERNO field.', Comment = '%';
                }
                field(UPLID; Rec.UPLID)
                {
                    ToolTip = 'Specifies the value of the UPLID field.', Comment = '%';
                }
                field(PSTIMP; Rec.PSTIMP)
                {
                    ToolTip = 'Specifies the value of the PSTIMP field.', Comment = '%';
                }
                field(PSTDT; Rec.PSTDT)
                {
                    ToolTip = 'Specifies the value of the PSTDT field.', Comment = '%';
                }
                field(SRVCODREMDSC; Rec.SRVCODREMDSC)
                {
                    ToolTip = 'Specifies the value of the SRVCODREMDSC field.', Comment = '%';
                }
                field(SRVQTY; Rec.SRVQTY)
                {
                    ToolTip = 'Specifies the value of the SRVQTY field.', Comment = '%';
                }
                field(SRVAMT; Rec.SRVAMT)
                {
                    ToolTip = 'Specifies the value of the SRVAMT field.', Comment = '%';
                }
                field(AMDDT; Rec.AMDDT)
                {
                    ToolTip = 'Specifies the value of the AMDDT field.', Comment = '%';
                }
                field(SOBCOD; Rec.SOBCOD)
                {
                    ToolTip = 'Specifies the value of the SOBCOD field.', Comment = '%';
                }
                field(CSTCNTCOD; Rec.CSTCNTCOD)
                {
                    ToolTip = 'Specifies the value of the CSTCNTCOD field.', Comment = '%';
                }
                field(NMLCOD; Rec.NMLCOD)
                {
                    ToolTip = 'Specifies the value of the NMLCOD field.', Comment = '%';
                }
                field(SUBNMLCOD; Rec.SUBNMLCOD)
                {
                    ToolTip = 'Specifies the value of the SUBNMLCOD field.', Comment = '%';
                }
                field(RECOCOD; Rec.RECOCOD)
                {
                    ToolTip = 'Specifies the value of the RECOCOD field.', Comment = '%';
                }
                field(ANLCOD1; Rec.ANLCOD1)
                {
                    ToolTip = 'Specifies the value of the ANLCOD1 field.', Comment = '%';
                }
                field(VATCOD; Rec.VATCOD)
                {
                    ToolTip = 'Specifies the value of the VATCOD field.', Comment = '%';
                }
                field(VATPER; Rec.VATPER)
                {
                    ToolTip = 'Specifies the value of the VATPER field.', Comment = '%';
                }
                field(VATAMT; Rec.VATAMT)
                {
                    ToolTip = 'Specifies the value of the VATAMT field.', Comment = '%';
                }
                field(SRVCLASS; Rec.SRVCLASS)
                {
                    ToolTip = 'Specifies the value of the SRVCLASS field.', Comment = '%';
                }
                field(USER_JE_CATEGORY_NAME; Rec.USER_JE_CATEGORY_NAME)
                {
                    ToolTip = 'Specifies the value of the USER_JE_CATEGORY_NAME field.', Comment = '%';
                }
                field(USER_JE_SOURCE_NAME; Rec.USER_JE_SOURCE_NAME)
                {
                    ToolTip = 'Specifies the value of the USER_JE_SOURCE_NAME field.', Comment = '%';
                }
                field(ENTERED_DR; Rec.ENTERED_DR)
                {
                    ToolTip = 'Specifies the value of the ENTERED_DR field.', Comment = '%';
                }
                field(ENTERED_CR; Rec.ENTERED_CR)
                {
                    ToolTip = 'Specifies the value of the ENTERED_CR field.', Comment = '%';
                }
                field(ACCOUNTED_DR; Rec.ACCOUNTED_DR)
                {
                    ToolTip = 'Specifies the value of the ACCOUNTED_DR field.', Comment = '%';
                }
                field(ACCOUNTED_CR; Rec.ACCOUNTED_CR)
                {
                    ToolTip = 'Specifies the value of the ACCOUNTED_CR field.', Comment = '%';
                }
                field(REFERENCE1; Rec.REFERENCE1)
                {
                    ToolTip = 'Specifies the value of the REFERENCE1 field.', Comment = '%';
                }
                field(REFERENCE2; Rec.REFERENCE2)
                {
                    ToolTip = 'Specifies the value of the REFERENCE2 field.', Comment = '%';
                }
                field(REFERENCE3; Rec.REFERENCE3)
                {
                    ToolTip = 'Specifies the value of the REFERENCE3 field.', Comment = '%';
                }
                field(REFERENCE4; Rec.REFERENCE4)
                {
                    ToolTip = 'Specifies the value of the REFERENCE4 field.', Comment = '%';
                }
                field(REFERENCE5; Rec.REFERENCE5)
                {
                    ToolTip = 'Specifies the value of the REFERENCE5 field.', Comment = '%';
                }
                field(REFERENCE6; Rec.REFERENCE6)
                {
                    ToolTip = 'Specifies the value of the REFERENCE6 field.', Comment = '%';
                }
                field(CURRENCY_CONV_DATE; Rec.CURRENCY_CONV_DATE)
                {
                    ToolTip = 'Specifies the value of the CURRENCY_CONV_DATE field.', Comment = '%';
                }
                field(USER_CURRENCY_CONV_TYPE; Rec.USER_CURRENCY_CONV_TYPE)
                {
                    ToolTip = 'Specifies the value of the USER_CURRENCY_CONV_TYPE field.', Comment = '%';
                }
                field(JE_LINE_NUM; Rec.JE_LINE_NUM)
                {
                    ToolTip = 'Specifies the value of the JE_LINE_NUM field.', Comment = '%';
                }
                field(GL_POSTED_DATE; Rec.GL_POSTED_DATE)
                {
                    ToolTip = 'Specifies the value of the GL_POSTED_DATE field.', Comment = '%';
                }
                field(UAE_TAX_CODE; Rec.UAE_TAX_CODE)
                {
                    ToolTip = 'Specifies the value of the UAE_TAX_CODE field.', Comment = '%';
                }
                field(UAE_TAX_COD; Rec.UAE_TAX_COD)
                {
                    ToolTip = 'Specifies the value of the UAE_TAX_COD field.', Comment = '%';
                }
                field(ACCOUNTING_DATE; Rec.ACCOUNTING_DATE)
                {
                    ToolTip = 'Specifies the value of the ACCOUNTING_DATE field.', Comment = '%';
                }
                field(AMOUNT; Rec.AMOUNT)
                {
                    ToolTip = 'Specifies the value of the AMOUNT field.', Comment = '%';
                }
                field(ATTRIBUTE2; Rec.ATTRIBUTE2)
                {
                    ToolTip = 'Specifies the value of the ATTRIBUTE2 field.', Comment = '%';
                }
                field(ATTRIBUTE3; Rec.ATTRIBUTE3)
                {
                    ToolTip = 'Specifies the value of the ATTRIBUTE3 field.', Comment = '%';
                }
                field(CONVERSION_RATE; Rec.CONVERSION_RATE)
                {
                    ToolTip = 'Specifies the value of the CONVERSION_RATE field.', Comment = '%';
                }
                field(ORIG_SYSTEM_BILL_CUSTOMER_REF; Rec.ORIG_SYSTEM_BILL_CUSTOMER_REF)
                {
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BILL_CUSTOMER_REF field.', Comment = '%';
                }
                field(ORIG_SYSTEM_REF_LINE_ID; Rec.ORIG_SYSTEM_REF_LINE_ID)
                {
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_REF_LINE_ID field.', Comment = '%';
                }
                field(POCRDT; Rec.POCRDT)
                {
                    ToolTip = 'Specifies the value of the POCRDT field.', Comment = '%';
                }
                field(POTYPCOD; Rec.POTYPCOD)
                {
                    ToolTip = 'Specifies the value of the POTYPCOD field.', Comment = '%';
                }
                field(REFERENCE10; Rec.REFERENCE10)
                {
                    ToolTip = 'Specifies the value of the REFERENCE10 field.', Comment = '%';
                }
                field(SRVRAT; Rec.SRVRAT)
                {
                    ToolTip = 'Specifies the value of the SRVRAT field.', Comment = '%';
                }
                field(CRDT; Rec.CRDT)
                {
                    ToolTip = 'Specifies the value of the CRDT field.', Comment = '%';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the value of the Entry Type field.', Comment = '%';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ToolTip = 'Specifies the value of the Posted Document No. field.', Comment = '%';
                }
                field(Blocked; Rec.Blocked)
                {
                    ToolTip = 'Specifies the value of the Blocked field.', Comment = '%';
                }
                field("Booked Under Company"; Rec."Booked Under Company")
                {
                    ToolTip = 'Specifies the value of the Booked Under Company field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(creation)
        {
            action(Process)
            {
                Image = Post;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                ShortCutKey = 'F9';
                Visible = false;
                ToolTip = 'Executes the Process action.';

                trigger OnAction()
                var
                    StagingTechnoHavenAutoProcess: Codeunit "StagingTechnoHaven-AutoProcess";
                begin
                    StagingTechnoHavenAutoProcess.SetManual(true);
                    StagingTechnoHavenAutoProcess.Run(Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        //BEGNIYAZ
        CompInfo.Get();
        if CompInfo."Integration Company Code" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Branch Code", '%1', Strsubstno(CompInfo."Integration Company Code"));
            Rec.FilterGroup(0);
        end else
            ClearAll();
        //BEGNIYAZ - it is not working.... i don't know... why... am i missing something... in the code...
    end;

    var
        CompInfo: Record "Company Information";
}