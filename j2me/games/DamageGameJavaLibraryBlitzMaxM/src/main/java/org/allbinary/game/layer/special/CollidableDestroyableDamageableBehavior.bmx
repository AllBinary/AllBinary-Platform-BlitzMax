' Generated Code Do Not Modify
' package org.allbinary.game.layer.special
' juses CollidableBaseBehavior DamageUtil CollidableCompositeLayer CollidableDestroyableDamageableLayer Exception ForcedLogUtil CollidableInterfaceCompositeInterface

Type CollidableDestroyableDamageableBehavior Extends CollidableBaseBehavior
    Field damageUtil_t:DamageUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CollidableDestroyableDamageableBehavior()
        Self.damageUtil_t = DamageUtil_S.getInstance()
    End Method
    

    Method jinit_CollidableDestroyableDamageableBehavior:CollidableDestroyableDamageableBehavior(collidable:Int)
        Self.jinit_CollidableBaseBehavior(collidable)
        Self.jfields_CollidableDestroyableDamageableBehavior()
        Return Self
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
        If Group(JR.agetO(ownerLayer.getGroupInterface(), 0)) <> Group(JR.agetO(collisionLayer.getGroupInterface(), 0)) Then
            Return Super.isCollision(ownerLayer, collisionLayer)
        End If
        Return False
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableCompositeLayer)
        Local ownerCollidableDestroyableDamageableLayer:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(ownerLayer)
        Local collidableDestroyableDamageableLayer_l:CollidableDestroyableDamageableLayer = CollidableDestroyableDamageableLayer(collidableInterfaceCompositeInterface_l)
        ownerCollidableDestroyableDamageableLayer.damage(collidableDestroyableDamageableLayer_l.getDamage(0), 0)
    End Method
    

    Method isCollisionInterface:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        ForcedLogUtil_S.log("No Longer Used", Self)
        Return False
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        ForcedLogUtil_S.log("No Longer Used", Self)
    End Method
End Type

Type CollidableDestroyableDamageableBehavior_S
    Global jinst:CollidableDestroyableDamageableBehavior_S

    Function jc:CollidableDestroyableDamageableBehavior_S()
        If jinst = Null Then
            jinst = New CollidableDestroyableDamageableBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

