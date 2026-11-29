' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses ShippingInterface CommonStrings BasketInterface Money OrderInterface

Type BasicWeightShippingModule Extends JObject Implements ShippingInterface
    Field commonStrings_t:CommonStrings
    Field name_BasicWeightShippingModule:String
    Field description_BasicWeightShippingModule:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWeightShippingModule()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.name_BasicWeightShippingModule = "Basic Shipping (5 to 7 working days)"
        Self.description_BasicWeightShippingModule = "We will soon provide a variety of shipping methods."
    End Method
    

    Method jinit_BasicWeightShippingModule:BasicWeightShippingModule()
        Self.jfields_BasicWeightShippingModule()
        Return Self
    End Method
    

    Method getCost:Money(order:OrderInterface)
        Local basket:BasketInterface = order.getBasket()
        Local money_l:Money = New Money.jinit_Money()
        money_l.add(basket.getTotalWeight())
        money_l.multiply(1)
        money_l.add("3.50")
        Return money_l
    End Method
    

    Method getDescription:String()
        Return Self.description_BasicWeightShippingModule
    End Method
    

    Method getName:String()
        Return Self.name_BasicWeightShippingModule
    End Method
End Type

Type BasicWeightShippingModule_S
    Global jinst:BasicWeightShippingModule_S

    Function jc:BasicWeightShippingModule_S()
        If jinst = Null Then
            jinst = New BasicWeightShippingModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

