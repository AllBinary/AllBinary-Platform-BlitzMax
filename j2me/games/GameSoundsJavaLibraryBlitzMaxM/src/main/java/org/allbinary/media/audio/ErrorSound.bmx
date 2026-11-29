' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type ErrorSound Extends CompositeSound
    

    Method jinit_ErrorSound:ErrorSound()
        Self.jinit_CompositeSound("resource:/wav/error.wav")
        Return Self
    End Method
End Type

Type ErrorSound_S
    Global jinst:ErrorSound_S
    Field soundInterface:Sound

    Function jc:ErrorSound_S()
        If jinst = Null Then
            jinst = New ErrorSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New ErrorSound.jinit_ErrorSound()
    End Method
    

    Function getInstance:Sound()
        Return ErrorSound_S.jc().soundInterface
    End Function
End Type

