' Generated Code Do Not Modify
' package admin.tags
' juses TableTag PaymentTransactionResultHelperFactory

Type PaymentTransactionResultTag Extends TableTag
    

    Method jinit_PaymentTransactionResultTag:PaymentTransactionResultTag()
        Self.jinit_TableTag()
        Self.setTagHelperFactory(New PaymentTransactionResultHelperFactory.jinit_PaymentTransactionResultHelperFactory())
        Self.setTagRequestHelperFactory(New PaymentTransactionResultHelperFactory.jinit_PaymentTransactionResultHelperFactory())
        Return Self
    End Method
End Type

Type PaymentTransactionResultTag_S
    Global jinst:PaymentTransactionResultTag_S

    Function jc:PaymentTransactionResultTag_S()
        If jinst = Null Then
            jinst = New PaymentTransactionResultTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

