' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapCellTypeFactory CommonStrings RaceTrackGeographicMapCellType PathFindingNodeCostInfoData

Type EmptyRaceRaceTrackGeographicMapCellTypeFactory Extends RaceTrackGeographicMapCellTypeFactory
    

    Method jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory:EmptyRaceRaceTrackGeographicMapCellTypeFactory()
        Self.jinit_RaceTrackGeographicMapCellTypeFactory()
        Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
        Self.EMPTY_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType(commonStrings_l.EMPTY, 0, PathFindingNodeCostInfoData_S.getInstance().MAX_NODE_COST, 1)
        Self.EASY_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Easy", 19, 1, 0)
        Self.FINISH_LINE_ROAD_CELL_TYPE = Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        Return Self
    End Method
End Type

Type EmptyRaceRaceTrackGeographicMapCellTypeFactory_S
    Global jinst:EmptyRaceRaceTrackGeographicMapCellTypeFactory_S
    Field instanceC:EmptyRaceRaceTrackGeographicMapCellTypeFactory

    Function jc:EmptyRaceRaceTrackGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New EmptyRaceRaceTrackGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New EmptyRaceRaceTrackGeographicMapCellTypeFactory.jinit_EmptyRaceRaceTrackGeographicMapCellTypeFactory()
    End Method
    

    Function getInstance:EmptyRaceRaceTrackGeographicMapCellTypeFactory()
        Return EmptyRaceRaceTrackGeographicMapCellTypeFactory_S.jc().instanceC
    End Function
End Type

