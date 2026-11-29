' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping
' juses ShippingMethodsInterface LogUtil CommonStrings BasicArrayList ShippingInterface ShippingMethodsFactory AbeClientInformationInterface StoreFrontInterface Exception LogConfigTypes LogConfigTypeFactory

Type ShippingMethods Extends JObject Implements ShippingMethodsInterface
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field shippingVector_ShippingMethods:BasicArrayList
    Field defaultShippingMethodInterface_ShippingMethods:ShippingInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingMethods()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_ShippingMethods:ShippingMethods(abeClientInformation:AbeClientInformationInterface, storeFrontInterface_l:StoreFrontInterface)
        Self.jfields_ShippingMethods()
        Self.defaultShippingMethodInterface_ShippingMethods = New ShippingMethodsFactory.jinit_ShippingMethodsFactory(abeClientInformation, storeFrontInterface_l).getDefaultInstance()
        Self.shippingVector_ShippingMethods = New ShippingMethodsFactory.jinit_ShippingMethodsFactory(abeClientInformation, storeFrontInterface_l).getInstance()
        Return Self
    End Method
    

    Method get:BasicArrayList()
        Return Self.shippingVector_ShippingMethods
    End Method
    

    Method getShippingInterface:ShippingInterface(name:String)
        Local shipping:ShippingInterface
        Local size:Int = Self.shippingVector_ShippingMethods.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            shipping = ShippingInterface(Self.shippingVector_ShippingMethods.get(index))
            If (name).Compare(shipping.getName()) = 0 Then
                Return shipping
            End If
                index :+ 1
            Wend
        End If
        Local error:String = "Error Finding Shipping: " + name
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SHIPPINGERROR) Then
            Self.logUtil_t.putF(Self.commonStrings_t.EXCEPTION, Self, "getShippingInterface(String name)")
        End If
        Throw New Exception.jinit_Exception(error)
    End Method
    

    Method getDefault:ShippingInterface()
        Return Self.defaultShippingMethodInterface_ShippingMethods
    End Method
End Type

Type ShippingMethods_S
    Global jinst:ShippingMethods_S

    Function jc:ShippingMethods_S()
        If jinst = Null Then
            jinst = New ShippingMethods_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

