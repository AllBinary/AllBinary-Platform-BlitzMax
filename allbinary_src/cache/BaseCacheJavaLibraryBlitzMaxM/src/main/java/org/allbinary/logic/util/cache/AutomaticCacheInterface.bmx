' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheInterface CacheableInterface Exception

Interface AutomaticCacheInterface Extends CacheInterface
    Method get:CacheableInterface(key:Object)
End Interface

Type AutomaticCacheInterface_S
    Global jinst:AutomaticCacheInterface_S

    Function jc:AutomaticCacheInterface_S()
        If jinst = Null Then
            jinst = New AutomaticCacheInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

