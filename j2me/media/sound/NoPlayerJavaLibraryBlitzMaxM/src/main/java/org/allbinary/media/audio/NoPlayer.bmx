' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses BasicPlayer StringUtil NullControl Control

Type NoPlayer Extends BasicPlayer
    

    Method jinit_NoPlayer:NoPlayer()
        Self.jinit_BasicPlayer()
        Return Self
    End Method
    

    Method close()
    End Method
    

    Method getContentType:String()
        Return StringUtil_S.getInstance().NULL_STRING
    End Method
    

    Method getControl:Control(controlType:String)
        Return New NullControl.jinit_NullControl()
    End Method
    

    Method getControls:Control[]()
        Return New Control[0]
    End Method
End Type

Type NoPlayer_S
    Global jinst:NoPlayer_S
    Field NO_PLAYER:NoPlayer

    Function jc:NoPlayer_S()
        If jinst = Null Then
            jinst = New NoPlayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NO_PLAYER = New NoPlayer.jinit_NoPlayer()
    End Method
End Type

