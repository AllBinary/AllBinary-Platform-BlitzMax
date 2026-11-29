' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses PoolInterface CommonStrings BasicArrayListD BasicArrayList CacheableInterfaceFactoryInterface Exception CacheableInterface

Type AbstractArrayListPool Extends JObject Implements PoolInterface
    Field commonStrings_t:CommonStrings
    Field buffers:BasicArrayList
    Field cacheableInterfaceFactoryInterface_t:CacheableInterfaceFactoryInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbstractArrayListPool()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.buffers = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_AbstractArrayListPool:AbstractArrayListPool(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface)
        Self.jfields_AbstractArrayListPool()
        Self.cacheableInterfaceFactoryInterface_t = cacheableInterfaceFactoryInterface_l
        Return Self
    End Method
    

    Method clear()
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method remove:CacheableInterface(key:Object)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method add(cacheableInterface_l:CacheableInterface)
        Self.buffers.add(cacheableInterface_l)
    End Method
    

    Method addArray(cacheableInterfaces:CacheableInterface[])
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < cacheableInterfaces.Length
            Self.buffers.add(cacheableInterfaces[index])
                index :+ 1
            Wend
        End If
    End Method
End Type

Type AbstractArrayListPool_S
    Global jinst:AbstractArrayListPool_S

    Function jc:AbstractArrayListPool_S()
        If jinst = Null Then
            jinst = New AbstractArrayListPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

