' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingNodeCostInfoFactoryBaseInterface PathFindingNodeCostInfo GeographicMapCellPosition Exception

Interface PathFindingNodeCostInfoFactoryInterface Extends PathFindingNodeCostInfoFactoryBaseInterface
    Method getInstance:PathFindingNodeCostInfo(comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
    Method getInstance:PathFindingNodeCostInfo(comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
    Method getTotalCost:Long(comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
End Interface

Type PathFindingNodeCostInfoFactoryInterface_S
    Global jinst:PathFindingNodeCostInfoFactoryInterface_S

    Function jc:PathFindingNodeCostInfoFactoryInterface_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfoFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

