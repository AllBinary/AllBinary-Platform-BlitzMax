' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.address.billing
' juses LogUtil BillingAddressesEntity LogConfigTypes LogConfigTypeFactory CommonStrings Exception StreetAddressesEntity

Type BillingAddressesEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BillingAddressesEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BillingAddressesEntityFactory:BillingAddressesEntityFactory()
        Self.jfields_BillingAddressesEntityFactory()
        Return Self
    End Method
    

    Method getInstance:StreetAddressesEntity(userName:String)
        Try
            Return New BillingAddressesEntity.jinit_BillingAddressesEntity(userName)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type BillingAddressesEntityFactory_S
    Global jinst:BillingAddressesEntityFactory_S
    Field instance:BillingAddressesEntityFactory

    Function jc:BillingAddressesEntityFactory_S()
        If jinst = Null Then
            jinst = New BillingAddressesEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BillingAddressesEntityFactory.jinit_BillingAddressesEntityFactory()
    End Method
    

    Function getInstance:BillingAddressesEntityFactory()
        Return BillingAddressesEntityFactory_S.jc().instance
    End Function
End Type

