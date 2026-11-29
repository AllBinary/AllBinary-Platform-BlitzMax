' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses AbstractArrayListPool CacheableInterfaceFactoryInterface CacheableInterface Exception BasicArrayList BasicArrayListCacheable

Type BasicArrayListPool Extends AbstractArrayListPool
    

    Method jinit_BasicArrayListPool:BasicArrayListPool(cacheableInterfaceFactoryInterface_l:CacheableInterfaceFactoryInterface)
        Self.jinit_AbstractArrayListPool(cacheableInterfaceFactoryInterface_l)
        Return Self
    End Method
    

    Method clear()
        Self.buffers.clear()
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
    

    Method addAll(usedList:BasicArrayList)
        If 1 Then
            Local index:Int = usedList.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Local anyType:CacheableInterface = CacheableInterface(usedList.objectArray[index])
            Self.add(anyType)
            Wend
        End If
        usedList.clear()
    End Method
    

    Method releaseUsedBackToPool(usedList:BasicArrayList)
        If 1 Then
            Local index:Int = usedList.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Local list:BasicArrayListCacheable = BasicArrayListCacheable(usedList.objectArray[index])
            If list.size() = 0 Then
                usedList.removeAt(index)
                Self.add(list)
            End If
            Wend
        End If
    End Method
End Type

Type BasicArrayListPool_S
    Global jinst:BasicArrayListPool_S

    Function jc:BasicArrayListPool_S()
        If jinst = Null Then
            jinst = New BasicArrayListPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

