' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.gateway
' juses LogUtil PaymentGatewayEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type PaymentGatewayEntityFactory Extends JObject
    

    Method jinit_PaymentGatewayEntityFactory:PaymentGatewayEntityFactory()
        Return Self
    End Method
End Type

Type PaymentGatewayEntityFactory_S
    Global jinst:PaymentGatewayEntityFactory_S

    Function jc:PaymentGatewayEntityFactory_S()
        If jinst = Null Then
            jinst = New PaymentGatewayEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:PaymentGatewayEntity()
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return New PaymentGatewayEntity.jinit_PaymentGatewayEntity()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().ENTITYFACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "PaymentGatewayEntityFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Throw e
        End Try
        Return Null
    End Function
End Type

