' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.inventory.order
' juses LogUtil OrderHistoryEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type OrderHistoryEntityFactory Extends JObject
    

    Method jinit_OrderHistoryEntityFactory:OrderHistoryEntityFactory()
        Return Self
    End Method
End Type

Type OrderHistoryEntityFactory_S
    Global jinst:OrderHistoryEntityFactory_S

    Function jc:OrderHistoryEntityFactory_S()
        If jinst = Null Then
            jinst = New OrderHistoryEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:OrderHistoryEntity()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New OrderHistoryEntity.jinit_OrderHistoryEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "OrderHistoryEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

