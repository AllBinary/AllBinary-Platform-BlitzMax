' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses Service LogUtil CommonStrings CommonStateStrings NullAndroidCanvas MediaPlayer IBinder Intent MusicStrings RuntimeException CommonLabels JSystem Runnable Thread ARunnable Exception

Type BaseMusicService Extends Service
    Field logUtil_t:LogUtil
    Field commonStrings_BaseMusicService_t:CommonStrings
    Field commonStateStrings_BaseMusicService_t:CommonStateStrings
    Field ALREADY_PLAYING_BaseMusicService:String
    Field WAITING_FOR_MUSIC_TO_END_BaseMusicService:String
    Field player_BaseMusicService:MediaPlayer
    Field songId_BaseMusicService:Int
    Field leftVolume_BaseMusicService:Int
    Field rightVolume_BaseMusicService:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseMusicService()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_BaseMusicService_t = CommonStrings_S.getInstance()
        Self.commonStateStrings_BaseMusicService_t = CommonStateStrings_S.getInstance()
        Self.ALREADY_PLAYING_BaseMusicService = "This is one song per music service"
        Self.WAITING_FOR_MUSIC_TO_END_BaseMusicService = "Waiting for music to end"
        Self.player_BaseMusicService = NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER
        Self.songId_BaseMusicService = -1
        Self.leftVolume_BaseMusicService = -1
        Self.rightVolume_BaseMusicService = -1
    End Method

    Method jinit_BaseMusicService:BaseMusicService()
        Self.jinit_Service()
        Self.jfields_BaseMusicService()
        Return Self
    End Method
    

    Method onBind:IBinder(intent_l:Intent)
        Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.BIND)
        Return Null
    End Method
    

    Method onCreate()
        Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.CREATE)
    End Method
    

    Method onDestroy()
        Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.DESTROY)
        If Self.player_BaseMusicService <> NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER Then
            Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.PAUSE)
            Self.player_BaseMusicService.stop()
            Self.player_BaseMusicService.reset()
            Self.player_BaseMusicService.release_()
        End If
    End Method
    

    Method pause()
        If Self.player_BaseMusicService <> NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER Then
            Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.PAUSE)
            Self.player_BaseMusicService.pause()
        End If
    End Method
    

    Method resume()
        If (Self.player_BaseMusicService <> NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER) And (Not Self.player_BaseMusicService.isPlaying()) Then
            Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.RESUME)
            Self.player_BaseMusicService.start()
        End If
    End Method
    

    Method start()
        Self.player_BaseMusicService = MediaPlayer_S.create(Self, Self.songId_BaseMusicService)
        Self.player_BaseMusicService.setVolume((Float(Self.leftVolume_BaseMusicService)) / 100.0:Float, (Float(Self.rightVolume_BaseMusicService)) / 100.0:Float)
        Self.player_BaseMusicService.setLooping(False)
        Self.player_BaseMusicService.start()
    End Method
    

    Method onStart(intent_l:Intent, startid:Int)
        Self.onStartCommandIntent(intent_l)
        Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.START)
    End Method
    

    Method onStartCommand:Int(intent_l:Intent, flags:Int, startId:Int)
        Self.onStartCommandIntent(intent_l)
        Return Service_S.jc().START_STICKY
    End Method
    

    Method onStartCommandIntent(intent_l:Intent)
        Self.logUtil_t.putF(Self.commonStrings_BaseMusicService_t.START, Self, Self.commonStateStrings_BaseMusicService_t.ON_START_COMMAND)
        Local musicStrings_l:MusicStrings = MusicStrings_S.getInstance()
        If intent_l <> Null Then
            Local command:Int = intent_l.getIntExtra(Self.commonStateStrings_BaseMusicService_t.ON_START_COMMAND, -1)
            Self.logUtil_t.putF(CommonLabels_S.getInstance().COMMAND_LABEL + String(command), Self, Self.commonStateStrings_BaseMusicService_t.ON_START_COMMAND)
            If command = 1 Then
                Self.pause()
                Return
            ElseIf command = 2 Then
                Self.resume()
                Return
            Else
                Self.songId_BaseMusicService = intent_l.getIntExtra(musicStrings_l.SONG_EXTRA, -1)
                Self.leftVolume_BaseMusicService = intent_l.getIntExtra(musicStrings_l.LEFT_VOLUME, -1)
                Self.rightVolume_BaseMusicService = intent_l.getIntExtra(musicStrings_l.RIGHT_VOLUME, -1)
            End If
        Else
            Throw New RuntimeException.jinit_RuntimeException("Started service without intent")
        End If
        If Self.songId_BaseMusicService <> -1 Then
            JSystem_S.gc()
            If (Self.player_BaseMusicService <> NullAndroidCanvas_S.jc().NULL_MEDIA_PLAYER) And Self.player_BaseMusicService.isPlaying() Then
                Local player:MediaPlayer = Self.player_BaseMusicService
                Self.logUtil_t.putF(Self.ALREADY_PLAYING_BaseMusicService, Self, Self.commonStateStrings_BaseMusicService_t.ON_START_COMMAND)
                Local runnable_l:Runnable = New BaseMusicService_MusicRunnable.jinit_BaseMusicService_MusicRunnable(Self, player, intent_l)
                Local thread_l:Thread = New Thread.jinit_Thread(runnable_l)
                thread_l.start()
                Return
            End If
            Self.start()
        End If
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

Type BaseMusicService_MusicRunnable Extends ARunnable
    Field baseMusicService_MusicRunnable_t:BaseMusicService
    Field player_BaseMusicService:MediaPlayer
    Field intent_MusicRunnable_t:Intent
        

        Method jinit_BaseMusicService_MusicRunnable:BaseMusicService_MusicRunnable(baseMusicService_l:BaseMusicService, player:MediaPlayer, intent_l:Intent)
            Self.jinit_ARunnable()
            Self.baseMusicService_MusicRunnable_t = baseMusicService_l
            Self.player_BaseMusicService = player
            Self.intent_MusicRunnable_t = intent_l
            Return Self
        End Method
        

        Method run()
            Local logUtil_l:LogUtil = LogUtil_S.getInstance()
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Local commonStateStrings_l:CommonStateStrings = CommonStateStrings_S.getInstance()
            Try
                #jl1
                While Self.player_BaseMusicService.isPlaying()
                    logUtil_l.putF(Self.baseMusicService_MusicRunnable_t.WAITING_FOR_MUSIC_TO_END_BaseMusicService, Self, commonStateStrings_l.ON_START_COMMAND)
                    Thread_S.sleep(1200)
                Wend
                Self.baseMusicService_MusicRunnable_t.onStartCommandIntent(Self.intent_MusicRunnable_t)
            Catch e:Exception
                logUtil_l.put(commonStrings_l.EXCEPTION, Self, commonStateStrings_l.ON_START_COMMAND, e)
            End Try
        End Method
End Type

Type BaseMusicService_MusicRunnable_S
    Global jinst:BaseMusicService_MusicRunnable_S

    Function jc:BaseMusicService_MusicRunnable_S()
        If jinst = Null Then
            jinst = New BaseMusicService_MusicRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

