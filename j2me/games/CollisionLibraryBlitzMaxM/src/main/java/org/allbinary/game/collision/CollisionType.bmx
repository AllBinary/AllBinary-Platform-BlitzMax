' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses

Type CollisionType Extends JObject
    Field name_CollisionType:String
    

    Method jinit_CollisionType:CollisionType(name:String)
        Self.name_CollisionType = name
        Return Self
    End Method
    

    Method toString:String()
        Return Self.name_CollisionType
    End Method
End Type

Type CollisionType_S
    Global jinst:CollisionType_S

    Function jc:CollisionType_S()
        If jinst = Null Then
            jinst = New CollisionType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

