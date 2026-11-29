' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment
' juses BasicDataTableInterface JInteger PaymentInterface BasicArrayList

Interface PaymentEntityInterface Extends BasicDataTableInterface
    Method getLastId:String(userName:String)
    Method setDefault(userName:String, index:JInteger)
    Method getDefault:PaymentInterface(userName:String)
    Method get:BasicArrayList(userName:String)
    Method add(userName:String, paymentInterface_l:PaymentInterface)
    Method remove(userName:String, index:JInteger)
    Method insert(values:BasicArrayList)
End Interface

Type PaymentEntityInterface_S
    Global jinst:PaymentEntityInterface_S

    Function jc:PaymentEntityInterface_S()
        If jinst = Null Then
            jinst = New PaymentEntityInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

