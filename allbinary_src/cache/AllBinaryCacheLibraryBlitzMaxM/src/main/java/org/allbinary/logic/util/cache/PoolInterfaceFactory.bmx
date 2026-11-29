' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses Exception PoolInterface CacheableInterfaceFactoryInterface PoolType CachePolicy

Type PoolInterfaceFactory Extends JObject
    

    Method jinit_PoolInterfaceFactory:PoolInterfaceFactory()
        Return Self
    End Method
End Type

Type PoolInterfaceFactory_S
    Global jinst:PoolInterfaceFactory_S

    Function jc:PoolInterfaceFactory_S()
        If jinst = Null Then
            jinst = New PoolInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:PoolInterface(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface, poolType_l:PoolType, cachePolicy_l:CachePolicy)
        Throw New Exception.jinit_Exception("No Such PoolType: " + poolType_l.toString())
    End Function
End Type

