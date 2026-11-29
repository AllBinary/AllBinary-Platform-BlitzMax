' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses LogUtil OrderItemsEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type OrderItemsEntityFactory Extends JObject
    

    Method jinit_OrderItemsEntityFactory:OrderItemsEntityFactory()
        Return Self
    End Method
End Type

Type OrderItemsEntityFactory_S
    Global jinst:OrderItemsEntityFactory_S

    Function jc:OrderItemsEntityFactory_S()
        If jinst = Null Then
            jinst = New OrderItemsEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:OrderItemsEntity()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New OrderItemsEntity.jinit_OrderItemsEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "OrderItemsEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

