' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BaseBasicArrayListCache BasicArrayListS BasicArrayList

Type BasicGeographicMapExtractedPathCacheFactory Extends BaseBasicArrayListCache
    Field maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory:Int
    Field maxPaths_BasicGeographicMapExtractedPathCacheFactory:Int
    

    Method jinit_BasicGeographicMapExtractedPathCacheFactory:BasicGeographicMapExtractedPathCacheFactory()
        Self.jinit_BaseBasicArrayListCache()
        Return Self
    End Method
    

    Method init(maxConcurrentPaths:Int, maxPaths:Int)
        If maxConcurrentPaths <> Self.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory Then
            If 1 Then
                Local index:Int = maxConcurrentPaths
                #jl1
                While index >= Self.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory
                Self.list_t.add(New BasicArrayListS.jinit_BasicArrayListS(maxPaths))
                    index :- 1
                Wend
            End If
            Self.maxConcurrentPaths_BasicGeographicMapExtractedPathCacheFactory = maxConcurrentPaths
        End If
        Self.maxPaths_BasicGeographicMapExtractedPathCacheFactory = maxPaths
    End Method
    

    Method getPath:BasicArrayList()
        If Self.list_t.size() > 0 Then
            Return BasicArrayList(Self.list_t.removeAt(0))
        Else
            Return New BasicArrayListS.jinit_BasicArrayListS(Self.maxPaths_BasicGeographicMapExtractedPathCacheFactory)
        End If
        Return Null
    End Method
    

    Method release_(list:BasicArrayList)
        list.clear()
        Self.list_t.add(list)
    End Method
End Type

Type BasicGeographicMapExtractedPathCacheFactory_S
    Global jinst:BasicGeographicMapExtractedPathCacheFactory_S
    Field instance:BasicGeographicMapExtractedPathCacheFactory

    Function jc:BasicGeographicMapExtractedPathCacheFactory_S()
        If jinst = Null Then
            jinst = New BasicGeographicMapExtractedPathCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicGeographicMapExtractedPathCacheFactory.jinit_BasicGeographicMapExtractedPathCacheFactory()
    End Method
    

    Function getInstance:BasicGeographicMapExtractedPathCacheFactory()
        Return BasicGeographicMapExtractedPathCacheFactory_S.jc().instance
    End Function
End Type

