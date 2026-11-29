' Generated Code Do Not Modify
' package org.allbinary.logic.control.crypt.jcehelper
' juses KeySpec

Type KeySpecFactory Extends JObject
    

    Method jinit_KeySpecFactory:KeySpecFactory()
        Return Self
    End Method
End Type

Type KeySpecFactory_S
    Global jinst:KeySpecFactory_S
    Field DES:String
    Field DESEDE:String

    Function jc:KeySpecFactory_S()
        If jinst = Null Then
            jinst = New KeySpecFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DES = "DES"
        Self.DESEDE = "DESede"
    End Method
    

    Function getInstance:KeySpec(algorithm:String, keyData:Int[])
        Return Null
    End Function
End Type

