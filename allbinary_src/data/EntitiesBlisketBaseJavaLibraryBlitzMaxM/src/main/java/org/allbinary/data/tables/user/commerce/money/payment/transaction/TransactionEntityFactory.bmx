' Generated Code Do Not Modify
' package org.allbinary.data.tables.user.commerce.money.payment.transaction
' juses LogUtil TransactionEntity CommonStrings LogConfigTypes LogConfigTypeFactory Exception

Type TransactionEntityFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransactionEntityFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransactionEntityFactory:TransactionEntityFactory()
        Self.jfields_TransactionEntityFactory()
        Return Self
    End Method
    

    Method getTransactionEntityInstance:TransactionEntity()
        Try
            Return New TransactionEntity.jinit_TransactionEntity()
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

Type TransactionEntityFactory_S
    Global jinst:TransactionEntityFactory_S
    Field instance:TransactionEntityFactory

    Function jc:TransactionEntityFactory_S()
        If jinst = Null Then
            jinst = New TransactionEntityFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransactionEntityFactory.jinit_TransactionEntityFactory()
    End Method
    

    Function getInstance:TransactionEntityFactory()
        Return TransactionEntityFactory_S.jc().instance
    End Function
End Type

