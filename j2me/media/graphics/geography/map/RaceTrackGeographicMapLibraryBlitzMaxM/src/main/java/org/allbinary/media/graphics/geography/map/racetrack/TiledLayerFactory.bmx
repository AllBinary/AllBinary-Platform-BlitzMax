' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses TiledLayer RaceTrackData

Type TiledLayerFactory Extends JObject

    Method jinit_TiledLayerFactory:TiledLayerFactory()
        Return Self
    End Method
    

    Method getInstance:TiledLayer(raceTrackData_l:RaceTrackData)
        Local mapArray:Int[][] = raceTrackData_l.getMapArray()
        Return New TiledLayer.jinit_TiledLayer(mapArray[0].Length, mapArray.Length, raceTrackData_l.getTileSetImage(), raceTrackData_l.getCellWidth(), raceTrackData_l.getCellHeight())
    End Method
    

    Method getMiniInstance:TiledLayer(raceTrackData_l:RaceTrackData)
        Local mapArray:Int[][] = raceTrackData_l.getMapArray()
        Return New TiledLayer.jinit_TiledLayer(mapArray[0].Length, mapArray.Length, raceTrackData_l.getMiniTileSetImage(), raceTrackData_l.getMiniCellWidth(), raceTrackData_l.getMiniCellHeight())
    End Method
End Type

Type TiledLayerFactory_S
    Global jinst:TiledLayerFactory_S

    Function jc:TiledLayerFactory_S()
        If jinst = Null Then
            jinst = New TiledLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

