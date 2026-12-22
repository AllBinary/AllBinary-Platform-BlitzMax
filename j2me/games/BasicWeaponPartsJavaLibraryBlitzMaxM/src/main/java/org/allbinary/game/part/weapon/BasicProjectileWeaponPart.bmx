' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses BasicWeaponPart AllBinaryLayer WeaponProperties NoScoreable RelativeRelationship Animation WeaponLayerCircularPool ScoreableInterface WeaponLayer AllBinaryLayerManager Exception

Type BasicProjectileWeaponPart Extends BasicWeaponPart
    Field weaponLayerCircularStaticPool_BasicProjectileWeaponPart:WeaponLayerCircularPool
    

    Method jinit_BasicProjectileWeaponPart:BasicProjectileWeaponPart(animationInterface:Animation, sourceLayerInterface:AllBinaryLayer, weaponLayerCircularStaticPool:WeaponLayerCircularPool, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.jinit_BasicWeaponPart(animationInterface, sourceLayerInterface, weaponProperties_l, scoreableInterface_l, relativeRelationship_l)
        Self.weaponLayerCircularStaticPool_BasicProjectileWeaponPart = weaponLayerCircularStaticPool
        Return Self
    End Method
    

    Method processScore(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface)
        Local jhaN73644:AllBinaryLayer = Self.getOwnerLayerInterface(); Local jhaN73655:Int = Self.relativeRelationship_t.getX(); Local jhaN73674:Int = Self.relativeRelationship_t.getY(); Local weaponLayer_l:WeaponLayer = Self.weaponLayerCircularStaticPool_BasicProjectileWeaponPart.getInstanceWeaponLayer(jhaN73644, jhaN73655, jhaN73674, Self.relativeRelationship_t.getZ(), angle, otherAngle, weaponProperties_l, scoreableInterface_l)
        allbinaryLayerManager_l.append(weaponLayer_l)
    End Method
End Type

Type BasicProjectileWeaponPart_S
    Global jinst:BasicProjectileWeaponPart_S

    Function jc:BasicProjectileWeaponPart_S()
        If jinst = Null Then
            jinst = New BasicProjectileWeaponPart_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createBasicProjectileWeaponPart:BasicProjectileWeaponPart(animationInterface:Animation, weaponLayerCircularStaticPool:WeaponLayerCircularPool)
        Return New BasicProjectileWeaponPart.jinit_BasicProjectileWeaponPart(animationInterface, AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER, weaponLayerCircularStaticPool, WeaponProperties_S.jc().NULL_WEAPON_PROPERTIES, NoScoreable_S.getInstance(), RelativeRelationship_S.jc().NULL_RELATIVE_RELATIONSHIP)
    End Function
End Type

