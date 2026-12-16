' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BaseBasicArrayListCache BasicArrayListS BasicArrayList BasicGeographicMapExtractedPathCacheFactory

Type BasicGeographicMapExtractedPathsCacheFactory Extends BaseBasicArrayListCache
    Field maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory:Int
    Field maxPaths_BasicGeographicMapExtractedPathsCacheFactory:Int
    

    Method jinit_BasicGeographicMapExtractedPathsCacheFactory:BasicGeographicMapExtractedPathsCacheFactory()
        Self.jinit_BaseBasicArrayListCache()
        Return Self
    End Method
    

    Method init(maxConcurrentPaths:Int, maxPaths:Int)
        If maxConcurrentPaths <> Self.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory Then
            If 1 Then
                Local index:Int = maxConcurrentPaths
                #jl1
                While index >= Self.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory
                Self.list_t.add(New BasicArrayListS.jinit_BasicArrayListS(maxPaths))
                    index :- 1
                Wend
            End If
            Self.maxConcurrentPaths_BasicGeographicMapExtractedPathsCacheFactory = maxConcurrentPaths
        End If
        Self.maxPaths_BasicGeographicMapExtractedPathsCacheFactory = maxPaths
    End Method
    

    Method getPaths:BasicArrayList()
        If Self.list_t.size() > 0 Then
            Return BasicArrayList(Self.list_t.removeAt(0))
        Else
            Return New BasicArrayListS.jinit_BasicArrayListS(Self.maxPaths_BasicGeographicMapExtractedPathsCacheFactory)
        End If
        Return Null
    End Method
    

    Method release_(list:BasicArrayList)
        If 1 Then
            Local index:Int = list.size() - 1
            #jl2
            While index >= 0
            BasicGeographicMapExtractedPathCacheFactory_S.getInstance().release_(BasicArrayList(list.get(index)))
                index :- 1
            Wend
        End If
        list.clear()
        Self.list_t.add(list)
    End Method
End Type

Type BasicGeographicMapExtractedPathsCacheFactory_S
    Global jinst:BasicGeographicMapExtractedPathsCacheFactory_S
    Field instance:BasicGeographicMapExtractedPathsCacheFactory

    Function jc:BasicGeographicMapExtractedPathsCacheFactory_S()
        If jinst = Null Then
            jinst = New BasicGeographicMapExtractedPathsCacheFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BasicGeographicMapExtractedPathsCacheFactory.jinit_BasicGeographicMapExtractedPathsCacheFactory()
    End Method
    

    Function getInstance:BasicGeographicMapExtractedPathsCacheFactory()
        Return BasicGeographicMapExtractedPathsCacheFactory_S.jc().instance
    End Function
End Type

