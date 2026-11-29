' Generated Code Do Not Modify
' package org.allbinary.game.part.weapon
' juses BasicWeaponPart Exception

Interface BasicWeaponPartFactoryInterface
    Method getInstance:BasicWeaponPart()
End Interface

Type BasicWeaponPartFactoryInterface_S
    Global jinst:BasicWeaponPartFactoryInterface_S

    Function jc:BasicWeaponPartFactoryInterface_S()
        If jinst = Null Then
            jinst = New BasicWeaponPartFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

