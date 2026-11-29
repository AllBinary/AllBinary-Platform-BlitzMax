' Generated Code Do Not Modify
' package org.allbinary.time
' juses JLong JSystem StringUtil CommonLabels StringMaker

Type TimeDelayHelper Extends JObject
    Field startTime_TimeDelayHelper:Long
    Field elapsedTimeAtPause_TimeDelayHelper:Long
    Field delay:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimeDelayHelper()
        Self.startTime_TimeDelayHelper = Long(-1)
        Self.elapsedTimeAtPause_TimeDelayHelper = JLong_S.jc().MIN_VALUE
    End Method
    

    Method jinit_TimeDelayHelper:TimeDelayHelper(delay:Int)
        Self.jfields_TimeDelayHelper()
        Self.delay = delay
        Self.setStartTimeTNT()
        Return Self
    End Method
    

    Method isTimeTNT:Int()
        Local currentTime:Long = JSystem_S.currentTimeMillis()
        If (currentTime - Self.startTime_TimeDelayHelper) > Long(Self.delay) Then
            Self.startTime_TimeDelayHelper = currentTime
            Return True
        End If
        Return False
    End Method
    

    Method isTimeSinceTNT:Int(delay:Int)
        Local currentTime:Long = JSystem_S.currentTimeMillis()
        If (currentTime - Self.startTime_TimeDelayHelper) > Long(delay) Then
            Self.startTime_TimeDelayHelper = currentTime
            Return True
        End If
        Return False
    End Method
    

    Method isTime:Int(currentTime:Long)
        If (currentTime - Self.startTime_TimeDelayHelper) > Long(Self.delay) Then
            Self.startTime_TimeDelayHelper = currentTime
            Return True
        End If
        Return False
    End Method
    

    Method isTimeWithoutReset:Int(currentTime:Long)
        If (currentTime - Self.startTime_TimeDelayHelper) > Long(Self.delay) Then
            Return True
        End If
        Return False
    End Method
    

    Method isTimeSince:Int(delay:Int, currentTime:Long)
        If (currentTime - Self.startTime_TimeDelayHelper) > Long(Self.delay) Then
            Self.startTime_TimeDelayHelper = currentTime
            Return True
        End If
        Return False
    End Method
    

    Method getElapsedTNT:Long()
        Return (JSystem_S.currentTimeMillis() - Self.startTime_TimeDelayHelper)
    End Method
    

    Method getElapsed:Long(currentTime:Long)
        Return (currentTime - Self.startTime_TimeDelayHelper)
    End Method
    

    Method isElapsed:Int(currentTime:Long, time:Long)
        If Self.getElapsed(currentTime) > time Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isElapsedTNT:Int(time:Long)
        If Self.getElapsedTNT() > time Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method setStartTime(startTime:Long)
        Self.startTime_TimeDelayHelper = startTime
    End Method
    

    Method getStartTime:Long()
        Return Self.startTime_TimeDelayHelper
    End Method
    

    Method setStartTimeTNT()
        Self.startTime_TimeDelayHelper = JSystem_S.currentTimeMillis()
    End Method
    

    Method pause()
        Self.elapsedTimeAtPause_TimeDelayHelper = Self.getElapsedTNT()
        Self.startTime_TimeDelayHelper = JLong_S.jc().MAX_VALUE
    End Method
    

    Method resume:Int()
        If Self.elapsedTimeAtPause_TimeDelayHelper <> JLong_S.jc().MIN_VALUE Then
            Self.startTime_TimeDelayHelper = JSystem_S.currentTimeMillis() + Self.elapsedTimeAtPause_TimeDelayHelper
            Self.elapsedTimeAtPause_TimeDelayHelper = JLong_S.jc().MIN_VALUE
            Self.setStartTimeTNT()
            Return True
        End If
        Return False
    End Method
    

    Method toStringAt:String(currentTime:Long)
        Local elapsed:Long = Self.getElapsed(currentTime)
        If elapsed > 0:Long Then
            Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
            Local elapsedAsString:String = JLong_S.toString(elapsed)
            Return New StringMaker.jinit_StringMaker().append(commonLabels_l.START).appendlong(Self.startTime_TimeDelayHelper).append(commonLabels_l.CURRENT).appendlong(currentTime).append(commonLabels_l.ELAPSED).append(elapsedAsString).toString()
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
    End Method
    

    Method toString:String()
        Local currentTime:Long = JSystem_S.currentTimeMillis()
        Local elapsed:Long = Self.getElapsed(currentTime)
        If elapsed > 0:Long Then
            Local commonLabels_l:CommonLabels = CommonLabels_S.getInstance()
            Local elapsedAsString:String = JLong_S.toString(elapsed)
            Return New StringMaker.jinit_StringMaker().append(commonLabels_l.START).appendlong(Self.startTime_TimeDelayHelper).append(commonLabels_l.CURRENT).appendlong(currentTime).append(commonLabels_l.ELAPSED).append(elapsedAsString).toString()
        Else
            Return StringUtil_S.getInstance().EMPTY_STRING
        End If
        Return ""
    End Method
End Type

Type TimeDelayHelper_S
    Global jinst:TimeDelayHelper_S

    Function jc:TimeDelayHelper_S()
        If jinst = Null Then
            jinst = New TimeDelayHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

