' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.options
' juses LogUtil BasicOptionItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type BasicOptionItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicOptionItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicOptionItemsEntityFactory:BasicOptionItemsEntityFactory()
        Self.jfields_BasicOptionItemsEntityFactory()
        Return Self
    End Method
    

    Method getBasicOptionItemsEntityInstance:BasicOptionItemsEntity()
        Try
            Return New BasicOptionItemsEntity.jinit_BasicOptionItemsEntity()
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

Type BasicOptionItemsEntityFactory_S
    Global jinst:BasicOptionItemsEntityFactory_S
    Field instance:BasicOptionItemsEntityFactory

    Function jc:BasicOptionItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New BasicOptionItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicOptionItemsEntityFactory.jinit_BasicOptionItemsEntityFactory()
    End Method
    

    Function getInstance:BasicOptionItemsEntityFactory()
        Return BasicOptionItemsEntityFactory_S.jc().instance
    End Function
End Type

