' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil Thread MediaPlayer Exception

Type MediaPlayerUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MediaPlayerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_MediaPlayerUtil:MediaPlayerUtil()
        Self.jfields_MediaPlayerUtil()
        Return Self
    End Method
    

    Method waitForMediaPlayer(mediaPlayer_l:MediaPlayer)
        Local MESSAGE:String = "Not Stopped Waiting"
        Local METHOD_NAME:String = "wait"
        Local index:Int = 0
        #jl1
        While mediaPlayer_l.isPlaying() And (index < 50)
            Self.logUtil_t.putF(MESSAGE, Self, METHOD_NAME)
            Thread_S.sleep(100)
            index :+ 1
        Wend
    End Method
End Type

Type MediaPlayerUtil_S
    Global jinst:MediaPlayerUtil_S
    Field instance:MediaPlayerUtil

    Function jc:MediaPlayerUtil_S()
        If jinst = Null Then
            jinst = New MediaPlayerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MediaPlayerUtil.jinit_MediaPlayerUtil()
    End Method
    

    Function getInstance:MediaPlayerUtil()
        Return MediaPlayerUtil_S.jc().instance
    End Function
End Type

