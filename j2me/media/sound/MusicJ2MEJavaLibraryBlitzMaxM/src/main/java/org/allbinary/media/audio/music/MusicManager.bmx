' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses CommonStrings CommonSeps BasicArrayListUtil GameTickTimeDelayHelperFactory GameTickTimeDelayHelper PlayerStateUtil TimeDelayHelper PlayerListener PreLogUtil Player CommonLabels BasicArrayList NoSound Sound StringMaker AvianUtil StringUtil Exception Thread

Type MusicManager Extends JObject
    Field commonStrings_MusicManager_t:CommonStrings
    Field commonSeps_MusicManager_t:CommonSeps
    Field basicArrayListUtil_MusicManager_t:BasicArrayListUtil
    Field gameTickTimeDelayHelper_MusicManager_t:GameTickTimeDelayHelper
    Field playerStateUtil_MusicManager_t:PlayerStateUtil
    Field timeDelayHelper_MusicManager_t:TimeDelayHelper
    Field playerListener_MusicManager_t:PlayerListener
    Field PLAY_MusicManager:String
    Field SONG_MusicManager:String
    Field NEXT_SONG_MusicManager:String
    Field STOPPING_MusicManager:String
    Field ENDING_MusicManager:String
    Field WAITING_FOR_MEDIA_TO_END_MusicManager:String
    Field ALREADY_PLAYING_MusicManager:String
    Field ALREADY_ENDED_MusicManager:String
    Field songList_MusicManager:BasicArrayList
    Field currentSongSound_MusicManager:Sound
    Field nextSongSound_MusicManager:Sound
    Field reset_MusicManager_f:Int
    Field noDuration_MusicManager:Int
    Field stopped_MusicManager:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MusicManager()
        Self.commonStrings_MusicManager_t = CommonStrings_S.getInstance()
        Self.commonSeps_MusicManager_t = CommonSeps_S.getInstance()
        Self.basicArrayListUtil_MusicManager_t = BasicArrayListUtil_S.getInstance()
        Self.gameTickTimeDelayHelper_MusicManager_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.playerStateUtil_MusicManager_t = PlayerStateUtil_S.getInstance()
        Self.timeDelayHelper_MusicManager_t = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.playerListener_MusicManager_t = New MusicManager_MusicManagerPlayerListener.jinit_MusicManager_MusicManagerPlayerListener(Self, Self)
        Self.PLAY_MusicManager = "Play "
        Self.SONG_MusicManager = " for: "
        Self.NEXT_SONG_MusicManager = CommonLabels_S.getInstance().NEXT_ + " Song: "
        Self.STOPPING_MusicManager = "Stopping Current Song: "
        Self.ENDING_MusicManager = "Ending Current Song: "
        Self.WAITING_FOR_MEDIA_TO_END_MusicManager = "Waiting for media to end"
        Self.ALREADY_PLAYING_MusicManager = "Already Playing: "
        Self.ALREADY_ENDED_MusicManager = "Last Song already ended: "
        Self.currentSongSound_MusicManager = NoSound_S.getInstance()
        Self.nextSongSound_MusicManager = NoSound_S.getInstance()
        Self.stopped_MusicManager = True
    End Method
    

    Method jinit_MusicManager:MusicManager(musicServiceClass:String, songList:BasicArrayList)
        Self.jfields_MusicManager()
        Self.songList_MusicManager = songList
        Return Self
    End Method
    

    Method startNewSong()
        If Self.nextSongSound_MusicManager = NoSound_S.getInstance() Then
            Local randomSongSound:Sound = Sound(Self.basicArrayListUtil_MusicManager_t.getRandom(Self.songList_MusicManager))
            Self.nextSong(randomSongSound, 0, 0)
        End If
        Self.process()
    End Method
    

    Method nextSong(nextSongSound:Sound, leftVolume:Int, rightVolume:Int)
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.NEXT_SONG_MusicManager).append(nextSongSound.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
        Self.nextSongSound_MusicManager = nextSongSound
        Self.reset()
        Self.stopped_MusicManager = False
    End Method
    

    Method reset()
        Self.reset_MusicManager_f = True
    End Method
    

    Method process()
        Try
            If Self.stopped_MusicManager Then
                Return
            End If
            If Self.songList_MusicManager.size() = 0 Then
                Return
            End If
            If (Self.timeDelayHelper_MusicManager_t.isTime(Self.gameTickTimeDelayHelper_MusicManager_t.startTime) And (Not Self.noDuration_MusicManager)) Or Self.reset_MusicManager_f Then
                Self.reset_MusicManager_f = False
                Self.noDuration_MusicManager = False
                Local endingCurrentSongSound:Sound = Self.currentSongSound_MusicManager
                Local nextSongSound:Sound = Self.nextSongSound_MusicManager
                Self.nextSongSound_MusicManager = NoSound_S.getInstance()
                If nextSongSound = NoSound_S.getInstance() Then
                    Self.currentSongSound_MusicManager = Sound(BasicArrayListUtil_S.getInstance().getRandom(Self.songList_MusicManager))
                Else
                    Self.currentSongSound_MusicManager = nextSongSound
                End If
                Local startingCurrentSongSound:Sound = Self.currentSongSound_MusicManager
                Local duration:Long = Long(Self.currentSongSound_MusicManager.getDuration())
                Self.timeDelayHelper_MusicManager_t.delay = Int(duration)
                If duration <= 0:Long Then
                    Local NO_DURATION_FOR:String = "No Duration for: "
                    PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(NO_DURATION_FOR).append(Self.currentSongSound_MusicManager.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                    Self.currentSongSound_MusicManager.getPlayerP().addPlayerListener(Self.playerListener_MusicManager_t)
                    Self.noDuration_MusicManager = True
                End If
                If endingCurrentSongSound <> NoSound_S.getInstance() Then
                    If (endingCurrentSongSound = startingCurrentSongSound) And (endingCurrentSongSound.getPlayerP().getState() = Player_S.jc().STARTED) Then
                        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.ALREADY_PLAYING_MusicManager).append(endingCurrentSongSound.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.STOPPING_MusicManager).append(endingCurrentSongSound.getResource()).append(Self.SONG_MusicManager).appendlong(duration).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                        endingCurrentSongSound.getPlayerP().stop()
                        Self.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
                    Else
                        If endingCurrentSongSound.getPlayerP().getState() = Player_S.jc().STARTED Then
                            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.STOPPING_MusicManager).append(endingCurrentSongSound.getResource()).append(Self.SONG_MusicManager).appendlong(duration).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                            endingCurrentSongSound.getPlayerP().stop()
                            Self.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound)
                        Else
                            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.ALREADY_ENDED_MusicManager).append(Self.PLAY_MusicManager).append(startingCurrentSongSound.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                            If AvianUtil_S.isAvian() Then
                                endingCurrentSongSound.getPlayerP().stop()
                                startingCurrentSongSound.getPlayerP().stop()
                            End If
                            startingCurrentSongSound.getPlayerP().start()
                        End If
                    End If
                Else
                    PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.PLAY_MusicManager).append(Self.currentSongSound_MusicManager.getResource()).append(Self.SONG_MusicManager).appendlong(duration).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                    Self.currentSongSound_MusicManager.getPlayerP().start()
                End If
            End If
        Catch e:Exception
            Local resource:String = StringUtil_S.getInstance().EMPTY_STRING
            If Self.currentSongSound_MusicManager <> NoSound_S.getInstance() Then
                resource = Self.currentSongSound_MusicManager.getResource()
            End If
            PreLogUtil_S.putOE(Self.commonStrings_MusicManager_t.EXCEPTION_LABEL + resource, Self, Self.commonStrings_MusicManager_t.PROCESS, e)
        End Try
    End Method
    

    Method waitForStateChange(endingCurrentSongSound:Sound, startingCurrentSongSound:Sound)
        #jl1
        While endingCurrentSongSound.getPlayerP().getState() = Player_S.jc().STARTED
            PreLogUtil_S.put(Self.WAITING_FOR_MEDIA_TO_END_MusicManager, Self, Self.commonStrings_MusicManager_t.PROCESS)
            Thread_S.sleep(100)
        Wend
        PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.playerStateUtil_MusicManager_t.convert(endingCurrentSongSound.getPlayerP().getState())).append(Self.commonSeps_MusicManager_t.SPACE).append(Self.PLAY_MusicManager).append(startingCurrentSongSound.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
        startingCurrentSongSound.getPlayerP().start()
    End Method
    

    Method stop()
        Try
            Local currentSongSound:Sound = Self.currentSongSound_MusicManager
            If currentSongSound <> NoSound_S.getInstance() Then
                Self.stopped_MusicManager = True
                PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.ENDING_MusicManager).append(currentSongSound.getResource()).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
                currentSongSound.getPlayerP().stop()
            End If
            Self.timeDelayHelper_MusicManager_t.setStartTime(0)
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.commonStrings_MusicManager_t.END_).append(StringUtil_S.getInstance().toString(currentSongSound)).toString(), Self, Self.commonStrings_MusicManager_t.END_)
        Catch e:Exception
            Local resource:String = StringUtil_S.getInstance().EMPTY_STRING
            If currentSongSound <> NoSound_S.getInstance() Then
                resource = currentSongSound.getResource()
            End If
            PreLogUtil_S.putOE(Self.commonStrings_MusicManager_t.EXCEPTION_LABEL + resource, Self, Self.commonStrings_MusicManager_t.END_, e)
        End Try
    End Method
