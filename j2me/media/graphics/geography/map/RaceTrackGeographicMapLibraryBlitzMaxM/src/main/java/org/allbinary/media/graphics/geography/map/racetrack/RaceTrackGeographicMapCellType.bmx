' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses GeographicMapCellType

Type RaceTrackGeographicMapCellType Extends GeographicMapCellType
    Field name:String
    Field travelCost_RaceTrackGeographicMapCellType:Int
    

    Method jinit_RaceTrackGeographicMapCellType:RaceTrackGeographicMapCellType(name:String, type_:Int, travelCost:Int, reset:Int)
        Self.jinit_GeographicMapCellType(type_, reset)
        Self.name = name
        Self.travelCost_RaceTrackGeographicMapCellType = travelCost
        Return Self
    End Method
    

    Method getTravelCost:Int()
        Return Self.travelCost_RaceTrackGeographicMapCellType
    End Method
End Type

Type RaceTrackGeographicMapCellType_S
    Global jinst:RaceTrackGeographicMapCellType_S

    Function jc:RaceTrackGeographicMapCellType_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMapCellType_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

