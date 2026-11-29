' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.customs
' juses LogUtil CustomItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type CustomItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CustomItemsEntityFactory:CustomItemsEntityFactory()
        Self.jfields_CustomItemsEntityFactory()
        Return Self
    End Method
    

    Method getCustomItemsEntityInstance:CustomItemsEntity()
        Try
            Return New CustomItemsEntity.jinit_CustomItemsEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type CustomItemsEntityFactory_S
    Global jinst:CustomItemsEntityFactory_S
    Field instance:CustomItemsEntityFactory

    Function jc:CustomItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New CustomItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CustomItemsEntityFactory.jinit_CustomItemsEntityFactory()
    End Method
    

    Function getInstance:CustomItemsEntityFactory()
        Return CustomItemsEntityFactory_S.jc().instance
    End Function
End Type

