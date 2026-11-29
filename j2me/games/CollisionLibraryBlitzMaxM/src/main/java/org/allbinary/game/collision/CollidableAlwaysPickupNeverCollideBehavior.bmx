' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses CollidableNeverCollideBehavior CollisionTypeFactory CollisionType AllBinaryLayer

Type CollidableAlwaysPickupNeverCollideBehavior Extends CollidableNeverCollideBehavior
    

    Method jinit_CollidableAlwaysPickupNeverCollideBehavior:CollidableAlwaysPickupNeverCollideBehavior()
        Self.jinit_CollidableNeverCollideBehavior(True)
        Return Self
    End Method
    

    Method getCollisionTypeWith:CollisionType(layerInterface:AllBinaryLayer)
        Return CollisionTypeFactory_S.getInstance().PICKUP
    End Method
End Type

Type CollidableAlwaysPickupNeverCollideBehavior_S
    Global jinst:CollidableAlwaysPickupNeverCollideBehavior_S

    Function jc:CollidableAlwaysPickupNeverCollideBehavior_S()
        If jinst = Null Then
            jinst = New CollidableAlwaysPickupNeverCollideBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

