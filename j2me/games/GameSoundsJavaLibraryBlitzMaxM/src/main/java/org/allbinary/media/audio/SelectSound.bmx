' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses CompositeSound Sound

Type SelectSound Extends CompositeSound
    

    Method jinit_SelectSound:SelectSound()
        Self.jinit_CompositeSound("resource:/wav/select.wav")
        Return Self
    End Method
End Type

Type SelectSound_S
    Global jinst:SelectSound_S
    Field soundInterface:Sound

    Function jc:SelectSound_S()
        If jinst = Null Then
            jinst = New SelectSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.soundInterface = New SelectSound.jinit_SelectSound()
    End Method
    

    Function getInstance:Sound()
        Return SelectSound_S.jc().soundInterface
    End Function
End Type

