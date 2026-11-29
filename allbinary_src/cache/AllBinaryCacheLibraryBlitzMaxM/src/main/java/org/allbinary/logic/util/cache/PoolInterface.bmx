' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheInterface CacheableInterface Exception

Interface PoolInterface Extends CacheInterface
    Method remove:CacheableInterface(key:Object)
End Interface

Type PoolInterface_S
    Global jinst:PoolInterface_S

    Function jc:PoolInterface_S()
        If jinst = Null Then
            jinst = New PoolInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

