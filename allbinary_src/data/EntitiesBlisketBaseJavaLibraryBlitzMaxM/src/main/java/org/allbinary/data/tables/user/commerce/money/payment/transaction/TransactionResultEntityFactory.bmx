' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses LogUtil TransactionResultEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type TransactionResultEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionResultEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransactionResultEntityFactory:TransactionResultEntityFactory()
        Self.jfields_TransactionResultEntityFactory()
        Return Self
    End Method
    

    Method getTransactionResultEntityInstance:TransactionResultEntity()
        Try
            Return New TransactionResultEntity.jinit_TransactionResultEntity()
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

Type TransactionResultEntityFactory_S
    Global jinst:TransactionResultEntityFactory_S
    Field instance:TransactionResultEntityFactory

    Function jc:TransactionResultEntityFactory_S()
        If jinst = Null Then
            jinst = New TransactionResultEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransactionResultEntityFactory.jinit_TransactionResultEntityFactory()
    End Method
    

    Function getInstance:TransactionResultEntityFactory()
        Return TransactionResultEntityFactory_S.jc().instance
    End Function
End Type

