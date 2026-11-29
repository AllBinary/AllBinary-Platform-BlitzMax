' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses

Type MusicStrings Extends JObject
    Field SONG_EXTRA:String
    Field LEFT_VOLUME:String
    Field RIGHT_VOLUME:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MusicStrings()
        Self.SONG_EXTRA = "SONG"
        Self.LEFT_VOLUME = "LEFT_VOLUME"
        Self.RIGHT_VOLUME = "RIGHT_VOLUME"
    End Method

    Method jinit_MusicStrings:MusicStrings()
        Self.jfields_MusicStrings()
        Return Self
    End Method
End Type

Type MusicStrings_S
    Global jinst:MusicStrings_S
    Field instance:MusicStrings

    Function jc:MusicStrings_S()
        If jinst = Null Then
            jinst = New MusicStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MusicStrings.jinit_MusicStrings()
    End Method
    

    Function getInstance:MusicStrings()
        Return MusicStrings_S.jc().instance
    End Function
End Type

