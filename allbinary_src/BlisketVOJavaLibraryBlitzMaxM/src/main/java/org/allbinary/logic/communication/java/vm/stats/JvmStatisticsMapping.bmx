' Generated Code Do Not Modify
' package org.allbinary.logic.communication.java.vm.stats
' juses JvmStatistics TableMappingInterface StdUtil HashMap JvmStatisticsData Exception BasicArrayListD BasicArrayList

Type JvmStatisticsMapping Extends JvmStatistics Implements TableMappingInterface
    

    Method jinit_JvmStatisticsMapping:JvmStatisticsMapping()
        Self.jinit_JvmStatistics()
        Return Self
    End Method
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put(JvmStatisticsData_S.jc().FREE_MEMORY_BYTES, Self.getFreeMemoryBytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().FREE_MEMORY_KILOBYTES, Self.getFreeMemoryKilobytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().FREE_MEMORY_MEGABYTES, Self.getFreeMemoryMegabytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().MAX_MEMORY_BYTES, Self.getMaxMemoryBytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().MAX_MEMORY_KILOBYTES, Self.getMaxMemoryKilobytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().MAX_MEMORY_MEGABYTES, Self.getMaxMemoryMegabytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().NUMBER_OF_THREADS, Self.getNumberOfThreadsString())
        hashMap_l.put(JvmStatisticsData_S.jc().TOTAL_MEMORY_BYTES, Self.getTotalMemoryBytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().TOTAL_MEMORY_KILOBYTES, Self.getTotalMemoryKilobytesString())
        hashMap_l.put(JvmStatisticsData_S.jc().TOTAL_MEMORY_MEGABYTES, Self.getTotalMemoryMegabytesString())
        Return hashMap_l
    End Method
    

    Method getKey:Object()
        Return JvmStatisticsData_S.jc().NAME
    End Method
    

    Method toVector:BasicArrayList()
        Local vector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        vector.add(Self.getFreeMemoryBytesString())
        vector.add(Self.getFreeMemoryKilobytesString())
        vector.add(Self.getFreeMemoryMegabytesString())
        vector.add(Self.getMaxMemoryBytesString())
        vector.add(Self.getMaxMemoryKilobytesString())
        vector.add(Self.getMaxMemoryMegabytesString())
        vector.add(Self.getNumberOfThreadsString())
        vector.add(Self.getTotalMemoryBytesString())
        vector.add(Self.getTotalMemoryKilobytesString())
        vector.add(Self.getTotalMemoryMegabytesString())
        Return vector
    End Method
End Type

Type JvmStatisticsMapping_S
    Global jinst:JvmStatisticsMapping_S

    Function jc:JvmStatisticsMapping_S()
        If jinst = Null Then
            jinst = New JvmStatisticsMapping_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

