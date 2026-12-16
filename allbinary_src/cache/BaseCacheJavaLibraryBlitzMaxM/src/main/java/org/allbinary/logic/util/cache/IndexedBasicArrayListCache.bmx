' Generated Code Do Not Modify
' package org.allbinary.logic.util.cache
' juses BaseBasicArrayListCache CacheInterface Exception CommonStrings CacheableInterface

Type IndexedBasicArrayListCache Extends BaseBasicArrayListCache Implements CacheInterface
    Field commonStrings_t:CommonStrings
    Field size_IndexedBasicArrayListCache:Int
    Field index:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_IndexedBasicArrayListCache()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.size_IndexedBasicArrayListCache = 0
        Self.index = 0
    End Method
    

    Method jinit_IndexedBasicArrayListCache:IndexedBasicArrayListCache()
        Self.jinit_BaseBasicArrayListCache()
        Self.jfields_IndexedBasicArrayListCache()
        Return Self
    End Method
    

    Method init(size:Int)
        If Self.size_IndexedBasicArrayListCache < size Then
            Self.list_t.ensureCapacity(size)
            If 1 Then
                Local index:Int = size - 1
                #jl1
                While index >= Self.size_IndexedBasicArrayListCache
                Self.addDefault()
                    index :- 1
                Wend
            End If
            Self.size_IndexedBasicArrayListCache = size
        End If
    End Method
    

    Method getAt:Object(index:Int)
        Return Self.list_t.objectArray[index]
    End Method
    

    Method addDefault()
    End Method
    

    Method addObject(anyType:Object)
        Self.list_t.add(anyType)
    End Method
    

    Method add(cacheableInterface_l:CacheableInterface)
        Self.list_t.add(cacheableInterface_l)
    End Method
    

    Method addArray(cacheableInterfaces:CacheableInterface[])
        Throw New Exception.jinit_Exception("No Imple")
    End Method
    

    Method clear()
        Self.index = 0
    End Method
End Type

Type IndexedBasicArrayListCache_S
    Global jinst:IndexedBasicArrayListCache_S

    Function jc:IndexedBasicArrayListCache_S()
        If jinst = Null Then
            jinst = New IndexedBasicArrayListCache_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function createCache:IndexedBasicArrayListCache(size:Int)
        Local indexedBasicArrayListCache_l:IndexedBasicArrayListCache = New IndexedBasicArrayListCache.jinit_IndexedBasicArrayListCache()
        indexedBasicArrayListCache_l.init(size)
        Return indexedBasicArrayListCache_l
    End Function
End Type

