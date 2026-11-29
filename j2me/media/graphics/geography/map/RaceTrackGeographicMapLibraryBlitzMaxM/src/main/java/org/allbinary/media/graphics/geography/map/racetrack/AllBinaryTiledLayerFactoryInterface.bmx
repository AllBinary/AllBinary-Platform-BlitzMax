' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses AllBinaryTiledLayer RaceTrackInfo RaceTrackData Exception

Interface AllBinaryTiledLayerFactoryInterface
    Method getInstance:AllBinaryTiledLayer(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData)
    Method getMiniInstance:AllBinaryTiledLayer(raceTrackData_l:RaceTrackData)
End Interface

Type AllBinaryTiledLayerFactoryInterface_S
    Global jinst:AllBinaryTiledLayerFactoryInterface_S

    Function jc:AllBinaryTiledLayerFactoryInterface_S()
        If jinst = Null Then
            jinst = New AllBinaryTiledLayerFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

