' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableBaseBehavior CollidableCompositeLayer Exception CollidableInterfaceCompositeInterface

Type CollidableNeverCollideBehavior Extends CollidableBaseBehavior
    

    Method jinit_CollidableNeverCollideBehavior:CollidableNeverCollideBehavior(isCollidable:Int)
        Self.jinit_CollidableBaseBehavior(isCollidable)
        Return Self
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, allbinaryCollidableLayer:CollidableCompositeLayer)
        Return False
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, allbinaryCollidableLayer:CollidableCompositeLayer)
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
    End Method
    

    Method isCollisionInterface:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        Return False
    End Method
End Type

Type CollidableNeverCollideBehavior_S
    Global jinst:CollidableNeverCollideBehavior_S

    Function jc:CollidableNeverCollideBehavior_S()
        If jinst = Null Then
            jinst = New CollidableNeverCollideBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

