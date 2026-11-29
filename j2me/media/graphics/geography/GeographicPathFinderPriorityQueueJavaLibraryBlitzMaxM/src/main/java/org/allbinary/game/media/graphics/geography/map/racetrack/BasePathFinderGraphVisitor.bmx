' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses PathFinderGraphVisitorBase BasicGeographicMap BasicArrayList Exception PathFindingNode StringUtil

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
    

    Method visit(graph:Object, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
    End Method
    

    Method fixPath(startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList, pathList:BasicArrayList)
        Local startPathFindingNode:PathFindingNode
        If 1 Then
            Local index:Int = startPathFindingNodeList.size() - 1
            #jl1
            While index >= 0
            startPathFindingNode = PathFindingNode(startPathFindingNodeList.get(index))
            pathList.remove(startPathFindingNode.geographicMapCellPosition_t)
            pathList.addAt(0, startPathFindingNode.geographicMapCellPosition_t)
                index :- 1
            Wend
        End If
    End Method
    

    Method isValid:Int(graphPath:Object)
        Return False
    End Method
    

    Method getInvalidReason:String(graphPath:Object)
        Return StringUtil_S.getInstance().EMPTY_STRING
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

