' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Controllable Player LogUtil CommonStrings TimeDelayHelper PlayerListener TimeBaseInterface TimeBase MediaException Exception GameTickTimeDelayHelperFactory GameTickTimeDelayHelper Control RuntimeException Controllable2

Type PlayerComposite Extends JObject Implements Controllable, Player
    Field logUtil_t:LogUtil
    Field commonStrings_PlayerComposite_t:CommonStrings
    Field player_PlayerComposite_t:Player
    Field timeElapsedHelper_PlayerComposite:TimeDelayHelper
    Field gameTickTimeDelayHelper_PlayerComposite_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PlayerComposite()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_PlayerComposite_t = CommonStrings_S.getInstance()
        Self.timeElapsedHelper_PlayerComposite = New TimeDelayHelper.jinit_TimeDelayHelper(0)
        Self.gameTickTimeDelayHelper_PlayerComposite_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_PlayerComposite:PlayerComposite(player_l:Player, repeatTime:Int)
        Self.jfields_PlayerComposite()
        Self.player_PlayerComposite_t = player_l
        Self.timeElapsedHelper_PlayerComposite.delay = repeatTime
        Return Self
    End Method
    

    Method addPlayerListener(playerListener_l:PlayerListener)
        Self.player_PlayerComposite_t.addPlayerListener(playerListener_l)
    End Method
    

    Method removePlayerListener(playerListener_l:PlayerListener)
        Self.player_PlayerComposite_t.removePlayerListener(playerListener_l)
    End Method
    

    Method close()
        Self.player_PlayerComposite_t.close()
    End Method
    

    Method deallocate()
        Self.player_PlayerComposite_t.deallocate()
    End Method
    

    Method getContentType:String()
        Return Self.player_PlayerComposite_t.getContentType()
    End Method
    

    Method getDuration:Long()
        Return Self.player_PlayerComposite_t.getDuration()
    End Method
    

    Method getMediaTime:Long()
        Return Self.player_PlayerComposite_t.getMediaTime()
    End Method
    

    Method getTimeBase:TimeBase()
        Return (TimeBaseInterface(Self.player_PlayerComposite_t)).getTimeBase()
    End Method
    

    Method setTimeBase(timeBase_l:TimeBase)
        (TimeBaseInterface(Self.player_PlayerComposite_t)).setTimeBase(timeBase_l)
    End Method
    

    Method prefetch()
        Try
            Self.player_PlayerComposite_t.prefetch()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_PlayerComposite_t.EXCEPTION_t, Self, "prefetch", e)
        End Try
    End Method
    

    Method realize()
        Try
            Self.player_PlayerComposite_t.realize()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_PlayerComposite_t.EXCEPTION_t, Self, "realize", e)
        End Try
    End Method
    

    Method getState:Int()
        Return Self.player_PlayerComposite_t.getState()
    End Method
    

    Method setLoopCount(count:Int)
        Self.player_PlayerComposite_t.setLoopCount(count)
    End Method
    

    Method setMediaTime:Long(now:Long)
        Try
            Return Self.player_PlayerComposite_t.setMediaTime(now)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_PlayerComposite_t.EXCEPTION_t, Self, "setMediaTime", e)
            Return Long(-1)
        End Try
        Return 0:Long
    End Method
    

    Method start()
        Try
            If Self.timeElapsedHelper_PlayerComposite.isTime(Self.gameTickTimeDelayHelper_PlayerComposite_t.startTime) Then
                Self.player_PlayerComposite_t.start()
            End If
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_PlayerComposite_t.EXCEPTION_t, Self, Self.commonStrings_PlayerComposite_t.START_METHOD_NAME, e)
        End Try
    End Method
    

    Method stop()
        Try
            Self.player_PlayerComposite_t.stop()
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_PlayerComposite_t.EXCEPTION_t, Self, "stop", e)
        End Try
    End Method
    

    Method getControl:Control(controlType:String)
        Return Self.player_PlayerComposite_t.getControl(controlType)
    End Method
    

    Method getControls:Control[]()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setVolume(leftVolume:Int, rightVolume:Int)
        Local controllable2_l:Controllable2 = (Controllable2(Self.player_PlayerComposite_t))
        controllable2_l.setVolume(leftVolume, rightVolume)
    End Method
    

    Method getPlayerP:Player()
        Return Self.player_PlayerComposite_t
    End Method
End Type

Type PlayerComposite_S
    Global jinst:PlayerComposite_S

    Function jc:PlayerComposite_S()
        If jinst = Null Then
            jinst = New PlayerComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

