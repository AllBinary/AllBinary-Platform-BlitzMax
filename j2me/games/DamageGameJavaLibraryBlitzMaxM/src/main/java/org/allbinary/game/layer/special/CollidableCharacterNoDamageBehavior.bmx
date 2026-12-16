' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses CollidableDestroyableDamageableBehavior CollisionTypeFactory CollisionType CollidableDestroyableDamageableLayer PickedUpLayerInterface CollidableCompositeLayer Exception ForcedLogUtil CollidableInterfaceCompositeInterface

Type CollidableCharacterNoDamageBehavior Extends CollidableDestroyableDamageableBehavior
    

    Method jinit_CollidableCharacterNoDamageBehavior:CollidableCharacterNoDamageBehavior(collidable:Int)
        Self.jinit_CollidableDestroyableDamageableBehavior(collidable)
        Return Self
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableCompositeLayer)
        Local collisionTypeFactory_l:CollisionTypeFactory = CollisionTypeFactory_S.getInstance()
        Local collisionType_l:CollisionType = CollisionType(collidableInterfaceCompositeInterface_l.getCollidableInferface().getCollisionTypeWith(ownerLayer))
        If collisionType_l = collisionTypeFactory_l.PICKUP Then
            Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(ownerLayer)
            collidableDestroyableDamageableLayer_l.getPickupBehavior().doPickupLayer(PickedUpLayerInterface(collidableInterfaceCompositeInterface_l))
        Else
        End If
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        ForcedLogUtil_S.log(Self.commonStrings_t.NOT_IMPLEMENTED, Self)
    End Method
End Type

Type CollidableCharacterNoDamageBehavior_S
    Global jinst:CollidableCharacterNoDamageBehavior_S

    Function jc:CollidableCharacterNoDamageBehavior_S()
        If jinst = Null Then
            jinst = New CollidableCharacterNoDamageBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