End Type

Type MusicManager_S
    Global jinst:MusicManager_S

    Function jc:MusicManager_S()
        If jinst = Null Then
            jinst = New MusicManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MusicManager_MusicManagerPlayerListener Extends JObject Implements PlayerListener
    Field jouter_MusicManager_MusicManagerPlayerListener:MusicManager
    Field musicManager_MusicManagerPlayerListener_t:MusicManager
        

        Method jinit_MusicManager_MusicManagerPlayerListener:MusicManager_MusicManagerPlayerListener(jouter:MusicManager, musicManager_l:MusicManager)
            Self.jouter_MusicManager_MusicManagerPlayerListener = jouter
            Self.musicManager_MusicManagerPlayerListener_t = musicManager_l
            Return Self
        End Method
        

        Method playerUpdate(player_l:Player, event:String, eventData:Object)
            PreLogUtil_S.put(event, Self, Self.musicManager_MusicManagerPlayerListener_t.commonStrings_MusicManager_t.PROCESS)
            If ((event = PlayerListener_S.jc().END_OF_MEDIA) Or (event = PlayerListener_S.jc().STOPPED)) Or (event = PlayerListener_S.jc().CLOSED) Then
                Self.musicManager_MusicManagerPlayerListener_t.reset()
            End If
        End Method
End Type

Type MusicManager_MusicManagerPlayerListener_S
    Global jinst:MusicManager_MusicManagerPlayerListener_S

    Function jc:MusicManager_MusicManagerPlayerListener_S()
        If jinst = Null Then
            jinst = New MusicManager_MusicManagerPlayerListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

