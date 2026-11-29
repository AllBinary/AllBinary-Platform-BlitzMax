' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses Exception CacheInterface CacheType CachePolicy

Type CacheInterfaceFactory Extends JObject
    

    Method jinit_CacheInterfaceFactory:CacheInterfaceFactory()
        Return Self
    End Method
End Type

Type CacheInterfaceFactory_S
    Global jinst:CacheInterfaceFactory_S

    Function jc:CacheInterfaceFactory_S()
        If jinst = Null Then
            jinst = New CacheInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:CacheInterface(cacheType_l:CacheType, cachePolicy_l:CachePolicy)
        Throw New Exception.jinit_Exception("No such " + cacheType_l.toString())
    End Function
End Type

