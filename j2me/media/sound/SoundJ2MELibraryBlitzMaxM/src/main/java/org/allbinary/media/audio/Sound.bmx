' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses SoundInterface Runnable NoPlayer Player Exception CommonStrings PreLogUtil

Type Sound Extends JObject Implements SoundInterface, Runnable
    Field resource_Sound:String
    Field player_t:Player

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Sound()
        Self.player_t = NoPlayer_S.jc().NO_PLAYER
    End Method
    

    Method jinit_Sound:Sound(resource:String)
        Self.jfields_Sound()
        Self.resource_Sound = resource
        Return Self
    End Method
    

    Method getResource:String()
        Return Self.resource_Sound
    End Method
    

    Method getPlayerP:Player()
        Return Self.player_t
    End Method
    

    Method setPlayerP(player_l:Player)
        Self.player_t = player_l
    End Method
    

    Method init()
    End Method
    

    Method getDuration:Int()
        Return -1
    End Method
    

    Method run()
        Try
            Self.player_t.start()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN)
        End Try
    End Method
End Type

Type Sound_S
    Global jinst:Sound_S

    Function jc:Sound_S()
        If jinst = Null Then
            jinst = New Sound_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

