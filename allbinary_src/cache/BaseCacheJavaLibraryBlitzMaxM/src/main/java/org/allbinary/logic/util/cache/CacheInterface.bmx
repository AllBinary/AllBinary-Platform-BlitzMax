' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheableInterface Exception

Interface CacheInterface
    Method add(cacheableInterface_l:CacheableInterface)
    Method addArray(cacheableInterfaces:CacheableInterface[])
    Method clear()
End Interface

Type CacheInterface_S
    Global jinst:CacheInterface_S

    Function jc:CacheInterface_S()
        If jinst = Null Then
            jinst = New CacheInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

