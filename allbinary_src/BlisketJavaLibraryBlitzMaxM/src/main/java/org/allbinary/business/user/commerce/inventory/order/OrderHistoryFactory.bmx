' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.inventory.order
' juses LogUtil OrderHistoryEntity OrderHistory CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type OrderHistoryFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_OrderHistoryFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_OrderHistoryFactory:OrderHistoryFactory()
        Self.jfields_OrderHistoryFactory()
        Return Self
    End Method
End Type

Type OrderHistoryFactory_S
    Global jinst:OrderHistoryFactory_S

    Function jc:OrderHistoryFactory_S()
        If jinst = Null Then
            jinst = New OrderHistoryFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:OrderHistory(id:String)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Local orderHistoryEntityInterface:OrderHistoryEntity = New OrderHistoryEntity.jinit_OrderHistoryEntity()
            Return OrderHistory(orderHistoryEntityInterface.getOrder(id))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "OrderHistoryFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

