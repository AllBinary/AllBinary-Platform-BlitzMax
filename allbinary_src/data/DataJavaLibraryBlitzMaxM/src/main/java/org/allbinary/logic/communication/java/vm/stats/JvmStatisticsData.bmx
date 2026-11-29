' Generated Code Do Not Modify
' package org.allbinary.logic.communication.java.vm.stats
' juses

Type JvmStatisticsData Extends JObject
    

    Method jinit_JvmStatisticsData:JvmStatisticsData()
        
        Return Self
    End Method
End Type

Type JvmStatisticsData_S
    Global jinst:JvmStatisticsData_S
    Field JVM_STATISTICS:String
    Field NAME:String
    Field TOTAL_MEMORY_BYTES:String
    Field TOTAL_MEMORY_KILOBYTES:String
    Field TOTAL_MEMORY_MEGABYTES:String
    Field FREE_MEMORY_BYTES:String
    Field FREE_MEMORY_KILOBYTES:String
    Field FREE_MEMORY_MEGABYTES:String
    Field MAX_MEMORY_BYTES:String
    Field MAX_MEMORY_KILOBYTES:String
    Field MAX_MEMORY_MEGABYTES:String
    Field NUMBER_OF_THREADS:String

    Function jc:JvmStatisticsData_S()
        If jinst = Null Then
            jinst = New JvmStatisticsData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.JVM_STATISTICS = "JVM_STATISTICS_"
        Self.NAME = JvmStatisticsData_S.jc().JVM_STATISTICS + "NAME"
        Self.TOTAL_MEMORY_BYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "TOTAL_MEMORY_BYTES"
        Self.TOTAL_MEMORY_KILOBYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "TOTAL_MEMORY_KILOBYTES"
        Self.TOTAL_MEMORY_MEGABYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "TOTAL_MEMORY_MEGABYTES"
        Self.FREE_MEMORY_BYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "FREE_MEMORY_BYTES"
        Self.FREE_MEMORY_KILOBYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "FREE_MEMORY_KILOBYTES"
        Self.FREE_MEMORY_MEGABYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "FREE_MEMORY_MEGABYTES"
        Self.MAX_MEMORY_BYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "MAX_MEMORY_BYTES"
        Self.MAX_MEMORY_KILOBYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "MAX_MEMORY_KILOBYTES"
        Self.MAX_MEMORY_MEGABYTES = JvmStatisticsData_S.jc().JVM_STATISTICS + "MAX_MEMORY_MEGABYTES"
        Self.NUMBER_OF_THREADS = JvmStatisticsData_S.jc().JVM_STATISTICS + "NUMBER_OF_THREADS"
    End Method
End Type

