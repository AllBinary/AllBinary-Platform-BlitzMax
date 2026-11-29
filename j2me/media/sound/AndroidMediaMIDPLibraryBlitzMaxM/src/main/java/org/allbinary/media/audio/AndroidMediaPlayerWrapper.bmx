' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses BasicPlayer StringUtil RuntimeException Exception LogUtil NullAndroidCanvas MediaPlayer ResourceUtil StringMaker PlayerListener Player MediaException NullUtil

Type AndroidMediaPlayerWrapper Extends BasicPlayer
    Field logUtil_t:LogUtil
    Field mediaPlayer_AndroidMediaPlayerWrapper_t:MediaPlayer

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.mediaPlayer_AndroidMediaPlayerWrapper_t = NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER
    End Method
    

    Method jinit_AndroidMediaPlayerWrapper:AndroidMediaPlayerWrapper(resource:String)
        Self.jinit_BasicPlayer()
        Self.jfields_AndroidMediaPlayerWrapper()
        Try
            If resource = StringUtil_S.getInstance().EMPTY_STRING Then
            Else
                Local resourceUtil_l:ResourceUtil = ResourceUtil_S.getInstance()
                Local mediaPlayer_l:MediaPlayer = MediaPlayer_S.create(resourceUtil_l.getContext(), resourceUtil_l.getResourceId(resource).intValue())
                If mediaPlayer_l = Null Then
                    Throw New Exception.jinit_Exception(New StringMaker.jinit_StringMaker().append("Failed to create media player for: ").append(resource).append(" with id: ").append(resourceUtil_l.getResourceId(resource).toString()).toString())
                End If
                Self.setMediaPlayer(mediaPlayer_l)
                Self.mediaPlayer_AndroidMediaPlayerWrapper_t.setLooping(False)
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_LABEL + resource, Self, Self.commonStrings_t.CONSTRUCTOR, e)
            Throw e
        End Try
        Return Self
    End Method
    

    Method setLoopCount(count:Int)
        Super.setLoopCount(count)
        If (Self.mediaPlayer_AndroidMediaPlayerWrapper_t <> NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER) And (Self.mediaPlayer_AndroidMediaPlayerWrapper_t <> Null) Then
            If count = 0 Then
                Self.mediaPlayer_AndroidMediaPlayerWrapper_t.setLooping(False)
            Else
            End If
        End If
    End Method
    

    Method addPlayerListener(playerListener_l:PlayerListener)
        Super.addPlayerListener(playerListener_l)
    End Method
    

    Method removePlayerListener(playerListener_l:PlayerListener)
        Super.removePlayerListener(playerListener_l)
    End Method
    

    Method getState:Int()
        If Self.mediaPlayer_AndroidMediaPlayerWrapper_t.isPlaying() Then
            Return Player_S.jc().STARTED
        Else
            Return Player_S.jc().PREFETCHED
        End If
        Return 0
    End Method
    

    Method close()
        Try
            Self.mediaPlayer_AndroidMediaPlayerWrapper_t.release_()
            Self.mediaPlayer_AndroidMediaPlayerWrapper_t = NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.CLOSE, e)
        End Try
    End Method
    

    Method start()
        Try
            If Self.mediaPlayer_AndroidMediaPlayerWrapper_t.isPlaying() Then
                Self.mediaPlayer_AndroidMediaPlayerWrapper_t.pause()
                Self.mediaPlayer_AndroidMediaPlayerWrapper_t.seekTo(0)
            End If
            Self.mediaPlayer_AndroidMediaPlayerWrapper_t.start()
            Super.start()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.START_METHOD_NAME, e)
        End Try
    End Method
    

    Method stop()
        Try
            Self.mediaPlayer_AndroidMediaPlayerWrapper_t.stop()
            Self.mediaPlayer_AndroidMediaPlayerWrapper_t.prepare()
            Super.stop()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "stop", e)
        End Try
    End Method
    

    Method update(event:String)
        Self.logUtil_t.putF("LineEvent: " + event, Self, Self.commonStrings_t.UPDATE)
        Local size:Int = Self.listenersList.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local listener:PlayerListener = PlayerListener(Self.listenersList.objectArray[index])
            listener.playerUpdate(Self, event, NullUtil_S.getInstance().NULL_OBJECT)
                index :+ 1
            Wend
        End If
    End Method
    

    Method setVolume(leftVolume:Int, rightVolume:Int)
        Self.mediaPlayer_AndroidMediaPlayerWrapper_t.setVolume((Float(leftVolume)) / 100.0:Float, (Float(rightVolume)) / 100.0:Float)
    End Method
    

    Method getDuration:Long()
        Return Long(Self.mediaPlayer_AndroidMediaPlayerWrapper_t.getDuration())
    End Method
    

    Method setMediaPlayer(mediaPlayer_l:MediaPlayer)
        Self.mediaPlayer_AndroidMediaPlayerWrapper_t = mediaPlayer_l
    End Method
    

    Method getMediaPlayer:MediaPlayer()
        Return Self.mediaPlayer_AndroidMediaPlayerWrapper_t
    End Method
End Type

Type AndroidMediaPlayerWrapper_S
    Global jinst:AndroidMediaPlayerWrapper_S
    Field NULL_ANDROID_MEDIA_PLAYER_WRAPPER:AndroidMediaPlayerWrapper

    Function jc:AndroidMediaPlayerWrapper_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_ANDROID_MEDIA_PLAYER_WRAPPER = AndroidMediaPlayerWrapper_S.createPlayerWrapper()
    End Method
    

    Function createPlayerWrapper:AndroidMediaPlayerWrapper()
        Try
            Return New AndroidMediaPlayerWrapper.jinit_AndroidMediaPlayerWrapper(StringUtil_S.getInstance().EMPTY_STRING)
        Catch e:Exception
            Throw New RuntimeException.jinit_RuntimeException()
        End Try
        Return Null
    End Function
End Type

