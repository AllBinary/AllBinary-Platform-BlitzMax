' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapCellTypeFactory EmptyRaceRaceTrackGeographicMapCellTypeFactory

Type CloseLoopRaceTrackGeographicMapCellTypeFactory Extends RaceTrackGeographicMapCellTypeFactory
    

    Method jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory:CloseLoopRaceTrackGeographicMapCellTypeFactory()
        Self.jinit_RaceTrackGeographicMapCellTypeFactory()
        Self.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory_S.getInstance().EMPTY_CELL_TYPE
        Self.EASY_CELL_TYPE = Self.EMPTY_CELL_TYPE
        Self.FINISH_LINE_ROAD_CELL_TYPE = Self.START_LINE_ROAD_CELL_TYPE
        Return Self
    End Method
End Type

Type CloseLoopRaceTrackGeographicMapCellTypeFactory_S
    Global jinst:CloseLoopRaceTrackGeographicMapCellTypeFactory_S
    Field instanceC:CloseLoopRaceTrackGeographicMapCellTypeFactory

    Function jc:CloseLoopRaceTrackGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New CloseLoopRaceTrackGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New CloseLoopRaceTrackGeographicMapCellTypeFactory.jinit_CloseLoopRaceTrackGeographicMapCellTypeFactory()
    End Method
    

    Function getInstance:CloseLoopRaceTrackGeographicMapCellTypeFactory()
        Return CloseLoopRaceTrackGeographicMapCellTypeFactory_S.jc().instanceC
    End Function
End Type

