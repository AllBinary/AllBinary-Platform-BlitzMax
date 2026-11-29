' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.time
' juses PrimitiveLongSingleton PrimitiveLongUtil GameTickTimeDelayHelperFactory GameTickTimeDelayHelper

Type HudTimer Extends JObject
    Field startTime_HudTimer:Long
    Field hundredthTime_HudTimer:Long
    Field maxTime_HudTimer:Long
    Field modifier_HudTimer:Long
    Field hundrethsString_HudTimer:Int[]
    Field totalDigits_HudTimer:Int
    Field primitiveLongUtil_HudTimer_t:PrimitiveLongUtil
    Field MAX_HudTimer:Int[]
    Field gameTickTimeDelayHelper_HudTimer_t:GameTickTimeDelayHelper

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HudTimer()
        Self.startTime_HudTimer = Long(-1)
        Self.hundrethsString_HudTimer = PrimitiveLongSingleton_S.getInstance().ZERO
        Self.totalDigits_HudTimer = 1
        Self.MAX_HudTimer = [Int(Asc("L")), Int(Asc("O")), Int(Asc("L"))]
        Self.gameTickTimeDelayHelper_HudTimer_t = GameTickTimeDelayHelperFactory_S.getInstance()
    End Method
    

    Method jinit_HudTimer:HudTimer(maxTime:Int)
        Self.jfields_HudTimer()
        Self.primitiveLongUtil_HudTimer_t = PrimitiveLongUtil_S.createPowerOfTen(maxTime)
        Self.maxTime_HudTimer = Long(maxTime)
        Return Self
    End Method
    

    Method start()
        Self.hundredthTime_HudTimer = 0:Long
        Self.startTime_HudTimer = Self.gameTickTimeDelayHelper_HudTimer_t.startTime
    End Method
    

    Method get:Long()
        Return Self.hundredthTime_HudTimer
    End Method
    

    Method update()
        Local lastLowerTime:Long = Self.hundredthTime_HudTimer
        Local currentTime:Long = ((Self.modifier_HudTimer + Self.gameTickTimeDelayHelper_HudTimer_t.startTime) - Self.startTime_HudTimer)
        If currentTime < 0:Long Then
            currentTime = 0:Long
        End If
        Self.hundredthTime_HudTimer = currentTime / 100:Long
        If Self.hundredthTime_HudTimer >= Self.maxTime_HudTimer Then
            If Self.startTime_HudTimer > 0:Long Then
                Self.hundrethsString_HudTimer = Self.MAX_HudTimer
            End If
        ElseIf lastLowerTime <> Self.hundredthTime_HudTimer Then
            Self.hundrethsString_HudTimer = Self.primitiveLongUtil_HudTimer_t.getCharArray(Int(Self.hundredthTime_HudTimer))
            Self.totalDigits_HudTimer = Self.primitiveLongUtil_HudTimer_t.getCurrentTotalDigits()
        End If
    End Method
    

    Method reduce(value:Int)
        Self.modifier_HudTimer :- Long(value)
    End Method
    

    Method add(value:Int)
        Self.modifier_HudTimer :+ Long(value)
    End Method
    

    Method getTimeChars:Int[]()
        Return Self.hundrethsString_HudTimer
    End Method
    

    Method getCurrentTotalDigits:Int()
        Return Self.totalDigits_HudTimer
    End Method
End Type

Type HudTimer_S
    Global jinst:HudTimer_S

    Function jc:HudTimer_S()
        If jinst = Null Then
            jinst = New HudTimer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

