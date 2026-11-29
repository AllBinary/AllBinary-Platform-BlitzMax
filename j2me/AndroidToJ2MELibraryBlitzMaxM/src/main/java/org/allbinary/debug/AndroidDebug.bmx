' Generated Code Do Not Modify
' package org.allbinary.debug
' juses DebugInterface JLong JSystem Debug

Type AndroidDebug Extends JObject Implements DebugInterface
    Field startTime_AndroidDebug:Long
    Field running_AndroidDebug:Int
    Field bufferSize_AndroidDebug:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AndroidDebug()
        Self.startTime_AndroidDebug = JLong_S.jc().MAX_VALUE
        Self.running_AndroidDebug = False
        Self.bufferSize_AndroidDebug = (32 * 1024) * 1024
    End Method

    Method jinit_AndroidDebug:AndroidDebug()
        Self.jfields_AndroidDebug()
        Return Self
    End Method
    

    Method start()
        Self.setStartTime(JSystem_S.currentTimeMillis())
        Debug_S.startMethodTracing("trace", Self.bufferSize_AndroidDebug)
        Self.setRunning(True)
    End Method
    

    Method stop()
        Self.startTime_AndroidDebug = JLong_S.jc().MAX_VALUE
        Debug_S.stopMethodTracing()
        Self.setRunning(False)
    End Method
    

    Method getMaxTime:Long()
        Return 120000:Long
    End Method
    

    Method setStartTime(startTime:Long)
        Self.startTime_AndroidDebug = startTime
    End Method
    

    Method getStartTime:Long()
        Return Self.startTime_AndroidDebug
    End Method
    

    Method setRunning(running:Int)
        Self.running_AndroidDebug = running
    End Method
    

    Method isRunning:Int()
        Return Self.running_AndroidDebug
    End Method
End Type

Type AndroidDebug_S
    Global jinst:AndroidDebug_S

    Function jc:AndroidDebug_S()
        If jinst = Null Then
            jinst = New AndroidDebug_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

