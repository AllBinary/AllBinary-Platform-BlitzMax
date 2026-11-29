' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping
' juses

Type ShippingMethodData Extends JObject
    

    Method jinit_ShippingMethodData:ShippingMethodData()
        Return Self
    End Method
End Type

Type ShippingMethodData_S
    Global jinst:ShippingMethodData_S
    Field DESCRIPTION:String
    Field DEFAULT_:String
    Field NAME:String
    Field GROUP:String
    Field COST:String

    Function jc:ShippingMethodData_S()
        If jinst = Null Then
            jinst = New ShippingMethodData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DESCRIPTION = "SHIPPINGMETHOD_DESCRIPTION"
        Self.DEFAULT_ = "SHIPPINGMETHOD_DEFAULT"
        Self.NAME = "SHIPPINGMETHOD_NAME"
        Self.GROUP = "SHIPPINGMETHOD_GROUP"
        Self.COST = "SHIPPINGMETHOD_COST"
    End Method
End Type

