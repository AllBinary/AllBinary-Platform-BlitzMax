' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses BasePathFinderGraphVisitor BasicGeographicMap BasicArrayList Exception

Type PathFinderGraphHackVisitor Extends BasePathFinderGraphVisitor
    

    Method jinit_PathFinderGraphHackVisitor:PathFinderGraphHackVisitor(geographicMapInterface:BasicGeographicMap, edgeMinimum:Int, minPathWeight:Int, maxPathWeight:Int)
        Self.jinit_BasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        Return Self
    End Method
    

    Method visit(graph:Object, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
        Self.fixStart(graph, startPathFindingNodeList)
        Self.fixEnd(graph, endPathFindingNodeList)
        Self.fixOverPassEdges(graph)
    End Method
    

    Method fixStart(graph:Object, startPathFindingNodeList:BasicArrayList)
    End Method
    

    Method fixEnd(graph:Object, endPathFindingNodeList:BasicArrayList)
    End Method
    

    Method fixOverPassEdges(graph:Object)
    End Method
    

    Method fixPath(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, pathList:BasicArrayList)
    End Method
    

    Method removeOverPassEdges(pathList:BasicArrayList)
    End Method
    

    Method isValid:Int(graphPath:Object)
        Return False
    End Method
End Type

Type PathFinderGraphHackVisitor_S
    Global jinst:PathFinderGraphHackVisitor_S

    Function jc:PathFinderGraphHackVisitor_S()
        If jinst = Null Then
            jinst = New PathFinderGraphHackVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

