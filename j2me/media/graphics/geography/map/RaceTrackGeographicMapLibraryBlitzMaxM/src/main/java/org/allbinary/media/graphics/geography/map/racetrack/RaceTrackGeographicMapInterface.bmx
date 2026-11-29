' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses GeographicMapInterface RaceTrackInfo RaceTrackData

Interface RaceTrackGeographicMapInterface Extends GeographicMapInterface
    Method getRaceTrackInfo:RaceTrackInfo()
    Method setRaceTrackInfo(aRaceTrackInfo:RaceTrackInfo)
    Method getRaceTrackData:RaceTrackData()
    Method setRaceTrackData(raceTrackData_l:RaceTrackData)
End Interface

Type RaceTrackGeographicMapInterface_S
    Global jinst:RaceTrackGeographicMapInterface_S

    Function jc:RaceTrackGeographicMapInterface_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMapInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

