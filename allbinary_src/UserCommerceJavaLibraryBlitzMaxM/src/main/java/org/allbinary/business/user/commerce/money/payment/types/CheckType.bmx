' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses

Type CheckType Extends JObject
    Field types_CheckType:String[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CheckType()
        Self.types_CheckType = [String("Check"), String("Money Order"), String("Cashiers Check")]
    End Method
    

    Method jinit_CheckType:CheckType()
        Self.jfields_CheckType()
        Return Self
    End Method
End Type

Type CheckType_S
    Global jinst:CheckType_S

    Function jc:CheckType_S()
        If jinst = Null Then
            jinst = New CheckType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

