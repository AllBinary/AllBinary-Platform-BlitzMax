' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses CollidableDestroyableDamageableBehavior CollisionHelper CollidableHelperFactory AllBinaryLayer CollidableCompositeLayer Exception CollidableInterfaceCompositeInterface DamageableInterface CollisionTypeFactory CollisionType

Type CollidableDamageWeaponBehavior Extends CollidableDestroyableDamageableBehavior
    Field collided_CollidableDamageWeaponBehavior:Int
    Field collisionHelper_t:CollisionHelper
    

    Method jinit_CollidableDamageWeaponBehavior:CollidableDamageWeaponBehavior(collidable:Int)
        Self.jinit_CollidableDestroyableDamageableBehavior(collidable)
        Self.setCollided(False)
        Self.setCollidable(True)
        Self.collisionHelper_t = CollidableHelperFactory_S.getInstance()
        Return Self
    End Method
    

    Method init(sourceLayerInterface:AllBinaryLayer)
        Self.setCollided(False)
        Self.collisionHelper_t.setOwnerLayerInterface(sourceLayerInterface)
    End Method
    

    Method isCollision:Int(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
        If Self.collisionHelper_t.isCollidable(collisionLayer) Then
            If Group(JR.agetO(ownerLayer.getGroupInterface(), 0)) <> Group(JR.agetO(collisionLayer.getGroupInterface(), 0)) Then
                Return Super.isCollision(ownerLayer, collisionLayer)
            End If
        End If
        Return False
    End Method
    

    Method collide(ownerLayer:CollidableCompositeLayer, collisionLayer:CollidableCompositeLayer)
        Super.collide(ownerLayer, collisionLayer)
        Self.collided_CollidableDamageWeaponBehavior = True
    End Method
    

    Method isCollisionInterface:Int(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        If Self.collisionHelper_t.isCollidable(CollidableCompositeLayer(collidableInterfaceCompositeInterface_l)) Then
            Local layerInterface:AllBinaryLayer = AllBinaryLayer(collidableInterfaceCompositeInterface_l)
            If Group(JR.agetO(ownerLayer.getGroupInterface(), 0)) <> Group(JR.agetO(layerInterface.getGroupInterface(), 0)) Then
                If Self.layerCollisionUtil_t.isCollision(ownerLayer, layerInterface) Then
                    Return True
                End If
            End If
        End If
        Return False
    End Method
    

    Method collideInterface(ownerLayer:CollidableCompositeLayer, collidableInterfaceCompositeInterface_l:CollidableInterfaceCompositeInterface)
        Self.damageUtil_t.process(DamageableInterface(ownerLayer), DamageableInterface(collidableInterfaceCompositeInterface_l))
        Self.collided_CollidableDamageWeaponBehavior = True
    End Method
    

    Method getCollisionTypeWith:CollisionType(layerInterface:AllBinaryLayer)
        Return CollisionTypeFactory_S.getInstance().COLLISION
    End Method
    

    Method isCollided:Int()
        Return Self.collided_CollidableDamageWeaponBehavior
    End Method
    

    Method setCollided(collided:Int)
        Self.collided_CollidableDamageWeaponBehavior = collided
    End Method
End Type

Type CollidableDamageWeaponBehavior_S
    Global jinst:CollidableDamageWeaponBehavior_S

    Function jc:CollidableDamageWeaponBehavior_S()
        If jinst = Null Then
            jinst = New CollidableDamageWeaponBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

