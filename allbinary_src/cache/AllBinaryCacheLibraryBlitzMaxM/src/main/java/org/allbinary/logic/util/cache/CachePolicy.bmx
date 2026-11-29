' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses

Type CachePolicy Extends JObject
    Field name_CachePolicy:String
    Field maxTime_CachePolicy:Long
    Field maxSize_CachePolicy:Long
    

    Method jinit_CachePolicy:CachePolicy(name:String, maxTime:Long, maxSize:Long)
        Self.name_CachePolicy = name
        Self.setMaxTime(maxTime)
        Self.setMaxSize(maxSize)
        Return Self
    End Method
    

    Method getMaxTime:Long()
        Return Self.maxTime_CachePolicy
    End Method
    

    Method setMaxTime(maxTime:Long)
        Self.maxTime_CachePolicy = maxTime
    End Method
    

    Method getMaxSize:Long()
        Return Self.maxSize_CachePolicy
    End Method
    

    Method setMaxSize(maxSize:Long)
        Self.maxSize_CachePolicy = maxSize
    End Method
    

    Method getName:String()
        Return Self.name_CachePolicy
    End Method
End Type

Type CachePolicy_S
    Global jinst:CachePolicy_S

    Function jc:CachePolicy_S()
        If jinst = Null Then
            jinst = New CachePolicy_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

