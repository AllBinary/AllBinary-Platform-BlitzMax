' Generated Code Do Not Modify
' package admin.tags
' juses TableTag PaymentTransactionHelperFactory

Type PaymentTransactionTag Extends TableTag
    

    Method jinit_PaymentTransactionTag:PaymentTransactionTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New PaymentTransactionHelperFactory.jinit_PaymentTransactionHelperFactory())
        Self.setTagRequestHelperFactory(New PaymentTransactionHelperFactory.jinit_PaymentTransactionHelperFactory())
        Return Self
    End Method
End Type

Type PaymentTransactionTag_S
    Global jinst:PaymentTransactionTag_S

    Function jc:PaymentTransactionTag_S()
        If jinst = Null Then
            jinst = New PaymentTransactionTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

