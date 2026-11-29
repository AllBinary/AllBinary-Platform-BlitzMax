' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.money.payment.types
' juses

Type AuthorizationType Extends JObject
    Field name_AuthorizationType:String
    

    Method jinit_AuthorizationType:AuthorizationType(name:String)
        Self.name_AuthorizationType = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_AuthorizationType
    End Method
End Type

Type AuthorizationType_S
    Global jinst:AuthorizationType_S

    Function jc:AuthorizationType_S()
        If jinst = Null Then
            jinst = New AuthorizationType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

