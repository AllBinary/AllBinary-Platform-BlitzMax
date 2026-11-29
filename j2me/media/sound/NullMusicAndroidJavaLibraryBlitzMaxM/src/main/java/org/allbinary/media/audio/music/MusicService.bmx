' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses BaseMusicService

Type MusicService Extends BaseMusicService

    Method jinit_MusicService:MusicService()
        Self.jinit_BaseMusicService()
        Return Self
    End Method
End Type

Type MusicService_S
    Global jinst:MusicService_S

    Function jc:MusicService_S()
        If jinst = Null Then
            jinst = New MusicService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

