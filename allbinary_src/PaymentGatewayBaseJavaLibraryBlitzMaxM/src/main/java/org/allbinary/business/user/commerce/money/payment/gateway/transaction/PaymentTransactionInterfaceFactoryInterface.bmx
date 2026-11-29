' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses PaymentTransactionInterface OrderHistory Exception TenderType

Interface PaymentTransactionInterfaceFactoryInterface
    Method getInstance:PaymentTransactionInterface(orderHistory_l:OrderHistory)
    Method getSaleTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
    Method getCreditTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
    Method getAuthorizationTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
    Method getCaptureDelayedTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
    Method getVoidTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
    Method getInquiryTransaction:PaymentTransactionInterface(tenderType_l:TenderType)
End Interface

Type PaymentTransactionInterfaceFactoryInterface_S
    Global jinst:PaymentTransactionInterfaceFactoryInterface_S

    Function jc:PaymentTransactionInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New PaymentTransactionInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

