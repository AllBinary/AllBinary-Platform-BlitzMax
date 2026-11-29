' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address.shipping
' juses LogUtil ShippingAddressesEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception StreetAddressesEntity

Type ShippingAddressesEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ShippingAddressesEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ShippingAddressesEntityFactory:ShippingAddressesEntityFactory()
        Self.jfields_ShippingAddressesEntityFactory()
        Return Self
    End Method
    

    Method getInstance:StreetAddressesEntity(userName:String)
        Try
            Return New ShippingAddressesEntity.jinit_ShippingAddressesEntity(userName)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getShippingAddressesEntityInstance()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type ShippingAddressesEntityFactory_S
    Global jinst:ShippingAddressesEntityFactory_S
    Field instance:ShippingAddressesEntityFactory

    Function jc:ShippingAddressesEntityFactory_S()
        If jinst = Null Then
            jinst = New ShippingAddressesEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ShippingAddressesEntityFactory.jinit_ShippingAddressesEntityFactory()
    End Method
    

    Function getInstance:ShippingAddressesEntityFactory()
        Return ShippingAddressesEntityFactory_S.jc().instance
    End Function
End Type

