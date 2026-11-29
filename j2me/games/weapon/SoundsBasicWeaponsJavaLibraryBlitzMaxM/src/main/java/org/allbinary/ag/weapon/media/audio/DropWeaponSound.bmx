' Generated Code Do Not Modify
' package org.allbinary.ag.weapon.media.audio
' juses CompositeSound Sound

Type DropWeaponSound Extends CompositeSound
    

    Method jinit_DropWeaponSound:DropWeaponSound()
        Self.jinit_CompositeSound("resource:/wav/mine.wav")
        Return Self
    End Method
End Type

Type DropWeaponSound_S
    Global jinst:DropWeaponSound_S
    Field soundInterface:Sound

    Function jc:DropWeaponSound_S()
        If jinst = Null Then
            jinst = New DropWeaponSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New DropWeaponSound.jinit_DropWeaponSound()
    End Method
    

    Function getInstance:Sound()
        Return DropWeaponSound_S.jc().soundInterface
    End Function
End Type

