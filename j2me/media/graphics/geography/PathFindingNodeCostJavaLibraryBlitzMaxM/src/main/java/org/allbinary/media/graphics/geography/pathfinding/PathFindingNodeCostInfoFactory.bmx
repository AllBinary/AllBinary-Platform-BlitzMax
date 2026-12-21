' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingNodeCostInfoFactoryBase PathFindingNodeCostInfo BasicGeographicMap GeographicMapCellPosition Exception

Type PathFindingNodeCostInfoFactory Extends PathFindingNodeCostInfoFactoryBase
    Field pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory:PathFindingNodeCostInfo[][]
    

    Method jinit_PathFindingNodeCostInfoFactory:PathFindingNodeCostInfoFactory(max:Int)
        Self.jinit_PathFindingNodeCostInfoFactoryBase()
        Self.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory = PathFindingNodeCostInfoFactory_S.jnewArray2_PathFindingNodeCostInfo(max, max)
        Return Self
    End Method
    

    Method create(geographicMapInterface:BasicGeographicMap, goingToGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
        Self.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition_l, costFromStart, costToEnd)
    End Method
    

    Method getInstance:PathFindingNodeCostInfo(goingToGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
        Local pathFindingNodeCostInfo_l:PathFindingNodeCostInfo = Self.getInstance(goingToGeographicMapCellPosition, geographicMapCellPosition_l)
        If pathFindingNodeCostInfo_l = Null Then
            pathFindingNodeCostInfo_l = New PathFindingNodeCostInfo.jinit_PathFindingNodeCostInfo(costFromStart, costToEnd)
            pathFindingNodeCostInfo_l.setCalculatedTotalCost()
            JR.asetO(PathFindingNodeCostInfo[](JR.agetO(Self.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory, geographicMapCellPosition_l.getId())), goingToGeographicMapCellPosition.getId(), pathFindingNodeCostInfo_l)
        Else
            pathFindingNodeCostInfo_l.setCostFromStart(costFromStart)
            pathFindingNodeCostInfo_l.setCostToEnd(costToEnd)
            pathFindingNodeCostInfo_l.setCalculatedTotalCost()
        End If
        Return pathFindingNodeCostInfo_l
    End Method
    

    Method getInstance:PathFindingNodeCostInfo(goingToFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
        Return PathFindingNodeCostInfo(JR.agetO(PathFindingNodeCostInfo[](JR.agetO(Self.pathFindingNodeCostInfoAdjacencyList_PathFindingNodeCostInfoFactory, geographicMapCellPosition_l.getId())), goingToFromGeographicMapCellPosition.getId()))
    End Method
    

    Method getTotalCost:Long(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
        Return Self.getInstance(comingFromGeographicMapCellPosition, geographicMapCellPosition_l).totalCostP
    End Method
End Type

Type PathFindingNodeCostInfoFactory_S
    Global jinst:PathFindingNodeCostInfoFactory_S

    Function jc:PathFindingNodeCostInfoFactory_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method

    Function jnewArray2_PathFindingNodeCostInfo:PathFindingNodeCostInfo[][](a:Int, b:Int)
        Local result:PathFindingNodeCostInfo[][] = New PathFindingNodeCostInfo[][a]
        For Local i:Int = 0 Until a
            result[i] = New PathFindingNodeCostInfo[b]
        Next
        Return result
    End Function
End Type

