' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt.jcehelper
' juses

Type AbCrypt Extends JObject
    

    Method jinit_AbCrypt:AbCrypt(algorithm:String, key:String)
        Return Self
    End Method
    

    Method encrypt:Int[](array:Int[])
        Return Null
    End Method
    

    Method decrypt:Int[](array:Int[])
        Return Null
    End Method
    

    Method mutilate:Int[](array:Int[])
        Return Null
    End Method
End Type

Type AbCrypt_S
    Global jinst:AbCrypt_S

    Function jc:AbCrypt_S()
        If jinst = Null Then
            jinst = New AbCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

