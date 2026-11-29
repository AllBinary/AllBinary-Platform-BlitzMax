' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses RaceTrackGeographicMapInterface RuntimeException JInteger AllBinaryTiledLayer ABLayer GeographicMapCellPosition Exception GeographicMapCellType BasicGeographicMapCellPositionFactory GeographicMapCellPositionFactoryInterface BasicColor RaceTrackInfo RaceTrackData

Type NullRaceTrackGeographicMap Extends JObject Implements RaceTrackGeographicMapInterface

    Method jinit_NullRaceTrackGeographicMap:NullRaceTrackGeographicMap()
        Return Self
    End Method
    

    Method getId:JInteger()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getName:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method reset()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getAllBinaryTiledLayer:AllBinaryTiledLayer()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellPositionsAt:Int(layer_l:ABLayer, currentCellPositionArray:GeographicMapCellPosition[][], cellPositionArray:GeographicMapCellPosition[][])
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellPositionAtXY:GeographicMapCellPosition(x:Int, y:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellPositionAtXYNoThrow:GeographicMapCellPosition(x:Int, y:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellTypeFromMapCellTypeInt:Int(cellTypeId:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellTypeAtXY:GeographicMapCellType(x:Int, y:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCellTypeAt:GeographicMapCellType(geographicMapCellPosition_l:GeographicMapCellPosition)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getGeographicMapCellPositionFactoryInterface:GeographicMapCellPositionFactoryInterface()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRaceTrackInfo:RaceTrackInfo()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setRaceTrackInfo(aRaceTrackInfo:RaceTrackInfo)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getRaceTrackData:RaceTrackData()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setRaceTrackData(raceTrackData_l:RaceTrackData)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type NullRaceTrackGeographicMap_S
    Global jinst:NullRaceTrackGeographicMap_S
    Field NULL_RACE_TRACK_GEOGRAPHIC_MAP:NullRaceTrackGeographicMap

    Function jc:NullRaceTrackGeographicMap_S()
        If jinst = Null Then
            jinst = New NullRaceTrackGeographicMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_RACE_TRACK_GEOGRAPHIC_MAP = New NullRaceTrackGeographicMap.jinit_NullRaceTrackGeographicMap()
    End Method
End Type

