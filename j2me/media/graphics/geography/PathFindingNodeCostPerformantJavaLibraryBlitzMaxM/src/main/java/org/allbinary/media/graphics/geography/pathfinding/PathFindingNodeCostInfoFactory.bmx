' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingNodeCostInfoFactoryBase BasicGeographicMap GeographicMapCellPosition Exception GeographicMapCellType RaceTrackGeographicMapCellType

Type PathFindingNodeCostInfoFactory Extends PathFindingNodeCostInfoFactoryBase
    

    Method jinit_PathFindingNodeCostInfoFactory:PathFindingNodeCostInfoFactory(max:Int)
        Self.jinit_PathFindingNodeCostInfoFactoryBase()
        Return Self
    End Method
    

    Method create(geographicMapInterface:BasicGeographicMap, goingToGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition, costFromStart:Long, costToEnd:Long)
    End Method
    

    Method getTotalCost:Long(geographicMapInterface:BasicGeographicMap, comingFromGeographicMapCellPosition:GeographicMapCellPosition, geographicMapCellPosition_l:GeographicMapCellPosition)
        Local geographicMapCellType_l:GeographicMapCellType = geographicMapInterface.getCellTypeAt(comingFromGeographicMapCellPosition)
        Local geographicMapCellType2:GeographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition_l)
        Local raceTrackGeographicMapCellType_l:RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(geographicMapCellType_l)
        Local raceTrackGeographicMapCellType2:RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(geographicMapCellType2)
        Return (Long(raceTrackGeographicMapCellType_l.getTravelCost()) + Long(raceTrackGeographicMapCellType2.getTravelCost()))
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
End Type

