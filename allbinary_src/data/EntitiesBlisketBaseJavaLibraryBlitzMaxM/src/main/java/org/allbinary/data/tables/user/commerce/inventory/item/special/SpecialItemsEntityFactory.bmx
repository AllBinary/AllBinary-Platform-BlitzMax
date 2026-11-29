' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.special
' juses LogUtil SpecialItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type SpecialItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpecialItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_SpecialItemsEntityFactory:SpecialItemsEntityFactory()
        Self.jfields_SpecialItemsEntityFactory()
        Return Self
    End Method
    

    Method getSpecialItemsEntityInstance:SpecialItemsEntity()
        Try
            Return New SpecialItemsEntity.jinit_SpecialItemsEntity()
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

Type SpecialItemsEntityFactory_S
    Global jinst:SpecialItemsEntityFactory_S
    Field instance:SpecialItemsEntityFactory

    Function jc:SpecialItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New SpecialItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New SpecialItemsEntityFactory.jinit_SpecialItemsEntityFactory()
    End Method
    

    Function getInstance:SpecialItemsEntityFactory()
        Return SpecialItemsEntityFactory_S.jc().instance
    End Function
End Type

