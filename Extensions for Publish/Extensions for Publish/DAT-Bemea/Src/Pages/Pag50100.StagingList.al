page 50100 "Staging List"
{
    Editable = true;
    PageType = List;
    SourceTable = "Staging Table";
    Caption = 'Staging List';
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                /* field(Process; Rec.Process)
                 {
                     ApplicationArea = All;
                     ToolTip = 'Specifies the value of the Process field.';
                 }Akhil 260709*/
                field(Sucess; Rec.Sucess)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Sucess field.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Posted Document No. field.';
                }
                field(ENTRY_ID; Rec.ENTRY_ID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ENTRY_ID field.';
                }
                field("Booked Under Company"; Rec."Booked Under Company")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Booked Under Company field.';
                }
                field(CUSTOMER_NO; Rec.CUSTOMER_NO)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CUSTOMER_NO field.';
                }
                field(DESCRIPTION; Rec.DESCRIPTION)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the DESCRIPTION field.';
                }
                field(TRX_DATE; Rec.TRX_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the TRX_DATE field.';
                }
                field(GL_DATE; Rec.GL_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the GL_DATE field.';
                }
                field(DUE_DATE; Rec.DUE_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the DUE_DATE field.';
                }
                field(PSTDT; Rec.PSTDT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PSTDT field.';
                }
                field(SRVTYPCOD; Rec.SRVTYPCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVTYPCOD field.';
                }
                field(SRVTYPCODDSC; Rec.SRVTYPCODDSC)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVTYPCODDSC field.';
                }
                field(CURRENCY_CODE_SH; Rec.CURRENCY_CODE_SH)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CURRENCY_CODE_SH field.';
                }
                field(CONVERSION_RATE_SH; Rec.CONVERSION_RATE_SH)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_SH field.';
                }
                field(SALESPERSON_CODE; Rec.SALESPERSON_CODE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SALESPERSON_CODE field.';
                }
                field(TRANSACTION_ID; Rec.TRANSACTION_ID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the TRANSACTION_ID field.';
                }
                field(DATA_SOURCE; Rec.DATA_SOURCE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the DATA_SOURCE field.';
                }
                field("LINE_NO."; Rec."LINE_NO.")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the LINE_NO. field.';
                }
                field(TRX_NUMBER; Rec.TRX_NUMBER)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the TRX_NUMBER field.';
                }
                field(ORIG_SYSTEM_REF_LINE_ID; Rec.ORIG_SYSTEM_REF_LINE_ID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_REF_LINE_ID field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Sales Price incl all Taxes"; Rec."Sales Price incl all Taxes")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Sales Price incl all Taxes field.';
                }
                field("Purchase Cost incl all Taxes"; Rec."Purchase Cost incl all Taxes")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Purchase Cost incl all Taxes field.';
                }
                field("Business Entity"; Rec."Business Entity")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Business Entity field.';
                }
                field(BOOKING_ID; Rec.BOOKING_ID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the BOOKING_ID field.';
                }
                field("Voucher Number"; Rec."Voucher Number")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Voucher Number field.';
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Branch Code field.';
                }
                field("Department Code"; Rec."Department Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Department Code field.';
                }
                field("Media Code"; Rec."Media Code")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Media Code field.';
                }
                field("User Defined 4_SL"; Rec."User Defined 4_SL")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 4_SL field.';
                }
                field(CANCELLED_TRX_NUMBER_SL; Rec.CANCELLED_TRX_NUMBER_SL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_SL field.';
                }
                field(CANCELLED_TRX_DATE_SL; Rec.CANCELLED_TRX_DATE_SL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_SL field.';
                }
                field(ORIGINAL_TRX_MODIFIED_SL; Rec.ORIGINAL_TRX_MODIFIED_SL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_SL field.';
                }
                field(ORIGINAL_TRX_NUMBER_SL; Rec.ORIGINAL_TRX_NUMBER_SL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_SL field.';
                }
                field(SUPCOD; Rec.SUPCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SUPCOD field.';
                }
                field(PONO; Rec.PONO)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PONO field.';
                }
                field(PAXNAM; Rec.PAXNAM)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PAXNAM field.';
                }
                field(CURCOD_PH; Rec.CURCOD_PH)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CURCOD_PH field.';
                }
                field(CONVERSION_RATE_PH; Rec.CONVERSION_RATE_PH)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_PH field.';
                }
                field(NO_OF_ADULT; Rec.NO_OF_ADULT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NO_OF_ADULT field.';
                }
                field(NO_OF_CHILD; Rec.NO_OF_CHILD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NO_OF_CHILD field.';
                }
                field(NO_OF_INFANT; Rec.NO_OF_INFANT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NO_OF_INFANT field.';
                }
                field(NO_OF_ROOMS; Rec.NO_OF_ROOMS)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NO_OF_ROOMS field.';
                }
                field(NO_OF_NIGHTS; Rec.NO_OF_NIGHTS)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NO_OF_NIGHTS field.';
                }
                field(CANCELLED_TRX_NUMBER_PL; Rec.CANCELLED_TRX_NUMBER_PL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_PL field.';
                }
                field(CANCELLED_TRX_DATE_PL; Rec.CANCELLED_TRX_DATE_PL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_PL field.';
                }
                field(ORIGINAL_TRX_MODIFIED_PL; Rec.ORIGINAL_TRX_MODIFIED_PL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_PL field.';
                }
                field(ORIGINAL_TRX_NUMBER_PL; Rec.ORIGINAL_TRX_NUMBER_PL)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_PL field.';
                }
                field(ErrorDesc; Rec.ErrorDesc)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ErrorDesc field.';
                }
                field(INTERFACE_LINE_CONTEXT; Rec.INTERFACE_LINE_CONTEXT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_CONTEXT field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_1; Rec.INTERFACE_LINE_ATTRIBUTE_1)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_1 field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_2; Rec.INTERFACE_LINE_ATTRIBUTE_2)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_2 field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_3; Rec.INTERFACE_LINE_ATTRIBUTE_3)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_3 field.';
                }
                field(BATCH_SOURCE_NAME; Rec.BATCH_SOURCE_NAME)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the BATCH_SOURCE_NAME field.';
                }
                field(FUNCTIONAL_CURR_AMOUNT; Rec.FUNCTIONAL_CURR_AMOUNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the FUNCTIONAL_CURR_AMOUNT field.';
                }
                field(CUST_TRX_TYPE_NAME; Rec.CUST_TRX_TYPE_NAME)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CUST_TRX_TYPE_NAME field.';
                }
                field(ORIG_SYSTEM_BATCH_NAME; Rec.ORIG_SYSTEM_BATCH_NAME)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BATCH_NAME field.';
                }
                field(CONVERSION_TYPE; Rec.CONVERSION_TYPE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CONVERSION_TYPE field.';
                }
                field(CONVERSION_DATE; Rec.CONVERSION_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CONVERSION_DATE field.';
                }
                field(PURCHASE_ORDER; Rec.PURCHASE_ORDER)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PURCHASE_ORDER field.';
                }
                field(ATTRIBUTE1; Rec.ATTRIBUTE1)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ATTRIBUTE1 field.';
                }
                field(ACCOUNT_CLASS; Rec.ACCOUNT_CLASS)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ACCOUNT_CLASS field.';
                }
                field(SEGMENT1; Rec.SEGMENT1)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SEGMENT1 field.';
                }
                field(SEGMENT2; Rec.SEGMENT2)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SEGMENT2 field.';
                }
                field(SEGMENT3; Rec.SEGMENT3)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SEGMENT3 field.';
                }
                field(SEGMENT4; Rec.SEGMENT4)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SEGMENT4 field.';
                }
                field(SEGMENT5; Rec.SEGMENT5)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SEGMENT5 field.';
                }
                field(DR_AMOUNT; Rec.DR_AMOUNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the DR_AMOUNT field.';
                }
                field(CR_AMOUNT; Rec.CR_AMOUNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CR_AMOUNT field.';
                }
                field(SRVDRN; Rec.SRVDRN)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVDRN field.';
                }
                field(SRVDTTO; Rec.SRVDTTO)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVDTTO field.';
                }
                field(SRVDSTCIT; Rec.SRVDSTCIT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVDSTCIT field.';
                }
                field(SRVDSTCTY; Rec.SRVDSTCTY)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVDSTCTY field.';
                }
                field(POTYPCODDSC; Rec.POTYPCODDSC)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the POTYPCODDSC field.';
                }
                field(SRVCODDSC; Rec.SRVCODDSC)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVCODDSC field.';
                }
                field(HSHTOT; Rec.HSHTOT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the HSHTOT field.';
                }
                field(TAX_AMOUNT; Rec.TAX_AMOUNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the TAX_AMOUNT field.';
                }
                field(INFFDRLIAHDRSEQID; Rec.INFFDRLIAHDRSEQID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INFFDRLIAHDRSEQID field.';
                }

                field(DTOFDWNLD; Rec.DTOFDWNLD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the DTOFDWNLD field.';
                }
                field(INFLIAHDRSEQID; Rec.INFLIAHDRSEQID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the INFLIAHDRSEQID field.';
                }
                field(FDRCOD; Rec.FDRCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the FDRCOD field.';
                }
                field(PAXCNT; Rec.PAXCNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PAXCNT field.';
                }
                field(CRBY; Rec.CRBY)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CRBY field.';
                }
                field(UPDDT; Rec.UPDDT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the UPDDT field.';
                }
                field(UPDBY; Rec.UPDBY)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the UPDBY field.';
                }
                field(VERNO; Rec.VERNO)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the VERNO field.';
                }
                field(UPLID; Rec.UPLID)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the UPLID field.';
                }
                field(PSTIMP; Rec.PSTIMP)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the PSTIMP field.';
                }
                field(SRVCODREMDSC; Rec.SRVCODREMDSC)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVCODREMDSC field.';
                }
                field(SRVQTY; Rec.SRVQTY)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVQTY field.';
                }
                field(SRVAMT; Rec.SRVAMT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVAMT field.';
                }
                field(AMDDT; Rec.AMDDT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the AMDDT field.';
                }
                field(SOBCOD; Rec.SOBCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SOBCOD field.';
                }
                field(CSTCNTCOD; Rec.CSTCNTCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CSTCNTCOD field.';
                }
                field(NMLCOD; Rec.NMLCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the NMLCOD field.';
                }
                field(SUBNMLCOD; Rec.SUBNMLCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SUBNMLCOD field.';
                }
                field(RECOCOD; Rec.RECOCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the RECOCOD field.';
                }
                field(ANLCOD1; Rec.ANLCOD1)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ANLCOD1 field.';
                }
                field(VATCOD; Rec.VATCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the VATCOD field.';
                }
                field(VATPER; Rec.VATPER)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the VATPER field.';
                }
                field(VATAMT; Rec.VATAMT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the VATAMT field.';
                }
                field(SRVCLASS; Rec.SRVCLASS)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVCLASS field.';
                }
                field(USER_JE_CATEGORY_NAME; Rec.USER_JE_CATEGORY_NAME)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the USER_JE_CATEGORY_NAME field.';
                }
                field(USER_JE_SOURCE_NAME; Rec.USER_JE_SOURCE_NAME)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the USER_JE_SOURCE_NAME field.';
                }
                field(ENTERED_DR; Rec.ENTERED_DR)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ENTERED_DR field.';
                }
                field(ENTERED_CR; Rec.ENTERED_CR)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ENTERED_CR field.';
                }
                field(ACCOUNTED_DR; Rec.ACCOUNTED_DR)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ACCOUNTED_DR field.';
                }
                field(ACCOUNTED_CR; Rec.ACCOUNTED_CR)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ACCOUNTED_CR field.';
                }
                field(REFERENCE1; Rec.REFERENCE1)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE1 field.';
                }
                field(REFERENCE2; Rec.REFERENCE2)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE2 field.';
                }
                field(REFERENCE3; Rec.REFERENCE3)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE3 field.';
                }
                field(REFERENCE4; Rec.REFERENCE4)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE4 field.';
                }
                field(REFERENCE5; Rec.REFERENCE5)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE5 field.';
                }
                field(REFERENCE6; Rec.REFERENCE6)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE6 field.';
                }
                field(ACCOUNTING_DATE; Rec.ACCOUNTING_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ACCOUNTING_DATE field.';
                }
                field(AMOUNT; Rec.AMOUNT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the AMOUNT field.';
                }
                field(ATTRIBUTE2; Rec.ATTRIBUTE2)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ATTRIBUTE2 field.';
                }
                field(ATTRIBUTE3; Rec.ATTRIBUTE3)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ATTRIBUTE3 field.';
                }
                field(CONVERSION_RATE; Rec.CONVERSION_RATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE field.';
                }
                field(ORIG_SYSTEM_BILL_CUSTOMER_REF; Rec.ORIG_SYSTEM_BILL_CUSTOMER_REF)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BILL_CUSTOMER_REF field.';
                }
                field(POCRDT; Rec.POCRDT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the POCRDT field.';
                }
                field(POTYPCOD; Rec.POTYPCOD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the POTYPCOD field.';
                }
                field(REFERENCE10; Rec.REFERENCE10)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the REFERENCE10 field.';
                }
                field(SRVRAT; Rec.SRVRAT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the SRVRAT field.';
                }
                field(CRDT; Rec.CRDT)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CRDT field.';
                }
                field(CURRENCY_CONV_DATE; Rec.CURRENCY_CONV_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the CURRENCY_CONV_DATE field.';
                }
                field(USER_CURRENCY_CONV_TYPE; Rec.USER_CURRENCY_CONV_TYPE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the USER_CURRENCY_CONV_TYPE field.';
                }
                field(JE_LINE_NUM; Rec.JE_LINE_NUM)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the JE_LINE_NUM field.';
                }
                field(GL_POSTED_DATE; Rec.GL_POSTED_DATE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the GL_POSTED_DATE field.';
                }
                field(UAE_TAX_CODE; Rec.UAE_TAX_CODE)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the UAE_TAX_CODE field.';
                }
                field(UAE_TAX_COD; Rec.UAE_TAX_COD)
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the UAE_TAX_COD field.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Entry Type field.';
                }
                field("User Defined 1_SL"; Rec."User Defined 1_SL")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 1_SL field.';
                }
                field("User Defined 2_SL"; Rec."User Defined 2_SL")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 2_SL field.';
                }
                field("User Defined 3_SL"; Rec."User Defined 3_SL")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 3_SL field.';
                }
                field("User Defined 1_for Purchases"; Rec."User Defined 1_for Purchases")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 1_for Purchases field.';
                }
                field("User Defined 2_for Purchases"; Rec."User Defined 2_for Purchases")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 2_for Purchases field.';
                }
                field("User Defined 3_for Purchases"; Rec."User Defined 3_for Purchases")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 3_for Purchases field.';
                }
                field("User Defined 4_for Purchases"; Rec."User Defined 4_for Purchases")
                {
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the User Defined 4_for Purchases field.';
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Tour Financial Summary Report")
            {
                Image = Report2;
                Promoted = true;
                ApplicationArea = all;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Report "Tour Financial Summary Staging";
                ToolTip = 'Executes the Tour Financial Summary Report action.';
            }
            action("Tour Window")
            {
                Ellipsis = true;
                ApplicationArea = all;
                Image = AnalysisView;
                PromotedOnly = true;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Tour Window New Test";
                ToolTip = 'Executes the Tour Window action.';
            }
            action(ProcessNew)
            {
                Caption = 'Process';
                Image = Post;
                Promoted = true;
                ApplicationArea = all;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Executes the Process action.';

                trigger OnAction()
                var
                    RunAutoProcess: Codeunit "Run Auto Process";
                begin
                    //Pradeep@BEG----28/12/2020-----Start
                    /*
                    recStaging.RESET;
                    CurrPage.SETSELECTIONFILTER(recStaging);
                    recStaging.SETFILTER("LINE_NO.",'>%1',0);
                    IF recStaging.FINDSET THEN
                      REPEAT
                        CheckValidation(recStaging);
                        UNTIL recStaging.NEXT=0;
                        */
                    //Pradeep@BEG----28/12/2020-----End
                    //Added By Vg 17/04/2026
                    //Rec.SetRange(Process, true); Akhil 260709
                    RunAutoProcess.SetManual(true);
                    RunAutoProcess.Run(Rec);
                end;
            }
            //DD- Go-Live-Modification 
            // action(Update_User_Defined_2)
            // {
            //     Caption = 'Update User Defined 2';
            //     Image = UpdateDescription;
            //     Promoted = true;
            //     ApplicationArea = all;
            //     PromotedOnly = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     ToolTip = 'Executes the Update User Defined 2 action.';

            //     trigger OnAction()
            //     var
            //         StagingTable: Record "Staging Table";
            //         GPostCode: Record "Post Code";
            //         RecordModified: Integer;
            //     begin
            //         RecordModified := 0;
            //         StagingTable.Reset();
            //         StagingTable.SetRange("User Defined 2_SL", '');
            //         StagingTable.SetFilter(PURCHASE_ORDER, '<>%1', '');
            //         if StagingTable.FindSet() then
            //             repeat
            //                 GPostCode.Reset();
            //                 GPostCode.SetRange("Branch Code", StagingTable."Branch Code");
            //                 IF GPostCode.FindFirst() then
            //                     IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_INV' then begin
            //                         if StagingTable."User Defined 2_SL" = '' then begin
            //                             StagingTable."User Defined 2_SL" := StagingTable.PURCHASE_ORDER;
            //                             StagingTable.Modify();
            //                             RecordModified := RecordModified + 1;
            //                         end;
            //                     end;
            //                 IF StagingTable.DATA_SOURCE = GPostCode."Data Source" + '_AR_CR' then begin
            //                     if StagingTable."User Defined 2_SL" = '' then begin
            //                         StagingTable."User Defined 2_SL" := StagingTable.PURCHASE_ORDER;
            //                         StagingTable.Modify();
            //                         RecordModified := RecordModified + 1;
            //                     end;
            //                 end;
            //             until StagingTable.Next() = 0;
            //         Message('Process Completed.\\ %1 Records are Modified.', RecordModified);
            //     end;
            // }
            //DD- Go-Live-Modification
        }
    }

    trigger OnAfterGetRecord()
    begin
        //IF Rec."Booked Under Company" = '' THEN
        //SETFILTER("Branch Code",PostCode."Branch Code");
    end;

    trigger OnOpenPage()
    begin
        //BEGNIYAZ

        //DAT002 >>


        PostCode.Reset();
        PostCode.SetRange("Company Name", CompanyName);
        if PostCode.FindFirst() then;
        Rec.FilterGroup(2);
        Rec.SetFilter("Booked Under Company", '%1|%2', CompanyName, '');
        Rec.FilterGroup(0);


        //DAT002 <<
        /*//DAT002
        CompInfo.GET;
        IF CompInfo."Integration Company Code" <> '' THEN BEGIN
          FILTERGROUP(2);
          SETFILTER("Branch Code",'%1',STRSUBSTNO(CompInfo."Integration Company Code"));
          FILTERGROUP(0);
        END ELSE BEGIN
          CLEARALL
          END;
          *///DAT002
            //BEGNIYAZ - it is not working.... i don't know... why... am i missing something... in the code...

    end;

    local procedure CheckValidation(StageRec2: Record "Staging Table")
    var
        TestString: Code[150];
        SubString: Code[10];
        SubString1: Code[10];
    begin
        //Pradeep@BEG----28/12/2020-----Start
        Clear(TestString);
        Clear(SubString);
        Clear(SubString1);
        TestString := StageRec2.SRVTYPCODDSC;
        SubString := 'COVID';
        SubString1 := 'COVID-19';
        if (((StrPos(TestString, SubString) > 0) or (StrPos(TestString, SubString1) > 0)) and (StageRec2.SRVTYPCOD <> 'EXEMPT')) then
            Error('SRVTYPCOD and SRVTYPCODDSC fields does not match');
        //Pradeep@BEG----28/12/2020-----End
    end;

    var
        CompInfo: Record "Company Information";
        PostCode: Record "Post Code";
        recStaging: Record "Staging Table";
}

