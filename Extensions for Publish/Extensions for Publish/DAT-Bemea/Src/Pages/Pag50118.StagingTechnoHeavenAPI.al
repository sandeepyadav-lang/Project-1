page 50118 "Staging Techno Heaven API"
{
    APIGroup = 'apiGroup';
    APIPublisher = 'beg';
    APIVersion = 'v1.0';
    ApplicationArea = All;
    Caption = 'stagingTechnoHeavenAPI';
    DelayedInsert = true;
    EntityName = 'stagingtechnoheaven';
    EntitySetName = 'stagingtechnoheaven';
    PageType = API;
    SourceTable = "Staging Techno Heaven";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(entryID; Rec.ENTRY_ID)
                {
                    Caption = 'ENTRY_ID';
                }
                field(customerNO; Rec.CUSTOMER_NO)
                {
                    Caption = 'CUSTOMER_NO';
                }
                field(trxDATE; Rec.TRX_DATE)
                {
                    Caption = 'TRX_DATE';
                }
                field(glDATE; Rec.GL_DATE)
                {
                    Caption = 'GL_DATE';
                }
                field(dueDATE; Rec.DUE_DATE)
                {
                    Caption = 'DUE_DATE';
                }
                field(currencyCODESH; Rec.CURRENCY_CODE_SH)
                {
                    Caption = 'CURRENCY_CODE_SH';
                }
                field(conversionRATESH; Rec.CONVERSION_RATE_SH)
                {
                    Caption = 'CONVERSION_RATE_SH';
                }
                field(salespersonCODE; Rec.SALESPERSON_CODE)
                {
                    Caption = 'SALESPERSON_CODE';
                }
                field(transactionID; Rec.TRANSACTION_ID)
                {
                    Caption = 'TRANSACTION_ID';
                }
                field(dataSOURCE; Rec.DATA_SOURCE)
                {
                    Caption = 'DATA_SOURCE';
                }
                field(lineNO; Rec."LINE_NO.")
                {
                    Caption = 'LINE_NO.';
                }
                field(trxNUMBER; Rec.TRX_NUMBER)
                {
                    Caption = 'TRX_NUMBER';
                }
                field(srvtypcod; Rec.SRVTYPCOD)
                {
                    Caption = 'SRVTYPCOD';
                }
                field(srvdtfrm; Rec.SRVDTFRM)
                {
                    Caption = 'SRVDTFRM';
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(salesPriceInclAllTaxes; Rec."Sales Price incl all Taxes")
                {
                    Caption = 'Sales Price incl all Taxes';
                }
                field(purchaseCostInclAllTaxes; Rec."Purchase Cost incl all Taxes")
                {
                    Caption = 'Purchase Cost incl all Taxes';
                }
                field(businessEntity; Rec."Business Entity")
                {
                    Caption = 'Business Entity';
                }
                field(bookingID; Rec.BOOKING_ID)
                {
                    Caption = 'BOOKING_ID';
                }
                field(voucherNumber; Rec."Voucher Number")
                {
                    Caption = 'Voucher Number';
                }
                field(branchCode; Rec."Branch Code")
                {
                    Caption = 'Branch Code';
                }
                field(departmentCode; Rec."Department Code")
                {
                    Caption = 'Department Code';
                }
                field(mediaCode; Rec."Media Code")
                {
                    Caption = 'Media Code';
                }
                field(userDefined1SL; Rec."User Defined 1_SL")
                {
                    Caption = 'User Defined 1_SL';
                }
                field(userDefined2SL; Rec."User Defined 2_SL")
                {
                    Caption = 'User Defined 2_SL';
                }
                field(userDefined3SL; Rec."User Defined 3_SL")
                {
                    Caption = 'User Defined 3_SL';
                }
                field(userDefined4SL; Rec."User Defined 4_SL")
                {
                    Caption = 'User Defined 4_SL';
                }
                field(cancelledTRXNUMBERSL; Rec.CANCELLED_TRX_NUMBER_SL)
                {
                    Caption = 'CANCELLED_TRX_NUMBER_SL';
                }
                field(cancelledTRXDATESL; Rec.CANCELLED_TRX_DATE_SL)
                {
                    Caption = 'CANCELLED_TRX_DATE_SL';
                }
                field(originalTRXMODIFIEDSL; Rec.ORIGINAL_TRX_MODIFIED_SL)
                {
                    Caption = 'ORIGINAL_TRX_MODIFIED_SL';
                }
                field(originalTRXNUMBERSL; Rec.ORIGINAL_TRX_NUMBER_SL)
                {
                    Caption = 'ORIGINAL_TRX_NUMBER_SL';
                }
                field(supcod; Rec.SUPCOD)
                {
                    Caption = 'SUPCOD';
                }
                field(pono; Rec.PONO)
                {
                    Caption = 'PONO';
                }
                field(paxnam; Rec.PAXNAM)
                {
                    Caption = 'PAXNAM';
                }
                field(curcodPH; Rec.CURCOD_PH)
                {
                    Caption = 'CURCOD_PH';
                }
                field(conversionRATEPH; Rec.CONVERSION_RATE_PH)
                {
                    Caption = 'CONVERSION_RATE_PH';
                }
                field(noOFADULT; Rec.NO_OF_ADULT)
                {
                    Caption = 'NO_OF_ADULT';
                }
                field(noOFCHILD; Rec.NO_OF_CHILD)
                {
                    Caption = 'NO_OF_CHILD';
                }
                field(noOFINFANT; Rec.NO_OF_INFANT)
                {
                    Caption = 'NO_OF_INFANT';
                }
                field(noOFROOMS; Rec.NO_OF_ROOMS)
                {
                    Caption = 'NO_OF_ROOMS';
                }
                field(noOFNIGHTS; Rec.NO_OF_NIGHTS)
                {
                    Caption = 'NO_OF_NIGHTS';
                }
                field(userDefined1ForPurchases; Rec."User Defined 1_for Purchases")
                {
                    Caption = 'User Defined 1_for Purchases';
                }
                field(userDefined2ForPurchases; Rec."User Defined 2_for Purchases")
                {
                    Caption = 'User Defined 2_for Purchases';
                }
                field(userDefined3ForPurchases; Rec."User Defined 3_for Purchases")
                {
                    Caption = 'User Defined 3_for Purchases';
                }
                field(userDefined4ForPurchases; Rec."User Defined 4_for Purchases")
                {
                    Caption = 'User Defined 4_for Purchases';
                }
                field(cancelledTRXNUMBERPL; Rec.CANCELLED_TRX_NUMBER_PL)
                {
                    Caption = 'CANCELLED_TRX_NUMBER_PL';
                }
                field(cancelledTRXDATEPL; Rec.CANCELLED_TRX_DATE_PL)
                {
                    Caption = 'CANCELLED_TRX_DATE_PL';
                }
                field(originalTRXMODIFIEDPL; Rec.ORIGINAL_TRX_MODIFIED_PL)
                {
                    Caption = 'ORIGINAL_TRX_MODIFIED_PL';
                }
                field(originalTRXNUMBERPL; Rec.ORIGINAL_TRX_NUMBER_PL)
                {
                    Caption = 'ORIGINAL_TRX_NUMBER_PL';
                }
                field(sucess; Rec.Sucess)
                {
                    Caption = 'Sucess';
                }
                field(errorDesc; Rec.ErrorDesc)
                {
                    Caption = 'ErrorDesc';
                }
                field(interfaceLINECONTEXT; Rec.INTERFACE_LINE_CONTEXT)
                {
                    Caption = 'INTERFACE_LINE_CONTEXT';
                }
                field(interfaceLINEATTRIBUTE1; Rec.INTERFACE_LINE_ATTRIBUTE_1)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_1';
                }
                field(interfaceLINEATTRIBUTE2; Rec.INTERFACE_LINE_ATTRIBUTE_2)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_2';
                }
                field(interfaceLINEATTRIBUTE3; Rec.INTERFACE_LINE_ATTRIBUTE_3)
                {
                    Caption = 'INTERFACE_LINE_ATTRIBUTE_3';
                }
                field(batchSOURCENAME; Rec.BATCH_SOURCE_NAME)
                {
                    Caption = 'BATCH_SOURCE_NAME';
                }
                field(description; Rec.DESCRIPTION)
                {
                    Caption = 'DESCRIPTION';
                }
                field(functionalCURRAMOUNT; Rec.FUNCTIONAL_CURR_AMOUNT)
                {
                    Caption = 'FUNCTIONAL_CURR_AMOUNT';
                }
                field(custTRXTYPENAME; Rec.CUST_TRX_TYPE_NAME)
                {
                    Caption = 'CUST_TRX_TYPE_NAME';
                }
                field(origSYSTEMBATCHNAME; Rec.ORIG_SYSTEM_BATCH_NAME)
                {
                    Caption = 'ORIG_SYSTEM_BATCH_NAME';
                }
                field(conversionTYPE; Rec.CONVERSION_TYPE)
                {
                    Caption = 'CONVERSION_TYPE';
                }
                field(conversionDATE; Rec.CONVERSION_DATE)
                {
                    Caption = 'CONVERSION_DATE';
                }
                field(purchaseORDER; Rec.PURCHASE_ORDER)
                {
                    Caption = 'PURCHASE_ORDER';
                }
                field(attribute1; Rec.ATTRIBUTE1)
                {
                    Caption = 'ATTRIBUTE1';
                }
                field(accountCLASS; Rec.ACCOUNT_CLASS)
                {
                    Caption = 'ACCOUNT_CLASS';
                }
                field(segment1; Rec.SEGMENT1)
                {
                    Caption = 'SEGMENT1';
                }
                field(segment2; Rec.SEGMENT2)
                {
                    Caption = 'SEGMENT2';
                }
                field(segment3; Rec.SEGMENT3)
                {
                    Caption = 'SEGMENT3';
                }
                field(segment4; Rec.SEGMENT4)
                {
                    Caption = 'SEGMENT4';
                }
                field(segment5; Rec.SEGMENT5)
                {
                    Caption = 'SEGMENT5';
                }
                field(drAMOUNT; Rec.DR_AMOUNT)
                {
                    Caption = 'DR_AMOUNT';
                }
                field(crAMOUNT; Rec.CR_AMOUNT)
                {
                    Caption = 'CR_AMOUNT';
                }
                field(srvdrn; Rec.SRVDRN)
                {
                    Caption = 'SRVDRN';
                }
                field(srvdtto; Rec.SRVDTTO)
                {
                    Caption = 'SRVDTTO';
                }
                field(srvdstcit; Rec.SRVDSTCIT)
                {
                    Caption = 'SRVDSTCIT';
                }
                field(srvdstcty; Rec.SRVDSTCTY)
                {
                    Caption = 'SRVDSTCTY';
                }
                field(potypcoddsc; Rec.POTYPCODDSC)
                {
                    Caption = 'POTYPCODDSC';
                }
                field(srvtypcoddsc; Rec.SRVTYPCODDSC)
                {
                    Caption = 'SRVTYPCODDSC';
                }
                field(srvcoddsc; Rec.SRVCODDSC)
                {
                    Caption = 'SRVCODDSC';
                }
                field(hshtot; Rec.HSHTOT)
                {
                    Caption = 'HSHTOT';
                }
                field(taxAMOUNT; Rec.TAX_AMOUNT)
                {
                    Caption = 'TAX_AMOUNT';
                }
                field(inffdrliahdrseqid; Rec.INFFDRLIAHDRSEQID)
                {
                    Caption = 'INFFDRLIAHDRSEQID';
                }
                field(infliahdrseqid; Rec.INFLIAHDRSEQID)
                {
                    Caption = 'INFLIAHDRSEQID';
                }
                field(fdrcod; Rec.FDRCOD)
                {
                    Caption = 'FDRCOD';
                }
                field(dtofdwnld; Rec.DTOFDWNLD)
                {
                    Caption = 'DTOFDWNLD';
                }
                field(paxcnt; Rec.PAXCNT)
                {
                    Caption = 'PAXCNT';
                }
                field(crby; Rec.CRBY)
                {
                    Caption = 'CRBY';
                }
                field(upddt; Rec.UPDDT)
                {
                    Caption = 'UPDDT';
                }
                field(updby; Rec.UPDBY)
                {
                    Caption = 'UPDBY';
                }
                field(verno; Rec.VERNO)
                {
                    Caption = 'VERNO';
                }
                field(uplid; Rec.UPLID)
                {
                    Caption = 'UPLID';
                }
                field(pstimp; Rec.PSTIMP)
                {
                    Caption = 'PSTIMP';
                }
                field(pstdt; Rec.PSTDT)
                {
                    Caption = 'PSTDT';
                }
                field(srvcodremdsc; Rec.SRVCODREMDSC)
                {
                    Caption = 'SRVCODREMDSC';
                }
                field(srvqty; Rec.SRVQTY)
                {
                    Caption = 'SRVQTY';
                }
                field(srvamt; Rec.SRVAMT)
                {
                    Caption = 'SRVAMT';
                }
                field(amddt; Rec.AMDDT)
                {
                    Caption = 'AMDDT';
                }
                field(sobcod; Rec.SOBCOD)
                {
                    Caption = 'SOBCOD';
                }
                field(cstcntcod; Rec.CSTCNTCOD)
                {
                    Caption = 'CSTCNTCOD';
                }
                field(nmlcod; Rec.NMLCOD)
                {
                    Caption = 'NMLCOD';
                }
                field(subnmlcod; Rec.SUBNMLCOD)
                {
                    Caption = 'SUBNMLCOD';
                }
                field(recocod; Rec.RECOCOD)
                {
                    Caption = 'RECOCOD';
                }
                field(anlcod1; Rec.ANLCOD1)
                {
                    Caption = 'ANLCOD1';
                }
                field(vatcod; Rec.VATCOD)
                {
                    Caption = 'VATCOD';
                }
                field(vatper; Rec.VATPER)
                {
                    Caption = 'VATPER';
                }
                field(vatamt; Rec.VATAMT)
                {
                    Caption = 'VATAMT';
                }
                field(srvclass; Rec.SRVCLASS)
                {
                    Caption = 'SRVCLASS';
                }
                field(userJECATEGORYNAME; Rec.USER_JE_CATEGORY_NAME)
                {
                    Caption = 'USER_JE_CATEGORY_NAME';
                }
                field(userJESOURCENAME; Rec.USER_JE_SOURCE_NAME)
                {
                    Caption = 'USER_JE_SOURCE_NAME';
                }
                field(enteredDR; Rec.ENTERED_DR)
                {
                    Caption = 'ENTERED_DR';
                }
                field(enteredCR; Rec.ENTERED_CR)
                {
                    Caption = 'ENTERED_CR';
                }
                field(accountedDR; Rec.ACCOUNTED_DR)
                {
                    Caption = 'ACCOUNTED_DR';
                }
                field(accountedCR; Rec.ACCOUNTED_CR)
                {
                    Caption = 'ACCOUNTED_CR';
                }
                field(reference1; Rec.REFERENCE1)
                {
                    Caption = 'REFERENCE1';
                }
                field(reference2; Rec.REFERENCE2)
                {
                    Caption = 'REFERENCE2';
                }
                field(reference3; Rec.REFERENCE3)
                {
                    Caption = 'REFERENCE3';
                }
                field(reference4; Rec.REFERENCE4)
                {
                    Caption = 'REFERENCE4';
                }
                field(reference5; Rec.REFERENCE5)
                {
                    Caption = 'REFERENCE5';
                }
                field(reference6; Rec.REFERENCE6)
                {
                    Caption = 'REFERENCE6';
                }
                field(currencyCONVDATE; Rec.CURRENCY_CONV_DATE)
                {
                    Caption = 'CURRENCY_CONV_DATE';
                }
                field(userCURRENCYCONVTYPE; Rec.USER_CURRENCY_CONV_TYPE)
                {
                    Caption = 'USER_CURRENCY_CONV_TYPE';
                }
                field(jeLINENUM; Rec.JE_LINE_NUM)
                {
                    Caption = 'JE_LINE_NUM';
                }
                field(glPOSTEDDATE; Rec.GL_POSTED_DATE)
                {
                    Caption = 'GL_POSTED_DATE';
                }
                field(uaeTAXCODE; Rec.UAE_TAX_CODE)
                {
                    Caption = 'UAE_TAX_CODE';
                }
                field(uaeTAXCOD; Rec.UAE_TAX_COD)
                {
                    Caption = 'UAE_TAX_COD';
                }
                field(accountingDATE; Rec.ACCOUNTING_DATE)
                {
                    Caption = 'ACCOUNTING_DATE';
                }
                field(amount; Rec.AMOUNT)
                {
                    Caption = 'AMOUNT';
                }
                field(attribute2; Rec.ATTRIBUTE2)
                {
                    Caption = 'ATTRIBUTE2';
                }
                field(attribute3; Rec.ATTRIBUTE3)
                {
                    Caption = 'ATTRIBUTE3';
                }
                field(conversionRATE; Rec.CONVERSION_RATE)
                {
                    Caption = 'CONVERSION_RATE';
                }
                field(origSYSTEMBILLCUSTOMERREF; Rec.ORIG_SYSTEM_BILL_CUSTOMER_REF)
                {
                    Caption = 'ORIG_SYSTEM_BILL_CUSTOMER_REF';
                }
                field(origSYSTEMREFLINEID; Rec.ORIG_SYSTEM_REF_LINE_ID)
                {
                    Caption = 'ORIG_SYSTEM_REF_LINE_ID';
                }
                field(pocrdt; Rec.POCRDT)
                {
                    Caption = 'POCRDT';
                }
                field(potypcod; Rec.POTYPCOD)
                {
                    Caption = 'POTYPCOD';
                }
                field(reference10; Rec.REFERENCE10)
                {
                    Caption = 'REFERENCE10';
                }
                field(srvrat; Rec.SRVRAT)
                {
                    Caption = 'SRVRAT';
                }
                field(crdt; Rec.CRDT)
                {
                    Caption = 'CRDT';
                }
                field(entryType; Rec."Entry Type")
                {
                    Caption = 'Entry Type';
                }
                field(postedDocumentNo; Rec."Posted Document No.")
                {
                    Caption = 'Posted Document No.';
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                }
                field(bookedUnderCompany; Rec."Booked Under Company")
                {
                    Caption = 'Booked Under Company';
                }
            }
        }
    }
}
