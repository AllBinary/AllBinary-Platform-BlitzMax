' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Sound StringUtil NoPlayer

Type NoSound Extends Sound
    

    Method jinit_NoSound:NoSound()
        Self.jinit_Sound(StringUtil_S.getInstance().EMPTY_STRING)
        Self.setPlayerP(NoPlayer_S.jc().NO_PLAYER)
        Return Self
    End Method
End Type

Type NoSound_S
    Global jinst:NoSound_S
    Field instance:NoSound

    Function jc:NoSound_S()
        If jinst = Null Then
            jinst = New NoSound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoSound.jinit_NoSound()
    End Method
    

    Function getInstance:NoSound()
        Return NoSound_S.jc().instance
    End Function
End Type

