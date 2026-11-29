' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses MusicManager MusicService BasicArrayList

Type MusicManagerFactory Extends JObject

    Method jinit_MusicManagerFactory:MusicManagerFactory()
        Return Self
    End Method
End Type

Type MusicManagerFactory_S
    Global jinst:MusicManagerFactory_S

    Function jc:MusicManagerFactory_S()
        If jinst = Null Then
            jinst = New MusicManagerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createMusicManager:MusicManager(soundList:BasicArrayList)
        Return New MusicManager.jinit_MusicManager("MusicService", soundList)
    End Function
End Type

