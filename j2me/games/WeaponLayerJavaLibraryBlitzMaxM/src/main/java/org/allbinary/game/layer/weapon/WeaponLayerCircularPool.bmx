' Generated Code Do Not Modify
' package org.allbinary.game.layer.weapon
' juses AllBinaryLayerCircularPool WeaponLayer AllBinaryLayer WeaponProperties ScoreableInterface Exception

Type WeaponLayerCircularPool Extends AllBinaryLayerCircularPool
    

    Method jinit_WeaponLayerCircularPool:WeaponLayerCircularPool()
        Self.jinit_AllBinaryLayerCircularPool()
        Return Self
    End Method
    

    Method getInstanceWeaponLayer:WeaponLayer(sourceLayerInterface:AllBinaryLayer, x:Int, y:Int, z:Int, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreable:ScoreableInterface)
        Local weaponLayer_l:WeaponLayer = WeaponLayer(Super.getNextInstance())
        weaponLayer_l.initXYZ(x, y, z)
        weaponLayer_l.init(sourceLayerInterface, angle, otherAngle, weaponProperties_l, scoreable)
        Return weaponLayer_l
    End Method
End Type

Type WeaponLayerCircularPool_S
    Global jinst:WeaponLayerCircularPool_S

    Function jc:WeaponLayerCircularPool_S()
        If jinst = Null Then
            jinst = New WeaponLayerCircularPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

