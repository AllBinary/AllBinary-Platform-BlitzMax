' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses AllBinaryLayer

Type CollisionProcessor Extends JObject

    Method jinit_CollisionProcessor:CollisionProcessor()
        Return Self
    End Method
    

    Method isCollision:Int(myLayer:AllBinaryLayer, myLayer2:AllBinaryLayer)
        Return False
    End Method
End Type

Type CollisionProcessor_S
    Global jinst:CollisionProcessor_S

    Function jc:CollisionProcessor_S()
        If jinst = Null Then
            jinst = New CollisionProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

