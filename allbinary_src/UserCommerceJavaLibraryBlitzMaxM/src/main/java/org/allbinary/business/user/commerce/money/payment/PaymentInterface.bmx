' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment
' juses

Interface PaymentInterface
    Method setName(value:String)
    Method setType(value:String)
    Method setExpiration(value:String)
    Method setNumber(value:String)
    Method getId:String()
    Method getName:String()
    Method getType:String()
    Method getExpiration:String()
    Method getEncryption:String()
    Method getNumber:String()
    Method getLastFour:String()
    Method isDefault:Int()
End Interface

Type PaymentInterface_S
    Global jinst:PaymentInterface_S

    Function jc:PaymentInterface_S()
        If jinst = Null Then
            jinst = New PaymentInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

