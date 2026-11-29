' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses Player TimeBaseInterface Controllable2 BasicArrayListD BasicArrayList TimeBase StringUtil NullControl Control PlayerListener MediaException

Type BasicPlayer Extends JObject Implements Player, TimeBaseInterface, Controllable2
    Field listenersList:BasicArrayList
    Field timeBase_BasicPlayer_t:TimeBase
    Field stateP:Int
    Field loopCountP:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicPlayer()
        Self.listenersList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_BasicPlayer:BasicPlayer()
        Self.jfields_BasicPlayer()
        Self.setLoopCount(0)
        Self.setState(Player_S.jc().UNREALIZED)
        Return Self
    End Method
    

    Method getContentType:String()
        Return StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method getControl:Control(controlType:String)
        Return New NullControl.jinit_NullControl()
    End Method
    

    Method getControls:Control[]()
        Return New Control[0]
    End Method
    

    Method close()
    End Method
    

    Method addPlayerListener(playerListener_l:PlayerListener)
        If (Not Self.listenersList.contains(playerListener_l)) Then
            Self.listenersList.add(playerListener_l)
        End If
    End Method
    

    Method removePlayerListener(playerListener_l:PlayerListener)
        Self.listenersList.remove(playerListener_l)
    End Method
    

    Method getState:Int()
        Return Self.stateP
    End Method
    

    Method setState(state:Int)
        Self.stateP = state
    End Method
    

    Method getDuration:Long()
        Return 0:Long
    End Method
    

    Method getMediaTime:Long()
        Return 0:Long
    End Method
    

    Method getTimeBase:TimeBase()
        Return Self.timeBase_BasicPlayer_t
    End Method
    

    Method setTimeBase(timeBase_l:TimeBase)
        Self.timeBase_BasicPlayer_t = timeBase_l
    End Method
    

    Method deallocate()
    End Method
    

    Method prefetch()
    End Method
    

    Method realize()
    End Method
    

    Method setLoopCount(count:Int)
        Self.loopCountP = count
    End Method
    

    Method getLoopCount:Int()
        Return Self.loopCountP
    End Method
    

    Method setMediaTime:Long(now:Long)
        Return 0:Long
    End Method
    

    Method start()
        Self.setState(Player_S.jc().STARTED)
    End Method
    

    Method stop()
        Self.setState(Player_S.jc().PREFETCHED)
    End Method
    

    Method setVolume(leftVolume:Int, rightVolume:Int)
    End Method
End Type

Type BasicPlayer_S
    Global jinst:BasicPlayer_S
    Field CONTROL_TYPE:String

    Function jc:BasicPlayer_S()
        If jinst = Null Then
            jinst = New BasicPlayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.CONTROL_TYPE = "ToneControl"
    End Method
End Type

