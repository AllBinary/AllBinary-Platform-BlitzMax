' Generated Code Do Not Modify
' package org.allbinary.graphics.form
' juses

Type FormType Extends JObject
    Field name:String
    

    Method jinit_FormType:FormType(name:String)
        Self.name = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name
    End Method
End Type

Type FormType_S
    Global jinst:FormType_S

    Function jc:FormType_S()
        If jinst = Null Then
            jinst = New FormType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

