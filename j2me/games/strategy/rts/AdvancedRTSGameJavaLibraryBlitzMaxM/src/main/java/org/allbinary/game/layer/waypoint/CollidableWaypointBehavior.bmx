' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses CollidableRTSBehavior CollidableCompositeLayer Exception CollidableInterfaceCompositeInterface

Type CollidableWaypointBehavior Extends CollidableRTSBehavior
    

    Method jinit_CollidableWaypointBehavior:CollidableWaypointBehavior(collidable:Int)
        Self.jinit_CollidableRTSBehavior(collidable)
        Return Self
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
        Return False
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
    End Method
    

    Method isCollisionInterface:Int(ownerLayer:CollidableCompositeLayer, collidableInterface:CollidableInterfaceCompositeInterface)
        Return False
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterface:CollidableInterfaceCompositeInterface)
    End Method
End Type

Type CollidableWaypointBehavior_S
    Global jinst:CollidableWaypointBehavior_S

    Function jc:CollidableWaypointBehavior_S()
        If jinst = Null Then
            jinst = New CollidableWaypointBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

