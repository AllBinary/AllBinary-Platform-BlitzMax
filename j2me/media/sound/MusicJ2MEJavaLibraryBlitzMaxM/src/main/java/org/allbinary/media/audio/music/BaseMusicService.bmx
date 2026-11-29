' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses

Type BaseMusicService Extends JObject

    Method jinit_BaseMusicService:BaseMusicService()
        Return Self
    End Method
End Type

Type BaseMusicService_S
    Global jinst:BaseMusicService_S

    Function jc:BaseMusicService_S()
        If jinst = Null Then
            jinst = New BaseMusicService_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

