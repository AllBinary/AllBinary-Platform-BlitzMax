' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses BasePathFinderGraphVisitor LogUtil BasicGeographicMap SimpleWeightedGraph BasicArrayList Exception BasicGeographicMapCellPositionFactory AllBinaryTiledLayer PathFindingNode GeographicMapCellPosition CellPosition DefaultWeightedEdge RaceTrackGeographicMap BasicGeographicMapUtil GraphPath

Type PathFinderGraphHackVisitor Extends BasePathFinderGraphVisitor
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFinderGraphHackVisitor()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PathFinderGraphHackVisitor:PathFinderGraphHackVisitor(geographicMapInterface:BasicGeographicMap, edgeMinimum:Int, minPathWeight:Int, maxPathWeight:Int)
        Self.jinit_BasePathFinderGraphVisitor(geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        Self.jfields_PathFinderGraphHackVisitor()
        Return Self
    End Method
    

    Method visit(graph:SimpleWeightedGraph, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
        Self.fixStart(graph, startPathFindingNodeList)
        Self.fixEnd(graph, endPathFindingNodeList)
        Self.fixOverPassEdges(graph)
    End Method
    

    Method fixStart(graph:SimpleWeightedGraph, startPathFindingNodeList:BasicArrayList)
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = Self.geographicMapInterface.getGeographicMapCellPositionFactory()
        Local tiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface.getAllBinaryTiledLayer()
        If 1 Then
            Local index:Int = startPathFindingNodeList.size() - 1
            #jl1
            While index >= 0
            Local startPathFindingNode:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(index))
            Local geographicMapCellPosition_l:GeographicMapCellPosition = startPathFindingNode.geographicMapCellPosition_t
            Local column:Int = geographicMapCellPosition_l.getColumn()
            Local row:Int = geographicMapCellPosition_l.getRow()
            Local nextRow:Int = row + 1
            If tiledLayer.isOnTileLayer(column, nextRow) Then
                Local geographicMapCellPositionNeighbor:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, nextRow)
                graph.removeEdge(geographicMapCellPosition_l, geographicMapCellPositionNeighbor)
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method fixEnd(graph:SimpleWeightedGraph, endPathFindingNodeList:BasicArrayList)
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = Self.geographicMapInterface.getGeographicMapCellPositionFactory()
        Local tiledLayer:AllBinaryTiledLayer = Self.geographicMapInterface.getAllBinaryTiledLayer()
        If 1 Then
            Local index:Int = endPathFindingNodeList.size() - 1
            #jl2
            While index >= 0
            Local endPathFindingNode:PathFindingNode = PathFindingNode(endPathFindingNodeList.get(index))
            Local geographicMapCellPosition_l:GeographicMapCellPosition = endPathFindingNode.geographicMapCellPosition_t
            graph.addVertex(geographicMapCellPosition_l)
            Local column:Int = geographicMapCellPosition_l.getColumn()
            Local row:Int = geographicMapCellPosition_l.getRow()
            Local nextRow:Int = row + 1
            If tiledLayer.isOnTileLayer(column, nextRow) Then
                Local geographicMapCellPositionNeighbor:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, nextRow)
                graph.addEdge(geographicMapCellPosition_l, geographicMapCellPositionNeighbor)
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method fixOverPassEdges(graph:SimpleWeightedGraph)
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = Self.geographicMapInterface.getGeographicMapCellPositionFactory()
        Local raceTrackGeographicMap_l:RaceTrackGeographicMap = RaceTrackGeographicMap(Self.geographicMapInterface)
        Local CellPositionArray_l:CellPosition[] = raceTrackGeographicMap_l.getRaceTrackData().getOverPassGeographicMapCellPositionArray()
        If 1 Then
            Local index:Int = CellPositionArray_l.Length - 1
            #jl3
            While index >= 0
            Local overPassGeographicMapCellPosition:CellPosition = CellPositionArray_l[index]
            Self.logUtil_t.putF((("Fixing Over Pass: " + String(overPassGeographicMapCellPosition.getColumn())) + ", ") + String(overPassGeographicMapCellPosition.getRow()), Self, "fixOverPassEdges")
            Local underPassGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow())
            Local rightUnderPassGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() + 1, overPassGeographicMapCellPosition.getRow())
            Local leftUnderPassGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn() - 1, overPassGeographicMapCellPosition.getRow())
            graph.removeEdge(underPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            graph.removeEdge(underPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
            graph.addVertex(overPassGeographicMapCellPosition)
            graph.addEdge(overPassGeographicMapCellPosition, rightUnderPassGeographicMapCellPosition)
            graph.addEdge(overPassGeographicMapCellPosition, leftUnderPassGeographicMapCellPosition)
                index :- 1
            Wend
        End If
    End Method
    

    Method fixPath(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, pathList:BasicArrayList)
        If 1 Then
            Local index:Int = startPathFindingNodeList.size() - 1
            #jl4
            While index >= 0
            Local endPathFindingNode:PathFindingNode = PathFindingNode(endPathFindingNodeList.get(index))
            Local startPathFindingNode:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(index))
            If BasicGeographicMapUtil_S.getInstance().isSameCellPosition(startPathFindingNode.geographicMapCellPosition_t, endPathFindingNode.geographicMapCellPosition_t) Then
                If pathList.remove(endPathFindingNode.geographicMapCellPosition_t) Then
                    pathList.remove(startPathFindingNode.geographicMapCellPosition_t)
                    pathList.addAt(0, startPathFindingNode.geographicMapCellPosition_t)
                End If
            End If
                index :- 1
            Wend
        End If
        Self.removeOverPassEdges(pathList)
    End Method
    

    Method removeOverPassEdges(pathList:BasicArrayList)
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = Self.geographicMapInterface.getGeographicMapCellPositionFactory()
        Local raceTrackGeographicMap_l:RaceTrackGeographicMap = RaceTrackGeographicMap(Self.geographicMapInterface)
        Local CellPositionArray_l:CellPosition[] = raceTrackGeographicMap_l.getRaceTrackData().getOverPassGeographicMapCellPositionArray()
        If 1 Then
            Local index:Int = CellPositionArray_l.Length - 1
            #jl5
            While index >= 0
            Local overPassGeographicMapCellPosition:CellPosition = CellPositionArray_l[index]
            Local underPassGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPositionFactory.getAt(overPassGeographicMapCellPosition.getColumn(), overPassGeographicMapCellPosition.getRow())
            Local indexOf:Int = pathList.indexOf(overPassGeographicMapCellPosition)
            If indexOf <> -1 Then
                pathList.set(indexOf, underPassGeographicMapCellPosition)
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method isValid:Int(graphPath_l:GraphPath)
        If ((graphPath_l.getEdgeList().size() > Self.edgeMinimum) And (graphPath_l.getWeight() < Self.maxPathWeight)) And (graphPath_l.getWeight() > Self.minPathWeight) Then
            Return True
        Else
            Return False
        End If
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

