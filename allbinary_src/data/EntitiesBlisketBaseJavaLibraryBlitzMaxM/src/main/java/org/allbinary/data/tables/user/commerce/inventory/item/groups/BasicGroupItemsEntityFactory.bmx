' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.groups
' juses LogUtil BasicGroupItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type BasicGroupItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGroupItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicGroupItemsEntityFactory:BasicGroupItemsEntityFactory()
        Self.jfields_BasicGroupItemsEntityFactory()
        Return Self
    End Method
    

    Method getBasicGroupItemsEntityInstance:BasicGroupItemsEntity()
        Try
            Return New BasicGroupItemsEntity.jinit_BasicGroupItemsEntity()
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

Type BasicGroupItemsEntityFactory_S
    Global jinst:BasicGroupItemsEntityFactory_S
    Field instance:BasicGroupItemsEntityFactory

    Function jc:BasicGroupItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicGroupItemsEntityFactory.jinit_BasicGroupItemsEntityFactory()
    End Method
    

    Function getInstance:BasicGroupItemsEntityFactory()
        Return BasicGroupItemsEntityFactory_S.jc().instance
    End Function
End Type

