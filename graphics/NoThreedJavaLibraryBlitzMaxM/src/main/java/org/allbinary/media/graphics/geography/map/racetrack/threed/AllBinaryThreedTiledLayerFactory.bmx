' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack.threed
' juses Exception AllBinaryTiledLayer RaceTrackInfo RaceTrackData

Type AllBinaryThreedTiledLayerFactory Extends JObject

    Method jinit_AllBinaryThreedTiledLayerFactory:AllBinaryThreedTiledLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryTiledLayer(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData)
        Throw New Exception.jinit_Exception("No Threed")
    End Method
End Type

Type AllBinaryThreedTiledLayerFactory_S
    Global jinst:AllBinaryThreedTiledLayerFactory_S
    Field instance:AllBinaryThreedTiledLayerFactory

    Function jc:AllBinaryThreedTiledLayerFactory_S()
        If jinst = Null Then
            jinst = New AllBinaryThreedTiledLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AllBinaryThreedTiledLayerFactory.jinit_AllBinaryThreedTiledLayerFactory()
    End Method
    

    Function getInstance:AllBinaryThreedTiledLayerFactory()
        Return AllBinaryThreedTiledLayerFactory_S.jc().instance
    End Function
End Type

