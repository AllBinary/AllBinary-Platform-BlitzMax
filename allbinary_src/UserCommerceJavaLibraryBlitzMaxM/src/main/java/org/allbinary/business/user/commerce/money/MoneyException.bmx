' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money
' juses Exception

Type MoneyException Extends Exception
    

    Method jinit_MoneyException:MoneyException()
        Self.jinit_Exception()
        Return Self
    End Method
End Type

Type MoneyException_S
    Global jinst:MoneyException_S

    Function jc:MoneyException_S()
        If jinst = Null Then
            jinst = New MoneyException_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

