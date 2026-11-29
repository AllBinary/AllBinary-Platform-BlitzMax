' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface Money OrderInterface

Type FedExShippingModule Extends JObject Implements ShippingInterface
    Field name_FedExShippingModule:String
    Field description_FedExShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FedExShippingModule()
        Self.name_FedExShippingModule = "FedEx"
        Self.description_FedExShippingModule = "Fast Mail"
    End Method
    

    Method jinit_FedExShippingModule:FedExShippingModule()
        Self.jfields_FedExShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Return New Money.jinit_Money()
    End Method
    

    Method getDescription:String()
        Return Self.description_FedExShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_FedExShippingModule
    End Method
End Type

Type FedExShippingModule_S
    Global jinst:FedExShippingModule_S

    Function jc:FedExShippingModule_S()
        If jinst = Null Then
            jinst = New FedExShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

