' Generated Code Do Not Modify
' package org.allbinary.init.crypt.jcehelper
' juses

Interface CryptInterface
    Method encrypt:Int[](array:Int[])
    Method decrypt:Int[](array:Int[])
End Interface

Type CryptInterface_S
    Global jinst:CryptInterface_S

    Function jc:CryptInterface_S()
        If jinst = Null Then
            jinst = New CryptInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

