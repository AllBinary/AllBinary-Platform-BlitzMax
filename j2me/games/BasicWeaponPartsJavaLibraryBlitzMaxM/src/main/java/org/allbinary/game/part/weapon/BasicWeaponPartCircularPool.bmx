' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses BasicWeaponPart BasicWeaponPartFactoryInterface Exception AllBinaryLayer WeaponProperties ScoreableInterface RelativeRelationship

Type BasicWeaponPartCircularPool Extends JObject
    Field basicWeaponPart_BasicWeaponPartCircularPool_t:BasicWeaponPart

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWeaponPartCircularPool()
        Self.basicWeaponPart_BasicWeaponPartCircularPool_t = BasicWeaponPart_S.jc().NULL_BASIC_WEAPON_PART
    End Method

    Method jinit_BasicWeaponPartCircularPool:BasicWeaponPartCircularPool()
        Self.jfields_BasicWeaponPartCircularPool()
        Return Self
    End Method
    

    Method init(basicWeaponPartFactoryInterface_l:BasicWeaponPartFactoryInterface)
        Self.basicWeaponPart_BasicWeaponPartCircularPool_t = basicWeaponPartFactoryInterface_l.getInstance()
    End Method
    

    Method getInstance:BasicWeaponPart(sourceLayerInterface:AllBinaryLayer, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface, relativeRelationship_l:RelativeRelationship)
        Self.basicWeaponPart_BasicWeaponPartCircularPool_t.init(sourceLayerInterface, weaponProperties_l, scoreableInterface_l, relativeRelationship_l)
        Return Self.basicWeaponPart_BasicWeaponPartCircularPool_t
    End Method
End Type

Type BasicWeaponPartCircularPool_S
    Global jinst:BasicWeaponPartCircularPool_S
    Field NULL_BASIC_WEAPON_PART_CIRCULAR_POOL:BasicWeaponPartCircularPool

    Function jc:BasicWeaponPartCircularPool_S()
        If jinst = Null Then
            jinst = New BasicWeaponPartCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL = New BasicWeaponPartCircularPool.jinit_BasicWeaponPartCircularPool()
    End Method
End Type

