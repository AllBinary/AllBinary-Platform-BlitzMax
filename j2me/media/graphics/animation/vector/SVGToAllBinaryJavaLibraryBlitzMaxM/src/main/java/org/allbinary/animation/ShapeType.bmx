' Generated Code Do Not Modify
' package org.allbinary.animation
' juses

Type ShapeType Extends JObject
    Field name_ShapeType:String
    

    Method jinit_ShapeType:ShapeType(name:String)
        Self.name_ShapeType = name
        Return Self
    End Method
    

    Method getName:String()
        Return Self.name_ShapeType
    End Method
End Type

Type ShapeType_S
    Global jinst:ShapeType_S

    Function jc:ShapeType_S()
        If jinst = Null Then
            jinst = New ShapeType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

