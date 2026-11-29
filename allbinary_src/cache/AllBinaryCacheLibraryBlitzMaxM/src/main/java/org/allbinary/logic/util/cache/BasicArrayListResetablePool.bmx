' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses AbstractArrayListPool CacheableInterfaceFactoryInterface CacheableInterface Exception

Type BasicArrayListResetablePool Extends AbstractArrayListPool
    

    Method jinit_BasicArrayListResetablePool:BasicArrayListResetablePool(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface)
        Self.jinit_AbstractArrayListPool(cacheableInterfaceFactoryInterface_l)
        Return Self
    End Method
    

    Method clear()
    End Method
    

    Method remove:CacheableInterface(key:Object)
        Local size:Int = Self.buffers.size()
        If size > 0 Then
            Return CacheableInterface(Self.buffers.removeAt(size - 1))
        Else
            Return Self.cacheableInterfaceFactoryInterface_t.getInstance(key)
        End If
        Return Null
    End Method
End Type

Type BasicArrayListResetablePool_S
    Global jinst:BasicArrayListResetablePool_S

    Function jc:BasicArrayListResetablePool_S()
        If jinst = Null Then
            jinst = New BasicArrayListResetablePool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

