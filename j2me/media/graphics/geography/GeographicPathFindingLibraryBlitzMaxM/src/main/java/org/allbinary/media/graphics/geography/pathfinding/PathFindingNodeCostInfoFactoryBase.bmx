' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingNodeCostInfoFactoryBaseInterface RuntimeException BasicGeographicMap GeographicMapCellPosition Exception

Type PathFindingNodeCostInfoFactoryBase Extends JObject Implements PathFindingNodeCostInfoFactoryBaseInterface

    Method jinit_PathFindingNodeCostInfoFactoryBase:PathFindingNodeCostInfoFactoryBase()
        Return Self
    End Method
    

    Method create(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getTotalCost:Long(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type PathFindingNodeCostInfoFactoryBase_S
    Global jinst:PathFindingNodeCostInfoFactoryBase_S
    Field NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE:PathFindingNodeCostInfoFactoryBase

    Function jc:PathFindingNodeCostInfoFactoryBase_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfoFactoryBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE = New PathFindingNodeCostInfoFactoryBase.jinit_PathFindingNodeCostInfoFactoryBase()
    End Method
End Type

