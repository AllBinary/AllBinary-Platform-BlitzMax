' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses TiledLayer RaceTrackData

Type TiledLayerFactory Extends JObject

    Method jinit_TiledLayerFactory:TiledLayerFactory()
        Return Self
    End Method
    

    Method getInstance:TiledLayer(raceTrackData_l:RaceTrackData)
        Local mapArray:Int[][] = raceTrackData_l.getMapArray()
        Local jhaN67349:Image = raceTrackData_l.getTileSetImage(); Local jhaN67365:Int = raceTrackData_l.getCellWidth(); Return New TiledLayer.jinit_TiledLayer(mapArray[0].Length, mapArray.Length, jhaN67349, jhaN67365, raceTrackData_l.getCellHeight())
    End Method
    

    Method getMiniInstance:TiledLayer(raceTrackData_l:RaceTrackData)
        Local mapArray:Int[][] = raceTrackData_l.getMapArray()
        Local jhaN67562:Image = raceTrackData_l.getMiniTileSetImage(); Local jhaN67578:Int = raceTrackData_l.getMiniCellWidth(); Return New TiledLayer.jinit_TiledLayer(mapArray[0].Length, mapArray.Length, jhaN67562, jhaN67578, raceTrackData_l.getMiniCellHeight())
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

