' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapInterfaceFactoryInterface Exception

Interface MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface Extends RaceTrackGeographicMapInterfaceFactoryInterface
    Method getFirstWaveWithTrack:Int(track:Int)
    Method getTotalTracks:Int()
    Method getTotalLevels:Int()
End Interface

Type MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_S
    Global jinst:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_S

    Function jc:MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New MultiLevelRaceTrackGeographicMapInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

