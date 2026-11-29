' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface CommonStrings Money OrderInterface

Type NoShippingModule Extends JObject Implements ShippingInterface
    Field commonStrings_t:CommonStrings
    Field name_NoShippingModule:String
    Field description_NoShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoShippingModule()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.name_NoShippingModule = "No Shipping"
        Self.description_NoShippingModule = "This shipping method is for items that are not shipped."
    End Method
    

    Method jinit_NoShippingModule:NoShippingModule()
        Self.jfields_NoShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Return New Money.jinit_Money()
    End Method
    

    Method getDescription:String()
        Return Self.description_NoShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_NoShippingModule
    End Method
End Type

Type NoShippingModule_S
    Global jinst:NoShippingModule_S

    Function jc:NoShippingModule_S()
        If jinst = Null Then
            jinst = New NoShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

