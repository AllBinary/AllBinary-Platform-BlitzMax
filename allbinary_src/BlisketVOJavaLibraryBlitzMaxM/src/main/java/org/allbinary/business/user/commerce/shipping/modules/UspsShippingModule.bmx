' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface Money OrderInterface

Type UspsShippingModule Extends JObject Implements ShippingInterface
    Field name_UspsShippingModule:String
    Field description_UspsShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UspsShippingModule()
        Self.name_UspsShippingModule = "USPS"
        Self.description_UspsShippingModule = "Snail Mail"
    End Method
    

    Method jinit_UspsShippingModule:UspsShippingModule()
        Self.jfields_UspsShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Return New Money.jinit_Money()
    End Method
    

    Method getDescription:String()
        Return Self.description_UspsShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_UspsShippingModule
    End Method
End Type

Type UspsShippingModule_S
    Global jinst:UspsShippingModule_S

    Function jc:UspsShippingModule_S()
        If jinst = Null Then
            jinst = New UspsShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

