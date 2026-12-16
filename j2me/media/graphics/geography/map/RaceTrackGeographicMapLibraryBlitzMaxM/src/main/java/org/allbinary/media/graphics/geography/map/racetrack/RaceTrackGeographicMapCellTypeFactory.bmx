' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses GeographicMapCellTypeFactory GeographicMapCellType RaceTrackGeographicMapCellType RaceTrackGeographicMapCellTypes

Type RaceTrackGeographicMapCellTypeFactory Extends GeographicMapCellTypeFactory
    Field EMPTY_CELL_TYPE:GeographicMapCellType
    Field EASY_CELL_TYPE:GeographicMapCellType
    Field BOTTOM_LEFT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field TOP_LEFT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field TOP_RIGHT_TURN_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field VERTICAL_STRAIGHT_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field START_LINE_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field DEFAULT_FINISH_LINE_ROAD_CELL_TYPE:RaceTrackGeographicMapCellType
    Field FINISH_LINE_ROAD_CELL_TYPE:GeographicMapCellType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackGeographicMapCellTypeFactory()
        Self.EMPTY_CELL_TYPE = New GeographicMapCellType.jinit_GeographicMapCellType(0, -1)
        Self.EASY_CELL_TYPE = Self.EMPTY_CELL_TYPE
        Self.FINISH_LINE_ROAD_CELL_TYPE = GeographicMapCellType_S.jc().NULL_GEOGRAPHIC_MAP_CELL_TYPE
    End Method
    

    Method jinit_RaceTrackGeographicMapCellTypeFactory:RaceTrackGeographicMapCellTypeFactory()
        Self.jinit_GeographicMapCellTypeFactory()
        Self.jfields_RaceTrackGeographicMapCellTypeFactory()
        Local raceTrackGeographicMapCellTypes_l:RaceTrackGeographicMapCellTypes = RaceTrackGeographicMapCellTypes(RaceTrackGeographicMapCellTypes_S.getInstance())
        Self.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        Self.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        Self.TOP_LEFT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.TOP_LEFT_TURN_ROAD_CELL_TYPE
        Self.TOP_RIGHT_TURN_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.TOP_RIGHT_TURN_ROAD_CELL_TYPE
        Self.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        Self.VERTICAL_STRAIGHT_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        Self.START_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.START_LINE_ROAD_CELL_TYPE
        Self.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE = raceTrackGeographicMapCellTypes_l.DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
        Return Self
    End Method
    

    Method getStartType:Int()
        Return Self.START_LINE_ROAD_CELL_TYPE.getType()
    End Method
    

    Method getEndType:Int()
        Return Self.FINISH_LINE_ROAD_CELL_TYPE.getType()
    End Method
    

    Method getEmptyType:Int()
        Return Self.EMPTY_CELL_TYPE.getType()
    End Method
    

    Method isPath:Int(cellType:GeographicMapCellType)
        If (cellType <> Self.EMPTY_CELL_TYPE) And (cellType <> Self.EASY_CELL_TYPE) Then
            Return True
        End If
        Return False
    End Method
End Type

Type RaceTrackGeographicMapCellTypeFactory_S
    Global jinst:RaceTrackGeographicMapCellTypeFactory_S
    Field instanceC:RaceTrackGeographicMapCellTypeFactory

    Function jc:RaceTrackGeographicMapCellTypeFactory_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMapCellTypeFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New RaceTrackGeographicMapCellTypeFactory.jinit_RaceTrackGeographicMapCellTypeFactory()
    End Method
    

    Function getInstance:RaceTrackGeographicMapCellTypeFactory()
        Return RaceTrackGeographicMapCellTypeFactory_S.jc().instanceC
    End Function
End Type

