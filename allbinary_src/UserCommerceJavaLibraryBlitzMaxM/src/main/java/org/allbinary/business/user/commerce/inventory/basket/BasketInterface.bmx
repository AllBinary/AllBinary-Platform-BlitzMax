' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.basket
' juses JInteger Set HashMap Money MoneyException

Interface BasketInterface
    Method addItem(id:String, num:String)
    Method removeItem(id:String)
    Method adjustItem(id:String, num:String)
    Method getTotalWeight:String()
    Method getNumberOfItems:JInteger()
    Method getIds:Set()
    Method getItems:HashMap()
    Method getNumberOf:JInteger(product:String)
    Method getSubTotal:Money()
End Interface

Type BasketInterface_S
    Global jinst:BasketInterface_S

    Function jc:BasketInterface_S()
        If jinst = Null Then
            jinst = New BasketInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

