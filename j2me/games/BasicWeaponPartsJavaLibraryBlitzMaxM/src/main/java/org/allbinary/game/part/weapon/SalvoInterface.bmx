' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses AllBinaryLayerManager Exception WeaponProperties ScoreableInterface

Interface SalvoInterface
    Method process(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int)
    Method processScore(allbinaryLayerManager_l:AllBinaryLayerManager, angle:Int, otherAngle:Int, weaponProperties_l:WeaponProperties, scoreableInterface_l:ScoreableInterface)
End Interface

Type SalvoInterface_S
    Global jinst:SalvoInterface_S

    Function jc:SalvoInterface_S()
        If jinst = Null Then
            jinst = New SalvoInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

