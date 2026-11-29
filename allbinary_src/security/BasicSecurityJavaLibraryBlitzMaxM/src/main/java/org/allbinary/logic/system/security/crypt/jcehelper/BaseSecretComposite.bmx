' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.crypt.jcehelper
' juses NullUtil Exception

Type BaseSecretComposite Extends JObject

    Method jinit_BaseSecretComposite:BaseSecretComposite()
        Return Self
    End Method
    

    Method encrypt:Int[](array:Int[])
        Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
    End Method
    

    Method decrypt:Int[](array:Int[])
        Return NullUtil_S.getInstance().NULL_BYTE_ARRAY
    End Method
End Type

Type BaseSecretComposite_S
    Global jinst:BaseSecretComposite_S
    Field NULL_SECRET_COMPOSITE:BaseSecretComposite

    Function jc:BaseSecretComposite_S()
        If jinst = Null Then
            jinst = New BaseSecretComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_SECRET_COMPOSITE = New BaseSecretComposite.jinit_BaseSecretComposite()
    End Method
End Type

