' Generated Code Do Not Modify
' package org.allbinary.logic.control.validate
' juses

Type ValidatorFactory Extends JObject
    

    Method jinit_ValidatorFactory:ValidatorFactory()
        Return Self
    End Method
End Type

Type ValidatorFactory_S
    Global jinst:ValidatorFactory_S

    Function jc:ValidatorFactory_S()
        If jinst = Null Then
            jinst = New ValidatorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

