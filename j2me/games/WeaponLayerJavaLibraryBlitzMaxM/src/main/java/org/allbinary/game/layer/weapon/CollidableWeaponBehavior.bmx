' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses CollidableDestroyableDamageableBehavior NullUtil CollisionHelper CollidableHelperFactory AllBinaryLayer CollidableCompositeLayer Exception CollidableInterfaceCompositeInterface DamageableInterface CollisionTypeFactory CollisionType

Type CollidableWeaponBehavior Extends CollidableDestroyableDamageableBehavior
    Field collided_CollidableWeaponBehavior:Int
    Field collisionHelper_t:CollisionHelper
    

    Method jinit_CollidableWeaponBehavior:CollidableWeaponBehavior(collidable:Int)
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
        Self.collided_CollidableWeaponBehavior = True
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
        Local ownerDamageableInterface:DamageableInterface = DamageableInterface(ownerLayer)
        Local damageableInterface_l:DamageableInterface = DamageableInterface(collidableInterfaceCompositeInterface_l)
        Self.damageUtil_t.process(ownerDamageableInterface, damageableInterface_l)
        Self.collided_CollidableWeaponBehavior = True
    End Method
    

    Method getCollisionTypeWith:CollisionType(layerInterface:AllBinaryLayer)
        Return CollisionTypeFactory_S.getInstance().COLLISION
    End Method
    

    Method isCollided:Int()
        Return Self.collided_CollidableWeaponBehavior
    End Method
    

    Method setCollided(collided:Int)
        Self.collided_CollidableWeaponBehavior = collided
    End Method
End Type

Type CollidableWeaponBehavior_S
    Global jinst:CollidableWeaponBehavior_S
    Field NULL_COLLIDABLE_WEAPON_BEHAVIOR:Object

    Function jc:CollidableWeaponBehavior_S()
        If jinst = Null Then
            jinst = New CollidableWeaponBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_COLLIDABLE_WEAPON_BEHAVIOR = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Function getNullInstance:CollidableWeaponBehavior()
        If CollidableWeaponBehavior_S.jc().NULL_COLLIDABLE_WEAPON_BEHAVIOR = NullUtil_S.getInstance().NULL_OBJECT Then
            CollidableWeaponBehavior_S.jc().NULL_COLLIDABLE_WEAPON_BEHAVIOR = New CollidableWeaponBehavior.jinit_CollidableWeaponBehavior(False)
        End If
        Return CollidableWeaponBehavior(CollidableWeaponBehavior_S.jc().NULL_COLLIDABLE_WEAPON_BEHAVIOR)
    End Function
End Type

