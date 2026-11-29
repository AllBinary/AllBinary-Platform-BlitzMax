' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment
' juses Exception

Type PaymentException Extends Exception
    

    Method jinit_PaymentException:PaymentException(error:String)
        Self.jinit_Exception(error)
        Return Self
    End Method
End Type

Type PaymentException_S
    Global jinst:PaymentException_S

    Function jc:PaymentException_S()
        If jinst = Null Then
            jinst = New PaymentException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

