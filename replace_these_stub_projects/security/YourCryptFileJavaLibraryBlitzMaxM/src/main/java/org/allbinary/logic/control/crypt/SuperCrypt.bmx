' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt
' juses

Type SuperCrypt Extends JObject
    

    Method jinit_SuperCrypt:SuperCrypt(key:Int)
        Return Self
    End Method
    

    Method encrypt:String(value:String)
        Return ""
    End Method
    

    Method decrypt:String(value:String)
        Return ""
    End Method
End Type

Type SuperCrypt_S
    Global jinst:SuperCrypt_S
    Field KEYMAX:Int

    Function jc:SuperCrypt_S()
        If jinst = Null Then
            jinst = New SuperCrypt_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.KEYMAX = 0
    End Method
End Type

