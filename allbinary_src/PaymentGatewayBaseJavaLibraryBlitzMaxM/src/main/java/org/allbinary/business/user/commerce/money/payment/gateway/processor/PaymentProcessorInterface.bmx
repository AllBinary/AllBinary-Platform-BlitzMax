' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.processor
' juses DomNodeInterface PaymentException Exception

Interface PaymentProcessorInterface Extends DomNodeInterface
    Method process()
End Interface

Type PaymentProcessorInterface_S
    Global jinst:PaymentProcessorInterface_S

    Function jc:PaymentProcessorInterface_S()
        If jinst = Null Then
            jinst = New PaymentProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

