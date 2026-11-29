' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathGeneratorInterface Exception BasicArrayList BasicGeographicMap PathFindingInfo RuntimeException GeographicMapCellHistory GeographicPathFinderBase MultipassState

Type PathGenerator Extends JObject Implements PathGeneratorInterface
    

    Method jinit_PathGenerator:PathGenerator()
        Return Self
    End Method
    

    Method init(geographicMapInterface:Object, totalPaths:Int)
    End Method
    

    Method getInstanceNoCache:BasicArrayList(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, totalPaths:Int)
        Local geographicMapCellPositionBasicArrayList:BasicArrayList = Self.create(geographicMapInterface, pathFindingInfo_l, totalPaths)
        Return geographicMapCellPositionBasicArrayList
    End Method
    

    Method createList:BasicArrayList(geographicMapInterface:BasicGeographicMap, geographicMapCellHistory_l:GeographicMapCellHistory, pathFindingInfo_l:PathFindingInfo, totalPaths:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method create:BasicArrayList(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, totalPaths:Int)
        Local startPathFindingNodeList:BasicArrayList = pathFindingInfo_l.getStartPathFindingNodeList()
        Local endPathFindingNodeList:BasicArrayList = pathFindingInfo_l.getEndPathFindingNodeList()
        Local geographicPathFinderInterface:GeographicPathFinderBase = pathFindingInfo_l.getPathFinder()
        Local geographicMapCellPositionBasicArrayList:BasicArrayList = geographicPathFinderInterface.searchTotalPath(startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        Return geographicMapCellPositionBasicArrayList
    End Method
    

    Method createN:BasicArrayList(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, totalPaths:Int, multipassState_l:MultipassState)
        Local startPathFindingNodeList:BasicArrayList = pathFindingInfo_l.getStartPathFindingNodeList()
        Local endPathFindingNodeList:BasicArrayList = pathFindingInfo_l.getEndPathFindingNodeList()
        Local geographicPathFinderInterface:GeographicPathFinderBase = pathFindingInfo_l.getPathFinder()
        Local geographicMapCellPositionBasicArrayList:BasicArrayList = geographicPathFinderInterface.searchTotalPathN(startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState_l)
        Return geographicMapCellPositionBasicArrayList
    End Method
    

    Method isValid:Int(pathList:BasicArrayList, geographicMapCellHistory_l:GeographicMapCellHistory)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type PathGenerator_S
    Global jinst:PathGenerator_S
    Field SINGLETON:PathGenerator

    Function jc:PathGenerator_S()
        If jinst = Null Then
            jinst = New PathGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PathGenerator.jinit_PathGenerator()
    End Method
    

    Function getInstance:PathGenerator()
        Return PathGenerator_S.jc().SINGLETON
    End Function
End Type

