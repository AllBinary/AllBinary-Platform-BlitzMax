' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses BasicWeaponPart AllBinaryLayer WeaponProperties NoScoreable RelativeRelationship Animation WeaponLayerCircularPool ScoreableInterface NoDecimalTrigTable WeaponLayer AllBinaryLayerManager Exception

Type StraightMultiProjectileWeaponPart Extends BasicWeaponPart
    Field weaponLayerCircularStaticPool_StraightMultiProjectileWeaponPart:WeaponLayerCircularPool
    Field total_StraightMultiProjectileWeaponPart:Int
    Field noDecimalTrigTable_StraightMultiProjectileWeaponPart_t:NoDecimalTrigTable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StraightMultiProjectileWeaponPart()
        Self.noDecimalTrigTable_StraightMultiProjectileWeaponPart_t = NoDecimalTrigTable_S.getInstance()
    End Method
    

    Method jinit_StraightMultiProjectileWeaponPart:StraightMultiProjectileWeaponPart(animationInterface:Animation, sourceLayerInterface:AllBinaryLayer, weaponLayerCircularStaticPool:WeaponLayerCircularPool, total:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.jinit_BasicWeaponPart(animationInterface, sourceLayerInterface, weaponProperties_l, scoreableInterface_l, relativeRelationship_l)
        Self.jfields_StraightMultiProjectileWeaponPart()
        Self.total_StraightMultiProjectileWeaponPart = total
        Self.weaponLayerCircularStaticPool_StraightMultiProjectileWeaponPart = weaponLayerCircularStaticPool
        Return Self
    End Method
    

    Method processScore(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface)
        Local sourceLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local reducedWidth:Int = ((sourceLayerInterface.getWidth() * 8) / 10)
        Local halfWidth:Int = (reducedWidth Sar 1)
        Local x:Int = Self.relativeRelationship_t.getX()
        Local y:Int = Self.relativeRelationship_t.getY()
        Local sine:Long = 0:Long
        Local beamX:Int = 0
        Local cosine:Long = 0:Long
        Local beamY:Int = 0
        Local weaponLayer_l:WeaponLayer
        Local increment:Int = reducedWidth / JR.nzI((Self.total_StraightMultiProjectileWeaponPart - 1))
        Local next_:Int = -halfWidth
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.total_StraightMultiProjectileWeaponPart
            sine = (Long(next_) * Self.noDecimalTrigTable_StraightMultiProjectileWeaponPart_t.sin(angle))
            beamX = Int((sine / JR.nzL(Long(Self.noDecimalTrigTable_StraightMultiProjectileWeaponPart_t.SCALE))))
            cosine = (Long(next_) * Self.noDecimalTrigTable_StraightMultiProjectileWeaponPart_t.cos(angle))
            beamY = -Int((cosine / JR.nzL(Long(Self.noDecimalTrigTable_StraightMultiProjectileWeaponPart_t.SCALE))))
            weaponLayer_l = Self.weaponLayerCircularStaticPool_StraightMultiProjectileWeaponPart.getInstanceWeaponLayer(sourceLayerInterface, x + beamX, y + beamY, 0, angle, otherAngle, weaponProperties_l, scoreableInterface_l)
            allbinaryLayerManager_l.append(weaponLayer_l)
            next_ :+ increment
                index :+ 1
            Wend
        End If
    End Method
End Type

Type StraightMultiProjectileWeaponPart_S
    Global jinst:StraightMultiProjectileWeaponPart_S

    Function jc:StraightMultiProjectileWeaponPart_S()
        If jinst = Null Then
            jinst = New StraightMultiProjectileWeaponPart_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createStraightMultiProjectileWeaponPart:StraightMultiProjectileWeaponPart(animationInterface:Animation, weaponLayerCircularStaticPool:WeaponLayerCircularPool)
        Return New StraightMultiProjectileWeaponPart.jinit_StraightMultiProjectileWeaponPart(animationInterface, AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER, weaponLayerCircularStaticPool, 2, WeaponProperties_S.jc().NULL_WEAPON_PROPERTIES, NoScoreable_S.getInstance(), RelativeRelationship_S.jc().NULL_RELATIVE_RELATIONSHIP)
    End Function
End Type

