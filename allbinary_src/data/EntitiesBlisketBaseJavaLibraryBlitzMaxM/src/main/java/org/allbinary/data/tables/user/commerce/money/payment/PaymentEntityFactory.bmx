' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment
' juses LogUtil PaymentEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type PaymentEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PaymentEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PaymentEntityFactory:PaymentEntityFactory()
        Self.jfields_PaymentEntityFactory()
        Return Self
    End Method
    

    Method getPaymentEntityInstance:PaymentEntity()
        Try
            Return New PaymentEntity.jinit_PaymentEntity()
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

Type PaymentEntityFactory_S
    Global jinst:PaymentEntityFactory_S
    Field instance:PaymentEntityFactory

    Function jc:PaymentEntityFactory_S()
        If jinst = Null Then
            jinst = New PaymentEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PaymentEntityFactory.jinit_PaymentEntityFactory()
    End Method
    

    Function getInstance:PaymentEntityFactory()
        Return PaymentEntityFactory_S.jc().instance
    End Function
End Type

