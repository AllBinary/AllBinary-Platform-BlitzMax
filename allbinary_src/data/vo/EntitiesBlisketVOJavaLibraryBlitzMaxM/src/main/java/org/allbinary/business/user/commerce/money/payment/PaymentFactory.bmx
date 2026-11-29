' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment
' juses LogUtil Payment PaymentInterface CommonStrings LogConfigTypes LogConfigTypeFactory Exception ServletRequest

Type PaymentFactory Extends JObject
    

    Method jinit_PaymentFactory:PaymentFactory()
        Return Self
    End Method
End Type

Type PaymentFactory_S
    Global jinst:PaymentFactory_S

    Function jc:PaymentFactory_S()
        If jinst = Null Then
            jinst = New PaymentFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:PaymentInterface(request:ServletRequest)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            Return PaymentInterface(New Payment.jinit_Payment(request))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().FACTORYERROR) Then
                logUtil_l.put(commonStrings_l.EXCEPTION, "PaymentFactory", commonStrings_l.GET_INSTANCE, e)
            End If
            Return Null
        End Try
        Return Null
    End Function
End Type

