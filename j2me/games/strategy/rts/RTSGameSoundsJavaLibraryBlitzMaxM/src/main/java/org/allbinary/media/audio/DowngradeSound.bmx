' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type DowngradeSound Extends CompositeSound
    

    Method jinit_DowngradeSound:DowngradeSound()
        Self.jinit_CompositeSound("resource:/wav/downgrade.wav")
        Return Self
    End Method
End Type

Type DowngradeSound_S
    Global jinst:DowngradeSound_S
    Field soundInterface:Sound

    Function jc:DowngradeSound_S()
        If jinst = Null Then
            jinst = New DowngradeSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New DowngradeSound.jinit_DowngradeSound()
    End Method
    

    Function getInstance:Sound()
        Return DowngradeSound_S.jc().soundInterface
    End Function
End Type

