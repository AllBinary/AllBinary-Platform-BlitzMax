' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type GameBeginSound Extends CompositeSound
    

    Method jinit_GameBeginSound:GameBeginSound()
        Self.jinit_CompositeSound("resource:/wav/begin.wav")
        Return Self
    End Method
End Type

Type GameBeginSound_S
    Global jinst:GameBeginSound_S
    Field soundInterface:Sound

    Function jc:GameBeginSound_S()
        If jinst = Null Then
            jinst = New GameBeginSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New GameBeginSound.jinit_GameBeginSound()
    End Method
    

    Function getInstance:Sound()
        Return GameBeginSound_S.jc().soundInterface
    End Function
End Type

