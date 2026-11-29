' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.gateway.transaction
' juses BasicArrayList

Interface TransactionResultInterface
    Method getValues:BasicArrayList()
    Method getResult:String()
    Method getPnRef:String()
    Method getRespMsg:String()
    Method getAvsAddr:String()
    Method getAvsZip:String()
    Method getOrigResult:String()
    Method getStatus:String()
    Method getFraudCode:String()
    Method getFraudMsg:String()
    Method getErrCode:String()
    Method getScore:String()
    Method getReason1:String()
    Method getReason2:String()
    Method getReason3:String()
    Method getException1:String()
    Method getException2:String()
    Method getException3:String()
    Method getException4:String()
    Method getException5:String()
    Method getException6:String()
    Method getException7:String()
End Interface

Type TransactionResultInterface_S
    Global jinst:TransactionResultInterface_S

    Function jc:TransactionResultInterface_S()
        If jinst = Null Then
            jinst = New TransactionResultInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

