page 50121 "Staging Records - Posted"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    PageType = List;
    SourceTable = "Staging Table";
    SourceTableView = where(Sucess = filter(true));
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ENTRY_ID; Rec.ENTRY_ID)
                {
                    Caption = 'ENTRY_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ENTRY_ID field.';
                }
                field(CUSTOMER_NO; Rec.CUSTOMER_NO)
                {
                    Caption = 'CUSTOMER_NO';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CUSTOMER_NO field.';
                }
                field(TRX_DATE; Rec.TRX_DATE)
                {
                    Caption = 'TRX_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TRX_DATE field.';
                }
                field(GL_DATE; Rec.GL_DATE)
                {
                    Caption = 'GL_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the GL_DATE field.';
                }
                field(DUE_DATE; Rec.DUE_DATE)
                {
                    Caption = 'DUE_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DUE_DATE field.';
                }
                field(CURRENCY_CODE_SH; Rec.CURRENCY_CODE_SH)
                {
                    Caption = 'CURRENCY_CODE_SH';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CURRENCY_CODE_SH field.';
                }
                field(CONVERSION_RATE_SH; Rec.CONVERSION_RATE_SH)
                {
                    Caption = 'CONVERSION_RATE_SH';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_SH field.';
                }
                field(SALESPERSON_CODE; Rec.SALESPERSON_CODE)
                {
                    Caption = 'SALESPERSON_CODE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SALESPERSON_CODE field.';
                }
                field(TRANSACTION_ID; Rec.TRANSACTION_ID)
                {
                    Caption = 'TRANSACTION_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TRANSACTION_ID field.';
                }
                field(DATA_SOURCE; Rec.DATA_SOURCE)
                {
                    Caption = 'DATA_SOURCE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DATA_SOURCE field.';
                }
                field("LINE_NO."; Rec."LINE_NO.")
                {
                    Caption = 'LINE_NO.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the LINE_NO. field.';
                }
                field(TRX_NUMBER; Rec.TRX_NUMBER)
                {
                    Caption = 'TRX_NUMBER';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TRX_NUMBER field.';
                }
                field(SRVTYPCOD; Rec.SRVTYPCOD)
                {
                    Caption = 'SRVTYPCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVTYPCOD field.';
                }
                field(SRVDTFRM; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDTFRM field.';
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Unit of Measure field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Sales Price incl all Taxes"; Rec."Sales Price incl all Taxes")
                {
                    Caption = 'Sales Price incl all Taxes';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sales Price incl all Taxes field.';
                }
                field("Purchase Cost incl all Taxes"; Rec."Purchase Cost incl all Taxes")
                {
                    Caption = 'Purchase Cost incl all Taxes';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Purchase Cost incl all Taxes field.';
                }
                field("Business Entity"; Rec."Business Entity")
                {
                    Caption = 'Business Entity';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Business Entity field.';
                }
                field(BOOKING_ID; Rec.BOOKING_ID)
                {
                    Caption = 'BOOKING_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BOOKING_ID field.';
                }
                field("Voucher Number"; Rec."Voucher Number")
                {
                    Caption = 'Voucher Number';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Voucher Number field.';
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    Caption = 'Branch Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Branch Code field.';
                }
                field("Department Code"; Rec."Department Code")
                {
                    Caption = 'Department Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Department Code field.';
                }
                field("Media Code"; Rec."Media Code")
                {
                    Caption = 'Media Code';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Media Code field.';
                }
                field("User Defined 1_SL"; Rec."User Defined 1_SL")
                {
                    Caption = 'User Defined 1_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 1_SL field.';
                }
                field("User Defined 2_SL"; Rec."User Defined 2_SL")
                {
                    Caption = 'User Defined 2_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 2_SL field.';
                }
                field("User Defined 3_SL"; Rec."User Defined 3_SL")
                {
                    Caption = 'User Defined 3_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 3_SL field.';
                }
                field("User Defined 4_SL"; Rec."User Defined 4_SL")
                {
                    Caption = 'User Defined 4_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 4_SL field.';
                }
                field(CANCELLED_TRX_NUMBER_SL; Rec.CANCELLED_TRX_NUMBER_SL)
                {
                    Caption = 'CANCELLED_TRX_NUMBER_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_SL field.';
                }
                field(CANCELLED_TRX_DATE_SL; Rec.CANCELLED_TRX_DATE_SL)
                {
                    Caption = 'CANCELLED_TRX_DATE_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_SL field.';
                }
                field(ORIGINAL_TRX_MODIFIED_SL; Rec.ORIGINAL_TRX_MODIFIED_SL)
                {
                    Caption = 'ORIGINAL_TRX_MODIFIED_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_SL field.';
                }
                field(ORIGINAL_TRX_NUMBER_SL; Rec.ORIGINAL_TRX_NUMBER_SL)
                {
                    Caption = 'ORIGINAL_TRX_NUMBER_SL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_SL field.';
                }
                field(SUPCOD; Rec.SUPCOD)
                {
                    Caption = 'SUPCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SUPCOD field.';
                }
                field(PONO; Rec.PONO)
                {
                    Caption = 'PONO';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PONO field.';
                }
                field(PAXNAM; Rec.PAXNAM)
                {
                    Caption = 'PAXNAM';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PAXNAM field.';
                }
                field(CURCOD_PH; Rec.CURCOD_PH)
                {
                    Caption = 'CURCOD_PH';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CURCOD_PH field.';
                }
                field(CONVERSION_RATE_PH; Rec.CONVERSION_RATE_PH)
                {
                    Caption = 'CONVERSION_RATE_PH';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE_PH field.';
                }
                field(NO_OF_ADULT; Rec.NO_OF_ADULT)
                {
                    Caption = 'NO_OF_ADULT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_ADULT field.';
                }
                field(NO_OF_CHILD; Rec.NO_OF_CHILD)
                {
                    Caption = 'NO_OF_CHILD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_CHILD field.';
                }
                field(NO_OF_INFANT; Rec.NO_OF_INFANT)
                {
                    Caption = 'NO_OF_INFANT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_INFANT field.';
                }
                field(NO_OF_ROOMS; Rec.NO_OF_ROOMS)
                {
                    Caption = 'NO_OF_ROOMS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_ROOMS field.';
                }
                field(NO_OF_NIGHTS; Rec.NO_OF_NIGHTS)
                {
                    Caption = 'NO_OF_NIGHTS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NO_OF_NIGHTS field.';
                }
                field("User Defined 1_for Purchases"; Rec."User Defined 1_for Purchases")
                {
                    Caption = 'User Defined 1_for Purchases';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 1_for Purchases field.';
                }
                field("User Defined 2_for Purchases"; Rec."User Defined 2_for Purchases")
                {
                    Caption = 'User Defined 2_for Purchases';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 2_for Purchases field.';
                }
                field("User Defined 3_for Purchases"; Rec."User Defined 3_for Purchases")
                {
                    Caption = 'User Defined 3_for Purchases';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 3_for Purchases field.';
                }
                field("User Defined 4_for Purchases"; Rec."User Defined 4_for Purchases")
                {
                    Caption = 'User Defined 4_for Purchases';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the User Defined 4_for Purchases field.';
                }
                field(CANCELLED_TRX_NUMBER_PL; Rec.CANCELLED_TRX_NUMBER_PL)
                {
                    Caption = 'CANCELLED_TRX_NUMBER_PL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_NUMBER_PL field.';
                }
                field(CANCELLED_TRX_DATE_PL; Rec.CANCELLED_TRX_DATE_PL)
                {
                    Caption = 'CANCELLED_TRX_DATE_PL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CANCELLED_TRX_DATE_PL field.';
                }
                field(ORIGINAL_TRX_MODIFIED_PL; Rec.ORIGINAL_TRX_MODIFIED_PL)
                {
                    Caption = 'ORIGINAL_TRX_MODIFIED_PL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_MODIFIED_PL field.';
                }
                field(ORIGINAL_TRX_NUMBER_PL; Rec.ORIGINAL_TRX_NUMBER_PL)
                {
                    Caption = 'ORIGINAL_TRX_NUMBER_PL';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIGINAL_TRX_NUMBER_PL field.';
                }
                field(Sucess; Rec.Sucess)
                {
                    Caption = 'Sucess';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Sucess field.';
                }
                field(ErrorDesc; Rec.ErrorDesc)
                {
                    Caption = 'ErrorDesc';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ErrorDesc field.';
                }
                field(INTERFACE_LINE_CONTEXT; Rec.INTERFACE_LINE_CONTEXT)
                {
                    Caption = 'INTERFACE_LINE_CONTEXT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_CONTEXT field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_1; Rec.INTERFACE_LINE_ATTRIBUTE_1)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_1';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_1 field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_2; Rec.INTERFACE_LINE_ATTRIBUTE_2)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_2';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_2 field.';
                }
                field(INTERFACE_LINE_ATTRIBUTE_3; Rec.INTERFACE_LINE_ATTRIBUTE_3)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_3';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INTERFACE_LINE_ATTRIBUTE_3 field.';
                }
                field(BATCH_SOURCE_NAME; Rec.BATCH_SOURCE_NAME)
                {
                    Caption = 'BATCH_SOURCE_NAME';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the BATCH_SOURCE_NAME field.';
                }
                field(DESCRIPTION; Rec.DESCRIPTION)
                {
                    Caption = 'DESCRIPTION';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DESCRIPTION field.';
                }
                field(FUNCTIONAL_CURR_AMOUNT; Rec.FUNCTIONAL_CURR_AMOUNT)
                {
                    Caption = 'FUNCTIONAL_CURR_AMOUNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FUNCTIONAL_CURR_AMOUNT field.';
                }
                field(CUST_TRX_TYPE_NAME; Rec.CUST_TRX_TYPE_NAME)
                {
                    Caption = 'CUST_TRX_TYPE_NAME';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CUST_TRX_TYPE_NAME field.';
                }
                field(ORIG_SYSTEM_BATCH_NAME; Rec.ORIG_SYSTEM_BATCH_NAME)
                {
                    Caption = 'ORIG_SYSTEM_BATCH_NAME';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BATCH_NAME field.';
                }
                field(CONVERSION_TYPE; Rec.CONVERSION_TYPE)
                {
                    Caption = 'CONVERSION_TYPE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CONVERSION_TYPE field.';
                }
                field(CONVERSION_DATE; Rec.CONVERSION_DATE)
                {
                    Caption = 'CONVERSION_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CONVERSION_DATE field.';
                }
                field(PURCHASE_ORDER; Rec.PURCHASE_ORDER)
                {
                    Caption = 'PURCHASE_ORDER';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PURCHASE_ORDER field.';
                }
                field(ATTRIBUTE1; Rec.ATTRIBUTE1)
                {
                    Caption = 'ATTRIBUTE1';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ATTRIBUTE1 field.';
                }
                field(ACCOUNT_CLASS; Rec.ACCOUNT_CLASS)
                {
                    Caption = 'ACCOUNT_CLASS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ACCOUNT_CLASS field.';
                }
                field(SEGMENT1; Rec.SEGMENT1)
                {
                    Caption = 'SEGMENT1';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SEGMENT1 field.';
                }
                field(SEGMENT2; Rec.SEGMENT2)
                {
                    Caption = 'SEGMENT2';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SEGMENT2 field.';
                }
                field(SEGMENT3; Rec.SEGMENT3)
                {
                    Caption = 'SEGMENT3';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SEGMENT3 field.';
                }
                field(SEGMENT4; Rec.SEGMENT4)
                {
                    Caption = 'SEGMENT4';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SEGMENT4 field.';
                }
                field(SEGMENT5; Rec.SEGMENT5)
                {
                    Caption = 'SEGMENT5';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SEGMENT5 field.';
                }
                field(DR_AMOUNT; Rec.DR_AMOUNT)
                {
                    Caption = 'DR_AMOUNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DR_AMOUNT field.';
                }
                field(CR_AMOUNT; Rec.CR_AMOUNT)
                {
                    Caption = 'CR_AMOUNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CR_AMOUNT field.';
                }
                field(SRVDRN; Rec.SRVDRN)
                {
                    Caption = 'SRVDRN';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDRN field.';
                }
                field(SRVDTTO; Rec.SRVDTTO)
                {
                    Caption = 'SRVDTTO';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDTTO field.';
                }
                field(SRVDSTCIT; Rec.SRVDSTCIT)
                {
                    Caption = 'SRVDSTCIT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDSTCIT field.';
                }
                field(SRVDSTCTY; Rec.SRVDSTCTY)
                {
                    Caption = 'SRVDSTCTY';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVDSTCTY field.';
                }
                field(POTYPCODDSC; Rec.POTYPCODDSC)
                {
                    Caption = 'POTYPCODDSC';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the POTYPCODDSC field.';
                }
                field(SRVTYPCODDSC; Rec.SRVTYPCODDSC)
                {
                    Caption = 'SRVTYPCODDSC';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVTYPCODDSC field.';
                }
                field(SRVCODDSC; Rec.SRVCODDSC)
                {
                    Caption = 'SRVCODDSC';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVCODDSC field.';
                }
                field(HSHTOT; Rec.HSHTOT)
                {
                    Caption = 'HSHTOT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the HSHTOT field.';
                }
                field(TAX_AMOUNT; Rec.TAX_AMOUNT)
                {
                    Caption = 'TAX_AMOUNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the TAX_AMOUNT field.';
                }
                field(INFFDRLIAHDRSEQID; Rec.INFFDRLIAHDRSEQID)
                {
                    Caption = 'INFFDRLIAHDRSEQID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INFFDRLIAHDRSEQID field.';
                }
                field(INFLIAHDRSEQID; Rec.INFLIAHDRSEQID)
                {
                    Caption = 'INFLIAHDRSEQID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the INFLIAHDRSEQID field.';
                }
                field(FDRCOD; Rec.FDRCOD)
                {
                    Caption = 'FDRCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the FDRCOD field.';
                }
                field(DTOFDWNLD; Rec.DTOFDWNLD)
                {
                    Caption = 'DTOFDWNLD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the DTOFDWNLD field.';
                }
                field(PAXCNT; Rec.PAXCNT)
                {
                    Caption = 'PAXCNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PAXCNT field.';
                }
                field(CRBY; Rec.CRBY)
                {
                    Caption = 'CRBY';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CRBY field.';
                }
                field(UPDDT; Rec.UPDDT)
                {
                    Caption = 'UPDDT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the UPDDT field.';
                }
                field(UPDBY; Rec.UPDBY)
                {
                    Caption = 'UPDBY';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the UPDBY field.';
                }
                field(VERNO; Rec.VERNO)
                {
                    Caption = 'VERNO';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VERNO field.';
                }
                field(UPLID; Rec.UPLID)
                {
                    Caption = 'UPLID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the UPLID field.';
                }
                field(PSTIMP; Rec.PSTIMP)
                {
                    Caption = 'PSTIMP';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PSTIMP field.';
                }
                field(PSTDT; Rec.PSTDT)
                {
                    Caption = 'PSTDT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PSTDT field.';
                }
                field(SRVCODREMDSC; Rec.SRVCODREMDSC)
                {
                    Caption = 'SRVCODREMDSC';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVCODREMDSC field.';
                }
                field(SRVQTY; Rec.SRVQTY)
                {
                    Caption = 'SRVQTY';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVQTY field.';
                }
                field(SRVAMT; Rec.SRVAMT)
                {
                    Caption = 'SRVAMT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVAMT field.';
                }
                field(AMDDT; Rec.AMDDT)
                {
                    Caption = 'AMDDT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AMDDT field.';
                }
                field(SOBCOD; Rec.SOBCOD)
                {
                    Caption = 'SOBCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SOBCOD field.';
                }
                field(CSTCNTCOD; Rec.CSTCNTCOD)
                {
                    Caption = 'CSTCNTCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CSTCNTCOD field.';
                }
                field(NMLCOD; Rec.NMLCOD)
                {
                    Caption = 'NMLCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the NMLCOD field.';
                }
                field(SUBNMLCOD; Rec.SUBNMLCOD)
                {
                    Caption = 'SUBNMLCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SUBNMLCOD field.';
                }
                field(RECOCOD; Rec.RECOCOD)
                {
                    Caption = 'RECOCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the RECOCOD field.';
                }
                field(ANLCOD1; Rec.ANLCOD1)
                {
                    Caption = 'ANLCOD1';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ANLCOD1 field.';
                }
                field(VATCOD; Rec.VATCOD)
                {
                    Caption = 'VATCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VATCOD field.';
                }
                field(VATPER; Rec.VATPER)
                {
                    Caption = 'VATPER';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VATPER field.';
                }
                field(VATAMT; Rec.VATAMT)
                {
                    Caption = 'VATAMT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the VATAMT field.';
                }
                field(SRVCLASS; Rec.SRVCLASS)
                {
                    Caption = 'SRVCLASS';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVCLASS field.';
                }
                field(USER_JE_CATEGORY_NAME; Rec.USER_JE_CATEGORY_NAME)
                {
                    Caption = 'USER_JE_CATEGORY_NAME';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the USER_JE_CATEGORY_NAME field.';
                }
                field(USER_JE_SOURCE_NAME; Rec.USER_JE_SOURCE_NAME)
                {
                    Caption = 'USER_JE_SOURCE_NAME';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the USER_JE_SOURCE_NAME field.';
                }
                field(ENTERED_DR; Rec.ENTERED_DR)
                {
                    Caption = 'ENTERED_DR';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ENTERED_DR field.';
                }
                field(ENTERED_CR; Rec.ENTERED_CR)
                {
                    Caption = 'ENTERED_CR';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ENTERED_CR field.';
                }
                field(ACCOUNTED_DR; Rec.ACCOUNTED_DR)
                {
                    Caption = 'ACCOUNTED_DR';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ACCOUNTED_DR field.';
                }
                field(ACCOUNTED_CR; Rec.ACCOUNTED_CR)
                {
                    Caption = 'ACCOUNTED_CR';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ACCOUNTED_CR field.';
                }
                field(REFERENCE1; Rec.REFERENCE1)
                {
                    Caption = 'REFERENCE1';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE1 field.';
                }
                field(REFERENCE2; Rec.REFERENCE2)
                {
                    Caption = 'REFERENCE2';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE2 field.';
                }
                field(REFERENCE3; Rec.REFERENCE3)
                {
                    Caption = 'REFERENCE3';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE3 field.';
                }
                field(REFERENCE4; Rec.REFERENCE4)
                {
                    Caption = 'REFERENCE4';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE4 field.';
                }
                field(REFERENCE5; Rec.REFERENCE5)
                {
                    Caption = 'REFERENCE5';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE5 field.';
                }
                field(REFERENCE6; Rec.REFERENCE6)
                {
                    Caption = 'REFERENCE6';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE6 field.';
                }
                field(ACCOUNTING_DATE; Rec.ACCOUNTING_DATE)
                {
                    Caption = 'ACCOUNTING_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ACCOUNTING_DATE field.';
                }
                field(AMOUNT; Rec.AMOUNT)
                {
                    Caption = 'AMOUNT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the AMOUNT field.';
                }
                field(ATTRIBUTE2; Rec.ATTRIBUTE2)
                {
                    Caption = 'ATTRIBUTE2';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ATTRIBUTE2 field.';
                }
                field(ATTRIBUTE3; Rec.ATTRIBUTE3)
                {
                    Caption = 'ATTRIBUTE3';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ATTRIBUTE3 field.';
                }
                field(CONVERSION_RATE; Rec.CONVERSION_RATE)
                {
                    Caption = 'CONVERSION_RATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CONVERSION_RATE field.';
                }
                field(ORIG_SYSTEM_BILL_CUSTOMER_REF; Rec.ORIG_SYSTEM_BILL_CUSTOMER_REF)
                {
                    Caption = 'ORIG_SYSTEM_BILL_CUSTOMER_REF';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_BILL_CUSTOMER_REF field.';
                }
                field(ORIG_SYSTEM_REF_LINE_ID; Rec.ORIG_SYSTEM_REF_LINE_ID)
                {
                    Caption = 'ORIG_SYSTEM_REF_LINE_ID';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the ORIG_SYSTEM_REF_LINE_ID field.';
                }
                field(POCRDT; Rec.POCRDT)
                {
                    Caption = 'POCRDT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the POCRDT field.';
                }
                field(POTYPCOD; Rec.POTYPCOD)
                {
                    Caption = 'POTYPCOD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the POTYPCOD field.';
                }
                field(REFERENCE10; Rec.REFERENCE10)
                {
                    Caption = 'REFERENCE10';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the REFERENCE10 field.';
                }
                field(SRVRAT; Rec.SRVRAT)
                {
                    Caption = 'SRVRAT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the SRVRAT field.';
                }
                field(CRDT; Rec.CRDT)
                {
                    Caption = 'CRDT';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CRDT field.';
                }
                field(CURRENCY_CONV_DATE; Rec.CURRENCY_CONV_DATE)
                {
                    Caption = 'CURRENCY_CONV_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CURRENCY_CONV_DATE field.';
                }
                field(USER_CURRENCY_CONV_TYPE; Rec.USER_CURRENCY_CONV_TYPE)
                {
                    Caption = 'USER_CURRENCY_CONV_TYPE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the USER_CURRENCY_CONV_TYPE field.';
                }
                field(JE_LINE_NUM; Rec.JE_LINE_NUM)
                {
                    Caption = 'JE_LINE_NUM';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the JE_LINE_NUM field.';
                }
                field(GL_POSTED_DATE; Rec.GL_POSTED_DATE)
                {
                    Caption = 'GL_POSTED_DATE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the GL_POSTED_DATE field.';
                }
                field(UAE_TAX_CODE; Rec.UAE_TAX_CODE)
                {
                    Caption = 'UAE_TAX_CODE';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the UAE_TAX_CODE field.';
                }
                field(UAE_TAX_COD; Rec.UAE_TAX_COD)
                {
                    Caption = 'UAE_TAX_COD';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the UAE_TAX_COD field.';
                }
                field("Entry Type"; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Entry Type field.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    Caption = 'Posted Document No.';
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Posted Document No. field.';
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
                    RunAutoProcess: Codeunit "Run Auto Process";
                begin
                    RunAutoProcess.SetManual(true);
                    RunAutoProcess.Run(Rec);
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