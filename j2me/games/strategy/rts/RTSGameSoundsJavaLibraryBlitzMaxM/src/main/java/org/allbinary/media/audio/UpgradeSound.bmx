' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type UpgradeSound Extends CompositeSound
    

    Method jinit_UpgradeSound:UpgradeSound()
        Self.jinit_CompositeSound("resource:/wav/upgrade.wav")
        Return Self
    End Method
End Type

Type UpgradeSound_S
    Global jinst:UpgradeSound_S
    Field soundInterface:Sound

    Function jc:UpgradeSound_S()
        If jinst = Null Then
            jinst = New UpgradeSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New UpgradeSound.jinit_UpgradeSound()
    End Method
    

    Function getInstance:Sound()
        Return UpgradeSound_S.jc().soundInterface
    End Function
End Type

