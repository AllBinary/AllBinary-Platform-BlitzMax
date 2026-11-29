' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil CommonStrings AndroidMediaPlayerWrapper MediaPlayer Exception StringMaker PlayerListener CommonLabels

Type AndroidMediaPlayerWrapperListener Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_AndroidMediaPlayerWrapperListener_t:CommonStrings
    Field androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t:AndroidMediaPlayerWrapper
    Field mOnBufferingUpdateListener_AndroidMediaPlayerWrapperListener:MediaPlayer_OnBufferingUpdateListener
    Field mOnPreparedListener_AndroidMediaPlayerWrapperListener:MediaPlayer_OnPreparedListener
    Field mOnErrorListener_AndroidMediaPlayerWrapperListener:MediaPlayer_OnErrorListener
    Field mOnCompletionListener_AndroidMediaPlayerWrapperListener:MediaPlayer_OnCompletionListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapperListener()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AndroidMediaPlayerWrapperListener_t = CommonStrings_S.getInstance()
        Self.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t = AndroidMediaPlayerWrapper_S.jc().NULL_ANDROID_MEDIA_PLAYER_WRAPPER
        Self.mOnBufferingUpdateListener_AndroidMediaPlayerWrapperListener = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener(Self, Self)
        Self.mOnPreparedListener_AndroidMediaPlayerWrapperListener = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener(Self, Self)
        Self.mOnErrorListener_AndroidMediaPlayerWrapperListener = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener(Self, Self)
        Self.mOnCompletionListener_AndroidMediaPlayerWrapperListener = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener.jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener(Self, Self)
    End Method
    

    Method jinit_AndroidMediaPlayerWrapperListener:AndroidMediaPlayerWrapperListener(androidMediaPlayerWrapper_l:AndroidMediaPlayerWrapper)
        Self.jfields_AndroidMediaPlayerWrapperListener()
        Try
            Self.logUtil_t.putF(Self.commonStrings_AndroidMediaPlayerWrapperListener_t.START, Self, Self.commonStrings_AndroidMediaPlayerWrapperListener_t.CONSTRUCTOR)
            Self.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t = androidMediaPlayerWrapper_l
            Local mediaPlayer_l:MediaPlayer = androidMediaPlayerWrapper_l.getMediaPlayer()
            mediaPlayer_l.setOnCompletionListener(Self.mOnCompletionListener_AndroidMediaPlayerWrapperListener)
            mediaPlayer_l.setOnBufferingUpdateListener(Self.mOnBufferingUpdateListener_AndroidMediaPlayerWrapperListener)
            mediaPlayer_l.setOnPreparedListener(Self.mOnPreparedListener_AndroidMediaPlayerWrapperListener)
            mediaPlayer_l.setOnErrorListener(Self.mOnErrorListener_AndroidMediaPlayerWrapperListener)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_AndroidMediaPlayerWrapperListener_t.EXCEPTION, Self, Self.commonStrings_AndroidMediaPlayerWrapperListener_t.CONSTRUCTOR, e)
        End Try
        Return Self
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_S

    Function jc:AndroidMediaPlayerWrapperListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener Extends JObject Implements OnBufferingUpdateListener
    Field jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener:AndroidMediaPlayerWrapperListener

    Method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener:AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener(jouter:AndroidMediaPlayerWrapperListener)
        Self.jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener = jouter
        Return Self
    End Method
        

        Method onBufferingUpdate(mediaPlayer_l:MediaPlayer, i:Int)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_S

    Function jc:AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener Extends JObject Implements OnPreparedListener
    Field jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener:AndroidMediaPlayerWrapperListener

    Method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener:AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener(jouter:AndroidMediaPlayerWrapperListener)
        Self.jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener = jouter
        Return Self
    End Method
        

        Method onPrepared(mp:MediaPlayer)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_S

    Function jc:AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener Extends JObject Implements OnErrorListener
    Field jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener:AndroidMediaPlayerWrapperListener

    Method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener:AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener(jouter:AndroidMediaPlayerWrapperListener)
        Self.jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener = jouter
        Return Self
    End Method
        

        Method onError:Int(mp:MediaPlayer, what:Int, extra:Int)
            Return False
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_S

    Function jc:AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener Extends JObject Implements OnCompletionListener
    Field jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener:AndroidMediaPlayerWrapperListener

    Method jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener:AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener(jouter:AndroidMediaPlayerWrapperListener)
        Self.jouter_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener = jouter
        Return Self
    End Method
        

        Method onCompletion(mp:MediaPlayer)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_S

    Function jc:AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener Extends AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener
    Field jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener:AndroidMediaPlayerWrapperListener
    Field ON_BUFFERING_UPDATE_AndroidMediaPlayerOnBufferingUpdateListener:String
    Field androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t:AndroidMediaPlayerWrapperListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener()
            Self.ON_BUFFERING_UPDATE_AndroidMediaPlayerOnBufferingUpdateListener = "onBufferingUpdate()"
    End Method
        

        Method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener(jouter:AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener_l:AndroidMediaPlayerWrapperListener)
            Self.jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener = jouter
            Self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnBufferingUpdateListener(jouter)
            Self.jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener()
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t = androidMediaPlayerWrapperListener_l
            Return Self
        End Method
        

        Method onBufferingUpdate(mediaPlayer_l:MediaPlayer, i:Int)
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.putF(New StringMaker.jinit_StringMaker().append("Update buffer: ").appendint(i).append("%").toString(), Self, Self.ON_BUFFERING_UPDATE_AndroidMediaPlayerOnBufferingUpdateListener)
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t.update(PlayerListener_S.jc().DEVICE_UNAVAILABLE)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_S

    Function jc:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener Extends AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener
    Field jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener:AndroidMediaPlayerWrapperListener
    Field ON_PREPARE_AndroidMediaPlayerOnPreparedListener:String
    Field androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t:AndroidMediaPlayerWrapperListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener()
            Self.ON_PREPARE_AndroidMediaPlayerOnPreparedListener = "onPrepare()"
    End Method
        

        Method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener(jouter:AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener_l:AndroidMediaPlayerWrapperListener)
            Self.jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener = jouter
            Self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnPreparedListener(jouter)
            Self.jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener()
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t = androidMediaPlayerWrapperListener_l
            Return Self
        End Method
        

        Method onPrepared(mp:MediaPlayer)
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.putF(commonStrings_l.START, Self, Self.ON_PREPARE_AndroidMediaPlayerOnPreparedListener)
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t.update(PlayerListener_S.jc().DEVICE_AVAILABLE)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_S

    Function jc:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnPreparedListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener Extends AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener
    Field jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener:AndroidMediaPlayerWrapperListener
    Field ON_ERROR_AndroidMediaPlayerOnErrorListener:String
    Field androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t:AndroidMediaPlayerWrapperListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener()
            Self.ON_ERROR_AndroidMediaPlayerOnErrorListener = "onError()"
    End Method
        

        Method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener(jouter:AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener_l:AndroidMediaPlayerWrapperListener)
            Self.jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener = jouter
            Self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnErrorListener(jouter)
            Self.jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener()
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t = androidMediaPlayerWrapperListener_l
            Return Self
        End Method
        

        Method onError:Int(mp:MediaPlayer, what:Int, extra:Int)
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            logUtil_l.putF(New StringMaker.jinit_StringMaker().append(CommonLabels_S.getInstance().START_LABEL).append("What: ").appendint(what).append(" Extra: ").appendint(extra).toString(), Self, Self.ON_ERROR_AndroidMediaPlayerOnErrorListener)
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t.update(PlayerListener_S.jc().ERROR)
            Return True
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_S

    Function jc:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnErrorListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener Extends AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener
    Field jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener:AndroidMediaPlayerWrapperListener
    Field ON_COMPLETE_AndroidMediaPlayerOnCompletionListener:String
    Field androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t:AndroidMediaPlayerWrapperListener

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener()
            Self.ON_COMPLETE_AndroidMediaPlayerOnCompletionListener = "onComplete()"
    End Method
        

        Method jinit_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener(jouter:AndroidMediaPlayerWrapperListener, androidMediaPlayerWrapperListener_l:AndroidMediaPlayerWrapperListener)
            Self.jouter_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener = jouter
            Self.jinit_AndroidMediaPlayerWrapperListener_MediaPlayerOnCompletionListener(jouter)
            Self.jfields_AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener()
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t = androidMediaPlayerWrapperListener_l
            Return Self
        End Method
        

        Method onCompletion(mp:MediaPlayer)
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            logUtil_l.putF(commonStrings_l.START, Self, Self.ON_COMPLETE_AndroidMediaPlayerOnCompletionListener)
            Self.androidMediaPlayerWrapperListener_AndroidMediaPlayerOnBufferingUpdateListener_t.androidMediaPlayerWrapper_AndroidMediaPlayerWrapperListener_t.update(PlayerListener_S.jc().END_OF_MEDIA)
        End Method
End Type

Type AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_S
    Global jinst:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_S

    Function jc:AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_S()
        If jinst = Null Then
            jinst = New AndroidMediaPlayerWrapperListener_AndroidMediaPlayerOnCompletionListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

