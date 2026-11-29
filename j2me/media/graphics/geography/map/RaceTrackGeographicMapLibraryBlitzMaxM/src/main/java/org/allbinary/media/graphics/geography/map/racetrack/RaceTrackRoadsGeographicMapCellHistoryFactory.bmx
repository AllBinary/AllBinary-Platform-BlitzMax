' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses GeographicMapCellHistory

Type RaceTrackRoadsGeographicMapCellHistoryFactory Extends JObject
    

    Method jinit_RaceTrackRoadsGeographicMapCellHistoryFactory:RaceTrackRoadsGeographicMapCellHistoryFactory()
        Return Self
    End Method
End Type

Type RaceTrackRoadsGeographicMapCellHistoryFactory_S
    Global jinst:RaceTrackRoadsGeographicMapCellHistoryFactory_S
    Field geographicMapCellHistory_t:GeographicMapCellHistory

    Function jc:RaceTrackRoadsGeographicMapCellHistoryFactory_S()
        If jinst = Null Then
            jinst = New RaceTrackRoadsGeographicMapCellHistoryFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.geographicMapCellHistory_t = New GeographicMapCellHistory.jinit_GeographicMapCellHistory()
    End Method
    

    Function getInstance:GeographicMapCellHistory()
        Return RaceTrackRoadsGeographicMapCellHistoryFactory_S.jc().geographicMapCellHistory_t
    End Function
End Type

