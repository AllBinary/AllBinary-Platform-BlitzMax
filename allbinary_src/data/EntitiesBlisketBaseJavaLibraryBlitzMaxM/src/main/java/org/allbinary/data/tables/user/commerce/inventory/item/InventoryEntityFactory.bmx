' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.item
' juses LogUtil InventoryEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type InventoryEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InventoryEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InventoryEntityFactory:InventoryEntityFactory()
        Self.jfields_InventoryEntityFactory()
        Return Self
    End Method
    

    Method getInventoryEntityInstance:InventoryEntity()
        Try
            Return New InventoryEntity.jinit_InventoryEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "getInventoryEntityInstance()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type InventoryEntityFactory_S
    Global jinst:InventoryEntityFactory_S
    Field instance:InventoryEntityFactory

    Function jc:InventoryEntityFactory_S()
        If jinst = Null Then
            jinst = New InventoryEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New InventoryEntityFactory.jinit_InventoryEntityFactory()
    End Method
    

    Function getInstance:InventoryEntityFactory()
        Return InventoryEntityFactory_S.jc().instance
    End Function
End Type

