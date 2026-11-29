' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollisionType

Type CollisionTypeFactory Extends JObject
    Field NONE:CollisionType
    Field DAMAGE:CollisionType
    Field PICKUP:CollisionType
    Field COLLISION:CollisionType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollisionTypeFactory()
        Self.NONE = New CollisionType.jinit_CollisionType("None")
        Self.DAMAGE = New CollisionType.jinit_CollisionType("Damage")
        Self.PICKUP = New CollisionType.jinit_CollisionType("Pickup")
        Self.COLLISION = New CollisionType.jinit_CollisionType("Collision")
    End Method

    Method jinit_CollisionTypeFactory:CollisionTypeFactory()
        Self.jfields_CollisionTypeFactory()
        Return Self
    End Method
End Type

Type CollisionTypeFactory_S
    Global jinst:CollisionTypeFactory_S
    Field SINGLETON:CollisionTypeFactory

    Function jc:CollisionTypeFactory_S()
        If jinst = Null Then
            jinst = New CollisionTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New CollisionTypeFactory.jinit_CollisionTypeFactory()
    End Method
    

    Function getInstance:CollisionTypeFactory()
        Return CollisionTypeFactory_S.jc().SINGLETON
    End Function
End Type

