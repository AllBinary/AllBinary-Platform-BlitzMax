' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheableInterface Exception

Interface CacheableInterfaceFactoryInterface
    Method getInstance:CacheableInterface(key:Object)
End Interface

Type CacheableInterfaceFactoryInterface_S
    Global jinst:CacheableInterfaceFactoryInterface_S

    Function jc:CacheableInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New CacheableInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

