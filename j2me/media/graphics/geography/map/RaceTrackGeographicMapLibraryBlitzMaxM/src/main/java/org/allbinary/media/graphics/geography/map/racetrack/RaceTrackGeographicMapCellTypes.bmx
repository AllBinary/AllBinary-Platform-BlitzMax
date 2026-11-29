' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapCellType

Type RaceTrackGeographicMapCellTypes Extends JObject
    Field BOTTOM_LEFT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field TOP_LEFT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field TOP_RIGHT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field VERTICAL_STRAIGHT_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field START_LINE_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field DEFAULT_FINISH_LINE_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    

    Method jinit_RaceTrackGeographicMapCellTypes:RaceTrackGeographicMapCellTypes()
        Self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Bottom Left Turn", 1, 1, 0)
        Self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Bottom Right Turn", 2, 1, 0)
        Self.TOP_LEFT_TURN_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Top Left Turn", 3, 1, 0)
        Self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Top Right Turne", 4, 1, 0)
        Self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Horizontal Straight", 5, 1, 0)
        Self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Vertical Straight", 6, 1, 0)
        Self.START_LINE_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Start Line", 7, 1, 0)
        Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = New RaceTrackGeographicMapCellType.jinit_RaceTrackGeographicMapCellType("Finish Line", 8, 1, 0)
        Return Self
    End Method
End Type

Type RaceTrackGeographicMapCellTypes_S
    Global jinst:RaceTrackGeographicMapCellTypes_S
    Field instance:RaceTrackGeographicMapCellTypes

    Function jc:RaceTrackGeographicMapCellTypes_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMapCellTypes_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RaceTrackGeographicMapCellTypes.jinit_RaceTrackGeographicMapCellTypes()
    End Method
    

    Function getInstance:RaceTrackGeographicMapCellTypes()
        Return RaceTrackGeographicMapCellTypes_S.jc().instance
    End Function
End Type

