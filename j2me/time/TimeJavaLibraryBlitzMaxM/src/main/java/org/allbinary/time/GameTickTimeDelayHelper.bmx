' Generated Code Do Not Modify
' package org.allbinary.time
' juses JSystem JLong

Type GameTickTimeDelayHelper Extends JObject
    Field timeDelta:Long
    Field startTime:Long
    Field lastStartTime:Long
    

    Method jinit_GameTickTimeDelayHelper:GameTickTimeDelayHelper(startTime:Long)
        Self.startTime = startTime
        Self.lastStartTime = 0:Long
        Return Self
    End Method
    

    Method setStartTime:Long()
        Self.startTime = JSystem_S.currentTimeMillis()
        Return Self.startTime
    End Method
    

    Method loop()
        If Self.lastStartTime = JLong_S.jc().MIN_VALUE Then
            Self.timeDelta = 0:Long
        Else
            Self.timeDelta = JSystem_S.currentTimeMillis() - Self.lastStartTime
        End If
    End Method
    

    Method getTimeFromStart:Long()
        Return (Self.startTime - Self.lastStartTime)
    End Method
End Type

Type GameTickTimeDelayHelper_S
    Global jinst:GameTickTimeDelayHelper_S

    Function jc:GameTickTimeDelayHelper_S()
        If jinst = Null Then
            jinst = New GameTickTimeDelayHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

