' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMap JInteger Exception

Interface RaceTrackGeographicMapInterfaceFactoryInterface
    Method getLevelInstance:RaceTrackGeographicMap(id:JInteger)
    Method getTrackInstance:RaceTrackGeographicMap(id:JInteger)
End Interface

Type RaceTrackGeographicMapInterfaceFactoryInterface_S
    Global jinst:RaceTrackGeographicMapInterfaceFactoryInterface_S

    Function jc:RaceTrackGeographicMapInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMapInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

