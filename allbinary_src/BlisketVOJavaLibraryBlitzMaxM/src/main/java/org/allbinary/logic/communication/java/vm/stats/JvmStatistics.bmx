' Generated Code Do Not Modify
' package org.allbinary.logic.communication.java.vm.stats
' juses Runtime JLong Thread

Type JvmStatistics Extends JObject
    Field runtime_JvmStatistics_t:Runtime
    

    Method jinit_JvmStatistics:JvmStatistics()
        Self.runtime_JvmStatistics_t = Runtime_S.getRuntime()
        Return Self
    End Method
    

    Method getFreeMemoryBytes:Long()
        Return Self.runtime_JvmStatistics_t.freeMemory()
    End Method
    

    Method getFreeMemoryKilobytes:Long()
        Return (Self.getFreeMemoryBytes() / 1024:Long)
    End Method
    

    Method getFreeMemoryMegabytes:Long()
        Return (Self.getFreeMemoryKilobytes() / 1024:Long)
    End Method
    

    Method getMaxMemoryBytes:Long()
        Return Self.runtime_JvmStatistics_t.maxMemory()
    End Method
    

    Method getMaxMemoryKilobytes:Long()
        Return (Self.getMaxMemoryBytes() / 1024:Long)
    End Method
    

    Method getMaxMemoryMegabytes:Long()
        Return (Self.getMaxMemoryKilobytes() / 1024:Long)
    End Method
    

    Method getTotalMemoryBytes:Long()
        Return Self.runtime_JvmStatistics_t.totalMemory()
    End Method
    

    Method getTotalMemoryKilobytes:Long()
        Return (Self.getTotalMemoryBytes() / 1024:Long)
    End Method
    

    Method getTotalMemoryMegabytes:Long()
        Return (Self.getTotalMemoryKilobytes() / 1024:Long)
    End Method
    

    Method getFreeMemoryBytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getFreeMemoryBytes())
    End Method
    

    Method getFreeMemoryKilobytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getFreeMemoryKilobytes())
    End Method
    

    Method getFreeMemoryMegabytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getFreeMemoryMegabytes())
    End Method
    

    Method getMaxMemoryBytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getMaxMemoryBytes())
    End Method
    

    Method getMaxMemoryKilobytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getMaxMemoryKilobytes())
    End Method
    

    Method getMaxMemoryMegabytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getMaxMemoryMegabytes())
    End Method
    

    Method getTotalMemoryBytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getTotalMemoryBytes())
    End Method
    

    Method getTotalMemoryKilobytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getTotalMemoryKilobytes())
    End Method
    

    Method getTotalMemoryMegabytesLong:JLong()
        Return New JLong.jinit_JLong(Self.getTotalMemoryMegabytes())
    End Method
    

    Method getFreeMemoryBytesString:String()
        Return Self.getFreeMemoryBytesLong().toString()
    End Method
    

    Method getFreeMemoryKilobytesString:String()
        Return Self.getFreeMemoryKilobytesLong().toString()
    End Method
    

    Method getFreeMemoryMegabytesString:String()
        Return Self.getFreeMemoryMegabytesLong().toString()
    End Method
    

    Method getMaxMemoryBytesString:String()
        Return Self.getMaxMemoryBytesLong().toString()
    End Method
    

    Method getMaxMemoryKilobytesString:String()
        Return Self.getMaxMemoryKilobytesLong().toString()
    End Method
    

    Method getMaxMemoryMegabytesString:String()
        Return Self.getMaxMemoryMegabytesLong().toString()
    End Method
    

    Method getTotalMemoryBytesString:String()
        Return Self.getTotalMemoryBytesLong().toString()
    End Method
    

    Method getTotalMemoryKilobytesString:String()
        Return Self.getTotalMemoryKilobytesLong().toString()
    End Method
    

    Method getTotalMemoryMegabytesString:String()
        Return Self.getTotalMemoryMegabytesLong().toString()
    End Method
    

    Method getNumberOfThreads:Long()
        Return Long(Thread_S.activeCount())
    End Method
    

    Method getNumberOfThreadsLong:JLong()
        Return New JLong.jinit_JLong(Self.getNumberOfThreads())
    End Method
    

    Method getNumberOfThreadsString:String()
        Return Self.getNumberOfThreadsLong().toString()
    End Method
    

    Method collectGarbage()
        Self.runtime_JvmStatistics_t.gc()
    End Method
End Type

Type JvmStatistics_S
    Global jinst:JvmStatistics_S

    Function jc:JvmStatistics_S()
        If jinst = Null Then
            jinst = New JvmStatistics_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

