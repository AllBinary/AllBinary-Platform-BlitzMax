' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type GameYouLoseSound Extends CompositeSound
    

    Method jinit_GameYouLoseSound:GameYouLoseSound()
        Self.jinit_CompositeSound("resource:/wav/youlose.wav")
        Return Self
    End Method
End Type

Type GameYouLoseSound_S
    Global jinst:GameYouLoseSound_S
    Field soundInterface:Sound

    Function jc:GameYouLoseSound_S()
        If jinst = Null Then
            jinst = New GameYouLoseSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New GameYouLoseSound.jinit_GameYouLoseSound()
    End Method
    

    Function getInstance:Sound()
        Return GameYouLoseSound_S.jc().soundInterface
    End Function
End Type

