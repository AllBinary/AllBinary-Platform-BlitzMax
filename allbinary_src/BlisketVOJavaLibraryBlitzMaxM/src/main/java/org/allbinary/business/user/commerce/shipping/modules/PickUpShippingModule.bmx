' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface CommonStrings Money OrderInterface

Type PickUpShippingModule Extends JObject Implements ShippingInterface
    Field commonStrings_t:CommonStrings
    Field name_PickUpShippingModule:String
    Field description_PickUpShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PickUpShippingModule()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.name_PickUpShippingModule = "No Shipping (For Pickup Orders Only)"
        Self.description_PickUpShippingModule = "This shipping method is for pickup orders only."
    End Method
    

    Method jinit_PickUpShippingModule:PickUpShippingModule()
        Self.jfields_PickUpShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Return New Money.jinit_Money()
    End Method
    

    Method getDescription:String()
        Return Self.description_PickUpShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_PickUpShippingModule
    End Method
End Type

Type PickUpShippingModule_S
    Global jinst:PickUpShippingModule_S

    Function jc:PickUpShippingModule_S()
        If jinst = Null Then
            jinst = New PickUpShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

