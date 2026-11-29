' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses Exception AutomaticCacheInterface CacheableInterfaceFactoryInterface CacheType CachePolicy

Type AutomaticCacheInterfaceFactory Extends JObject
    

    Method jinit_AutomaticCacheInterfaceFactory:AutomaticCacheInterfaceFactory()
        Return Self
    End Method
End Type

Type AutomaticCacheInterfaceFactory_S
    Global jinst:AutomaticCacheInterfaceFactory_S

    Function jc:AutomaticCacheInterfaceFactory_S()
        If jinst = Null Then
            jinst = New AutomaticCacheInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:AutomaticCacheInterface(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface, cacheType_l:CacheType, cachePolicy_l:CachePolicy)
        Throw New Exception.jinit_Exception("No such " + cacheType_l.toString())
    End Function
End Type

