' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses

Type TenderType Extends JObject
    Field name_TenderType:String
    

    Method jinit_TenderType:TenderType(name:String)
        Self.name_TenderType = name
        Return Self
    End Method
    

    Method isEqual:Int(tenderType_l:TenderType)
        If (Self.toString()).Compare(tenderType_l.toString()) = 0 Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method toString:String()
        Return Self.name_TenderType
    End Method
End Type

Type TenderType_S
    Global jinst:TenderType_S

    Function jc:TenderType_S()
        If jinst = Null Then
            jinst = New TenderType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

