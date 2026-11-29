' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses PathFinderGraphVisitorBase BasicGeographicMap SimpleWeightedGraph BasicArrayList Exception PathFindingNode GraphPath StringMaker

Type BasePathFinderGraphVisitor Extends PathFinderGraphVisitorBase
    Field geographicMapInterface:BasicGeographicMap
    Field edgeMinimum:Int
    Field minPathWeight:Int
    Field maxPathWeight:Int
    

    Method jinit_BasePathFinderGraphVisitor:BasePathFinderGraphVisitor(geographicMapInterface:BasicGeographicMap, edgeMinimum:Int, minPathWeight:Int, maxPathWeight:Int)
        Self.jinit_PathFinderGraphVisitorBase()
        Self.geographicMapInterface = geographicMapInterface
        Self.edgeMinimum = edgeMinimum
        Self.minPathWeight = minPathWeight
        Self.maxPathWeight = maxPathWeight
        Return Self
    End Method
    

    Method visit(graph:SimpleWeightedGraph, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
    End Method
    

    Method fixPath(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, pathList:BasicArrayList)
        If 1 Then
            Local index:Int = startPathFindingNodeList.size() - 1
            #jl1
            While index >= 0
            Local startPathFindingNode:PathFindingNode = PathFindingNode(startPathFindingNodeList.get(index))
            pathList.remove(startPathFindingNode.geographicMapCellPosition_t)
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition_t)
                index :- 1
            Wend
        End If
    End Method
    

    Method isValid:Int(graphPath_l:GraphPath)
        If ((graphPath_l.getEdgeList().size() > Self.edgeMinimum) And (graphPath_l.getWeight() < Long(Self.maxPathWeight))) And (graphPath_l.getWeight() > Long(Self.minPathWeight)) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method getInvalidReason:String(graphPath_l:GraphPath)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        If graphPath_l.getEdgeList().size() < Self.edgeMinimum Then
            stringBuffer.append("Ignoring Small: " + String(graphPath_l.getEdgeList().size()))
        End If
        If graphPath_l.getWeight() <= Long(Self.minPathWeight) Then
            stringBuffer.append(" Low Weighted Path: " + String(graphPath_l.getWeight()))
        End If
        If graphPath_l.getWeight() >= Long(Self.maxPathWeight) Then
            stringBuffer.append(" To High Weighted Path: " + String(graphPath_l.getWeight()))
        End If
        Return stringBuffer.toString()
    End Method
End Type

Type BasePathFinderGraphVisitor_S
    Global jinst:BasePathFinderGraphVisitor_S

    Function jc:BasePathFinderGraphVisitor_S()
        If jinst = Null Then
            jinst = New BasePathFinderGraphVisitor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

