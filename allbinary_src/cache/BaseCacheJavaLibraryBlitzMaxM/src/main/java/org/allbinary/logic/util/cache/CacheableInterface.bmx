' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses

Interface CacheableInterface
    Method getKey:Object()
End Interface

Type CacheableInterface_S
    Global jinst:CacheableInterface_S

    Function jc:CacheableInterface_S()
        If jinst = Null Then
            jinst = New CacheableInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

