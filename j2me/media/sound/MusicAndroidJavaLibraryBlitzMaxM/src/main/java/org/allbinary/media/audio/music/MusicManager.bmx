' Generated Code Do Not Modify
' package org.allbinary.media.audio.music
' juses CommonStrings MusicStrings CommonStateStrings BasicArrayListUtil ResourceUtil AndroidServicesUtil GameTickTimeDelayHelperFactory GameTickTimeDelayHelper TimeDelayHelper BasicArrayList NoSound Sound Intent PreLogUtil StringMaker StringUtil Exception Context Activity

Type MusicManager Extends JObject
    Field PLAY_MusicManager:String
    Field FOR__MusicManager:String
    Field commonStrings_MusicManager_t:CommonStrings
    Field musicStrings_MusicManager_t:MusicStrings
    Field commonStateStrings_MusicManager_t:CommonStateStrings
    Field basicArrayListUtil_MusicManager_t:BasicArrayListUtil
    Field resourceUtil_MusicManager_t:ResourceUtil
    Field androidServicesUtil_MusicManager_t:AndroidServicesUtil
    Field gameTickTimeDelayHelper_MusicManager_t:GameTickTimeDelayHelper
    Field timeDelayHelper_MusicManager_t:TimeDelayHelper
    Field timeDelayHelper2_MusicManager:TimeDelayHelper
    Field songList_MusicManager:BasicArrayList
    Field currentSongSound_MusicManager:Sound
    Field nextSongSound_MusicManager:Sound
    Field leftVolume_MusicManager:Int
    Field rightVolume_MusicManager:Int
    Field musicServiceClass_MusicManager:String
    Field currentIntent_MusicManager:Intent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MusicManager()
        Self.PLAY_MusicManager = "Play "
        Self.FOR__MusicManager = " for: "
        Self.commonStrings_MusicManager_t = CommonStrings_S.getInstance()
        Self.musicStrings_MusicManager_t = MusicStrings_S.getInstance()
        Self.commonStateStrings_MusicManager_t = CommonStateStrings_S.getInstance()
        Self.basicArrayListUtil_MusicManager_t = BasicArrayListUtil_S.getInstance()
        Self.resourceUtil_MusicManager_t = ResourceUtil_S.getInstance()
        Self.androidServicesUtil_MusicManager_t = AndroidServicesUtil_S.getInstance()
        Self.gameTickTimeDelayHelper_MusicManager_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.timeDelayHelper_MusicManager_t = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.timeDelayHelper2_MusicManager = New TimeDelayHelper.jinit_TimeDelayHelper(1200)
        Self.currentSongSound_MusicManager = NoSound_S.getInstance()
        Self.nextSongSound_MusicManager = NoSound_S.getInstance()
        Self.leftVolume_MusicManager = 100
        Self.rightVolume_MusicManager = 100
    End Method
    

    Method jinit_MusicManager:MusicManager(musicServiceClass:String, songList:BasicArrayList)
        Self.jfields_MusicManager()
        PreLogUtil_S.put(Self.commonStateStrings_MusicManager_t.CONTEXT + JR.str(Self.resourceUtil_MusicManager_t.getContext()), Self, Self.commonStrings_MusicManager_t.CONSTRUCTOR)
        Self.musicServiceClass_MusicManager = musicServiceClass
        Self.currentIntent_MusicManager = New Intent.jinit_Intent(Self.resourceUtil_MusicManager_t.getContext(), musicServiceClass)
        Self.songList_MusicManager = songList
        Return Self
    End Method
    

    Method nextSong(nextSongSound:Sound, leftVolume:Int, rightVolume:Int)
        If nextSongSound = Null Then
            nextSongSound = NoSound_S.getInstance()
        End If
        Self.nextSongSound_MusicManager = nextSongSound
        Self.leftVolume_MusicManager = leftVolume
        Self.rightVolume_MusicManager = rightVolume
        Self.reset()
    End Method
    

    Method reset()
        Self.timeDelayHelper_MusicManager_t.delay = 0
    End Method
    

    Method process()
        If Self.songList_MusicManager.size() = 0 Then
            Return
        End If
        If Self.timeDelayHelper_MusicManager_t.isTime(Self.gameTickTimeDelayHelper_MusicManager_t.startTime) Then
            Self.startNewSong()
            Return
        End If
        If Self.timeDelayHelper2_MusicManager.isTime(Self.gameTickTimeDelayHelper_MusicManager_t.startTime) Then
            If Self.androidServicesUtil_MusicManager_t.isServiceRunning(Self.musicServiceClass_MusicManager) Then
            Else
                Self.startNewSong()
            End If
        End If
    End Method
    

    Method show()
        If 1 Then
            Local index:Int = Self.songList_MusicManager.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Local sound_l:Sound = Sound(Self.songList_MusicManager.get(index))
            Local duration:Long = Long(sound_l.getDuration())
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.PLAY_MusicManager).append(sound_l.getResource()).append(Self.FOR__MusicManager).appendlong(duration).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
            Wend
        End If
    End Method
    

    Method startNewSong()
        Try
            Self.resourceUtil_MusicManager_t.getContext().stopService(Self.currentIntent_MusicManager)
            If Self.nextSongSound_MusicManager = NoSound_S.getInstance() Then
                Self.currentSongSound_MusicManager = Sound(Self.basicArrayListUtil_MusicManager_t.getRandom(Self.songList_MusicManager))
            Else
                Self.currentSongSound_MusicManager = Self.nextSongSound_MusicManager
                Self.nextSongSound_MusicManager = NoSound_S.getInstance()
            End If
            Local duration:Long = Long(Self.currentSongSound_MusicManager.getDuration())
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(Self.PLAY_MusicManager).append(Self.currentSongSound_MusicManager.getResource()).append(Self.FOR__MusicManager).appendlong(duration).toString(), Self, Self.commonStrings_MusicManager_t.PROCESS)
            Self.timeDelayHelper_MusicManager_t.delay = Int(duration)
            Self.currentIntent_MusicManager.putExtra(Self.musicStrings_MusicManager_t.SONG_EXTRA, Self.resourceUtil_MusicManager_t.getResourceId(Self.currentSongSound_MusicManager.getResource()).intValue())
            Self.currentIntent_MusicManager.putExtra(Self.musicStrings_MusicManager_t.LEFT_VOLUME, Self.leftVolume_MusicManager)
            Self.currentIntent_MusicManager.putExtra(Self.musicStrings_MusicManager_t.RIGHT_VOLUME, Self.rightVolume_MusicManager)
            Self.resourceUtil_MusicManager_t.getContext().startService(Self.currentIntent_MusicManager)
        Catch e:Exception
            Local resource:String = StringUtil_S.getInstance().EMPTY_STRING
            If Self.currentSongSound_MusicManager <> Null Then
                resource = Self.currentSongSound_MusicManager.getResource()
            End If
            PreLogUtil_S.putOE(Self.commonStrings_MusicManager_t.EXCEPTION_LABEL + resource, Self, Self.commonStrings_MusicManager_t.PROCESS, e)
        End Try
    End Method
    

    Method stop()
        Self.resourceUtil_MusicManager_t.getContext().stopService(Self.currentIntent_MusicManager)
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
    

    Function pause(activity_l:Activity, musicServiceClass:String)
        Local commonStateStrings_l:CommonStateStrings = CommonStateStrings_S.getInstance()
        Local musicPauseIntent:Intent = New Intent.jinit_Intent(Context(activity_l), musicServiceClass)
        musicPauseIntent.putExtra(commonStateStrings_l.ON_START_COMMAND, 1)
        activity_l.startService(musicPauseIntent)
    End Function
    

    Function resume(activity_l:Activity, musicServiceClass:String)
        If AndroidServicesUtil_S.getInstance().isServiceRunning(musicServiceClass) Then
            Local commonStateStrings_l:CommonStateStrings = CommonStateStrings_S.getInstance()
            Local musicResumeIntent:Intent = New Intent.jinit_Intent(activity_l, musicServiceClass)
            musicResumeIntent.putExtra(commonStateStrings_l.ON_START_COMMAND, 2)
            activity_l.startService(musicResumeIntent)
        End If
    End Function
End Type

