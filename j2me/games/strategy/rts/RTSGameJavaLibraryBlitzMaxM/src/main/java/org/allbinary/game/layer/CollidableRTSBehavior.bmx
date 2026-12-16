' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses CollidableDestroyableDamageableBehavior CollisionTypeFactory CollisionType CollidableCompositeLayer Exception

Type CollidableRTSBehavior Extends CollidableDestroyableDamageableBehavior
    

    Method jinit_CollidableRTSBehavior:CollidableRTSBehavior(collidable:Int)
        Self.jinit_CollidableDestroyableDamageableBehavior(collidable)
        Return Self
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Local collisionTypeFactory_l:CollisionTypeFactory = CollisionTypeFactory(CollisionTypeFactory_S.getInstance())
        Local collisionType_l:CollisionType = CollisionType(collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer))
        If collisionType_l = collisionTypeFactory_l.PICKUP Then
        ElseIf collisionType_l = collisionTypeFactory_l.COLLISION Then
            Return Super.isCollision(ownerLayer, collidableInterfaceCompositeInterface)
        Else
            If (((collidableInterfaceCompositeInterface.getX2() <= ownerLayer.getXP()) Or (collidableInterfaceCompositeInterface.getY2() <= ownerLayer.getYP())) Or (collidableInterfaceCompositeInterface.getYP() >= ownerLayer.getY2())) Or (collidableInterfaceCompositeInterface.getXP() >= ownerLayer.getX2()) Then
                Return False
            Else
                Return True
            End If
        End If
        Return False
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface:CollidableCompositeLayer)
        Local collisionTypeFactory_l:CollisionTypeFactory = CollisionTypeFactory(CollisionTypeFactory_S.getInstance())
        Local collisionType_l:CollisionType = CollisionType(collidableInterfaceCompositeInterface.getCollidableInferface().getCollisionTypeWith(ownerLayer))
        If collisionType_l = collisionTypeFactory_l.PICKUP Then
        ElseIf collisionType_l = collisionTypeFactory_l.COLLISION Then
            Super.collide(ownerLayer, collidableInterfaceCompositeInterface)
        Else
            Self.collideNone(ownerLayer, collidableInterfaceCompositeInterface)
        End If
    End Method
    

    Method collideNone(ownerLayer:CollidableCompositeLayer, collidableInterface:CollidableCompositeLayer)
    End Method
End Type

Type CollidableRTSBehavior_S
    Global jinst:CollidableRTSBehavior_S

    Function jc:CollidableRTSBehavior_S()
        If jinst = Null Then
            jinst = New CollidableRTSBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

