' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses NamedInterface CollidableCompositeLayer Exception CollisionType AllBinaryLayer

Interface CollidableInterface Extends NamedInterface
    Method isCollidable:Int(ownerLayer:CollidableCompositeLayer)
    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
    Method collide(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
    Method getCollisionTypeWith:CollisionType(layerInterface:AllBinaryLayer)
End Interface

Type CollidableInterface_S
    Global jinst:CollidableInterface_S

    Function jc:CollidableInterface_S()
        If jinst = Null Then
            jinst = New CollidableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

