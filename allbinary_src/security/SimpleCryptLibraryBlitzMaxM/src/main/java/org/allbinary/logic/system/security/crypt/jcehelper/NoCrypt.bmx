' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses CryptInterface

Type NoCrypt Extends JObject Implements CryptInterface

    Method jinit_NoCrypt:NoCrypt()
        Return Self
    End Method
    

    Method encrypt:Int[](array:Int[])
        Return array
    End Method
    

    Method decrypt:Int[](array:Int[])
        Return array
    End Method
End Type

Type NoCrypt_S
    Global jinst:NoCrypt_S

    Function jc:NoCrypt_S()
        If jinst = Null Then
            jinst = New NoCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

