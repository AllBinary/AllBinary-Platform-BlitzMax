' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses BasicGeographicMap GeographicMapCellPosition Exception

Interface PathFindingNodeCostInfoFactoryBaseInterface
    Method create(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
    Method getTotalCost:Long(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
End Interface

Type PathFindingNodeCostInfoFactoryBaseInterface_S
    Global jinst:PathFindingNodeCostInfoFactoryBaseInterface_S

    Function jc:PathFindingNodeCostInfoFactoryBaseInterface_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfoFactoryBaseInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

