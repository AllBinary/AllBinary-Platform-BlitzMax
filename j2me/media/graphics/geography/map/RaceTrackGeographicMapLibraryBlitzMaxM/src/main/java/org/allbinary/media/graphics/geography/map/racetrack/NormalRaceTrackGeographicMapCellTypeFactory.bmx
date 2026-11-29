' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapCellTypeFactory EmptyRaceRaceTrackGeographicMapCellTypeFactory

Type NormalRaceTrackGeographicMapCellTypeFactory Extends RaceTrackGeographicMapCellTypeFactory
    

    Method jinit_NormalRaceTrackGeographicMapCellTypeFactory:NormalRaceTrackGeographicMapCellTypeFactory()
        Self.jinit_RaceTrackGeographicMapCellTypeFactory()
        Self.EMPTY_CELL_TYPE = EmptyRaceRaceTrackGeographicMapCellTypeFactory_S.getInstance().EMPTY_CELL_TYPE
        Self.EASY_CELL_TYPE = Self.EMPTY_CELL_TYPE
        Self.FINISH_LINE_ROAD_CELL_TYPE = Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        Return Self
    End Method
End Type

Type NormalRaceTrackGeographicMapCellTypeFactory_S
    Global jinst:NormalRaceTrackGeographicMapCellTypeFactory_S
    Field instanceC:NormalRaceTrackGeographicMapCellTypeFactory

    Function jc:NormalRaceTrackGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New NormalRaceTrackGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New NormalRaceTrackGeographicMapCellTypeFactory.jinit_NormalRaceTrackGeographicMapCellTypeFactory()
    End Method
    

    Function getInstance:NormalRaceTrackGeographicMapCellTypeFactory()
        Return NormalRaceTrackGeographicMapCellTypeFactory_S.jc().instanceC
    End Function
End Type

