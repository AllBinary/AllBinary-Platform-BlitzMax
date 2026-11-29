' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type GameYouWinSound Extends CompositeSound
    

    Method jinit_GameYouWinSound:GameYouWinSound()
        Self.jinit_CompositeSound("resource:/wav/youwin.wav")
        Return Self
    End Method
End Type

Type GameYouWinSound_S
    Global jinst:GameYouWinSound_S
    Field soundInterface:Sound

    Function jc:GameYouWinSound_S()
        If jinst = Null Then
            jinst = New GameYouWinSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New GameYouWinSound.jinit_GameYouWinSound()
    End Method
    

    Function getInstance:Sound()
        Return GameYouWinSound_S.jc().soundInterface
    End Function
End Type

