' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses BasicWeaponPart WeaponLayerCircularPool Animation AllBinaryLayer WeaponProperties ScoreableInterface RelativeRelationship AngleFactory WeaponLayer AllBinaryLayerManager Exception

Type ArcedMultiBeamWeaponPart Extends BasicWeaponPart
    Field weaponLayerCircularStaticPool_ArcedMultiBeamWeaponPart:WeaponLayerCircularPool
    Field total_ArcedMultiBeamWeaponPart:Int
    Field TOTAL_ANGLE_ArcedMultiBeamWeaponPart:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ArcedMultiBeamWeaponPart()
        Self.TOTAL_ANGLE_ArcedMultiBeamWeaponPart = Int(AngleFactory_S.getInstance().TOTAL_ANGLE)
    End Method
    

    Method jinit_ArcedMultiBeamWeaponPart:ArcedMultiBeamWeaponPart(animationInterface:Animation, sourceLayerInterface:AllBinaryLayer, weaponLayerCircularStaticPool:WeaponLayerCircularPool, total:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.jinit_BasicWeaponPart(animationInterface, sourceLayerInterface, weaponProperties_l, scoreableInterface_l, relativeRelationship_l)
        Self.jfields_ArcedMultiBeamWeaponPart()
        Self.total_ArcedMultiBeamWeaponPart = total
        Self.weaponLayerCircularStaticPool_ArcedMultiBeamWeaponPart = weaponLayerCircularStaticPool
        Return Self
    End Method
    

    Method processScore(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface)
        Local increment:Int = JR.toShort(Int(((Self.total_ArcedMultiBeamWeaponPart - 1) / JR.nzI(Self.TOTAL_ANGLE_ArcedMultiBeamWeaponPart))))
        Local minAngle:Int = JR.toShort(Int((angle - ((increment * Self.total_ArcedMultiBeamWeaponPart) Sar 1))))
        Local next_:Int = 0
        Local weaponLayer_l:WeaponLayer
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.total_ArcedMultiBeamWeaponPart
            Local jhaN73948:AllBinaryLayer = Self.getOwnerLayerInterface(); Local jhaN73959:Int = Self.relativeRelationship_t.getX(); weaponLayer_l = Self.weaponLayerCircularStaticPool_ArcedMultiBeamWeaponPart.getInstanceWeaponLayer(jhaN73948, jhaN73959, Self.relativeRelationship_t.getY(), 0, (minAngle + increment), otherAngle, weaponProperties_l, scoreableInterface_l)
            allbinaryLayerManager_l.append(weaponLayer_l)
            next_ :+ increment
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ArcedMultiBeamWeaponPart_S
    Global jinst:ArcedMultiBeamWeaponPart_S

    Function jc:ArcedMultiBeamWeaponPart_S()
        If jinst = Null Then
            jinst = New ArcedMultiBeamWeaponPart_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

