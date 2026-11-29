' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping
' juses

Type ShippingMethodsData Extends JObject

    Method jinit_ShippingMethodsData:ShippingMethodsData()
        Return Self
    End Method
End Type

Type ShippingMethodsData_S
    Global jinst:ShippingMethodsData_S
    Field SHIPPINGMETHODSORDERSUMMARIES:String
    Field SHIPPINGMETHODORDERSUMMARY:String
    Field SHIPPINGMETHODS:String
    Field NAME:String
    Field SHIPPINGCOST:String
    Field TAXRATE:String
    Field SUBTOTAL:String
    Field TAX:String
    Field TOTAL:String

    Function jc:ShippingMethodsData_S()
        If jinst = Null Then
            jinst = New ShippingMethodsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SHIPPINGMETHODSORDERSUMMARIES = "SHIPPINGMETHODS_ORDERSUMMARIES"
        Self.SHIPPINGMETHODORDERSUMMARY = "SHIPPINGMETHOD_ORDERSUMMARY"
        Self.SHIPPINGMETHODS = "SHIPPINGMETHODS"
        Self.NAME = "SHIPPINGMETHODS_NAME"
        Self.SHIPPINGCOST = "SHIPPINGMETHOD_SHIPPINGCOST"
        Self.TAXRATE = "SHIPPINGMETHOD_TAXRATE"
        Self.SUBTOTAL = "SHIPPINGMETHOD_SUBTOTAL"
        Self.TAX = "SHIPPINGMETHOD_TAX"
        Self.TOTAL = "SHIPPINGMETHOD_TOTAL"
    End Method
End Type

