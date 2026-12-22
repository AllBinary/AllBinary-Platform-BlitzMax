' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses BasicGeographicMap SmallIntegerSingletonFactory BasicColorFactory GeographicMapCellPositionBaseFactory RaceTrackInfo RaceTrackData AllBinaryTiledLayerFactoryInterface GeographicMapCellPositionFactoryInterface GeographicMapCellTypeFactory Exception

Type BasicGeographicMapFactory Extends JObject

    Method jinit_BasicGeographicMapFactory:BasicGeographicMapFactory()
        Return Self
    End Method
    

    Method getInstance:BasicGeographicMap(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData, tiledLayerFactoryInterface:AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface_l:GeographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory)
        Local jhaN69610:JInteger = SmallIntegerSingletonFactory_S.getInstance().getAt((raceTrackInfo_l.getId().intValue() + 100) + 1); Local jhaN69679:String = raceTrackInfo_l.getName(); Local jhaN69695:Int[] = raceTrackData_l.getCellTypeIdToGeographicMapCellTypeArray(); Local jhaN69711:AllBinaryTiledLayer = tiledLayerFactoryInterface.getMiniInstance(raceTrackData_l); Local jhaN69738:BasicColor = BasicColorFactory_S.getInstance().CLEAR_COLOR; Local jhaN69762:BasicColor = BasicColorFactory_S.getInstance().CLEAR_COLOR; Return New BasicGeographicMap.jinit_BasicGeographicMap(jhaN69610, jhaN69679, jhaN69695, jhaN69711, jhaN69738, jhaN69762, geographicMapCellPositionFactoryInterface_l, New GeographicMapCellPositionBaseFactory.jinit_GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory_l)
    End Method
End Type

Type BasicGeographicMapFactory_S
    Global jinst:BasicGeographicMapFactory_S

    Function jc:BasicGeographicMapFactory_S()
        If jinst = Null Then
            jinst = New BasicGeographicMapFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

