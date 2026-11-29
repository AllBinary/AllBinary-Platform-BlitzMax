' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.basket
' juses

Type BasketData Extends JObject
    

    Method jinit_BasketData:BasketData()
        Return Self
    End Method
End Type

Type BasketData_S
    Global jinst:BasketData_S
    Field BASKET:String
    Field NAME:String
    Field BASKETREVIEW:String
    Field TOTALWEIGHT:String
    Field ITEMTOTAL:String
    Field ITEMTOTALINBASKET:String
    Field SUBTOTAL:String
    Field ISEMPTY:String
    Field INSERT:String
    Field DELETE_:String
    Field ADJUST:String

    Function jc:BasketData_S()
        If jinst = Null Then
            jinst = New BasketData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.BASKET = "BASKET"
        Self.NAME = "NAME"
        Self.BASKETREVIEW = "BASKET_REVIEW"
        Self.TOTALWEIGHT = "BASKET_TOTALWEIGTH"
        Self.ITEMTOTAL = "BASKET_ITEMTOTAL"
        Self.ITEMTOTALINBASKET = "BASKET_ITEMTOTALINBASKET"
        Self.SUBTOTAL = "BASKET_SUBTOTAL"
        Self.ISEMPTY = "BASKET_ISEMPTY"
        Self.INSERT = "BASKET_INSERT"
        Self.DELETE_ = "BASKET_DELETE"
        Self.ADJUST = "BASKET_ADJUST"
    End Method
End Type

