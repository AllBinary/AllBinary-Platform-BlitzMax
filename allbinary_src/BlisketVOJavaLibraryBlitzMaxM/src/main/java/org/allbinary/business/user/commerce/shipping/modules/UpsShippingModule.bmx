' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface Money OrderInterface

Type UpsShippingModule Extends JObject Implements ShippingInterface
    Field name_UpsShippingModule:String
    Field description_UpsShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UpsShippingModule()
        Self.name_UpsShippingModule = "UPS"
        Self.description_UpsShippingModule = "Brown Mail"
    End Method
    

    Method jinit_UpsShippingModule:UpsShippingModule()
        Self.jfields_UpsShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Return New Money.jinit_Money()
    End Method
    

    Method getDescription:String()
        Return Self.description_UpsShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_UpsShippingModule
    End Method
End Type

Type UpsShippingModule_S
    Global jinst:UpsShippingModule_S

    Function jc:UpsShippingModule_S()
        If jinst = Null Then
            jinst = New UpsShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

