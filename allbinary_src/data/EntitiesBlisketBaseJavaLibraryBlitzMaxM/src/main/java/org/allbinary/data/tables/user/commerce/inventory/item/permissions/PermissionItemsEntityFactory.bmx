' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item.permissions
' juses LogUtil PermissionItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type PermissionItemsEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PermissionItemsEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PermissionItemsEntityFactory:PermissionItemsEntityFactory()
        Self.jfields_PermissionItemsEntityFactory()
        Return Self
    End Method
End Type

Type PermissionItemsEntityFactory_S
    Global jinst:PermissionItemsEntityFactory_S
    Field instance:PermissionItemsEntityFactory

    Function jc:PermissionItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New PermissionItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PermissionItemsEntityFactory.jinit_PermissionItemsEntityFactory()
    End Method
    

    Function getInstance:PermissionItemsEntityFactory()
        Return PermissionItemsEntityFactory_S.jc().instance
    End Function
    

    Function getPermissionItemsEntityInstance:PermissionItemsEntity()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New PermissionItemsEntity.jinit_PermissionItemsEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "PermissionItemsEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

