' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses CacheableInterfaceFactoryInterface BasicArrayListCacheable CacheableInterface Exception

Type BasicArrayListCacheableInterfaceFactory Extends JObject Implements CacheableInterfaceFactoryInterface

    Method jinit_BasicArrayListCacheableInterfaceFactory:BasicArrayListCacheableInterfaceFactory()
        Return Self
    End Method
    

    Method getInstance:CacheableInterface(key:Object)
        Return New BasicArrayListCacheable.jinit_BasicArrayListCacheable()
    End Method
End Type

Type BasicArrayListCacheableInterfaceFactory_S
    Global jinst:BasicArrayListCacheableInterfaceFactory_S

    Function jc:BasicArrayListCacheableInterfaceFactory_S()
        If jinst = Null Then
            jinst = New BasicArrayListCacheableInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

