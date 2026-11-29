' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses BasicGeographicMap SmallIntegerSingletonFactory BasicColorFactory GeographicMapCellPositionBaseFactory RaceTrackInfo RaceTrackData AllBinaryTiledLayerFactoryInterface GeographicMapCellPositionFactoryInterface GeographicMapCellTypeFactory Exception

Type BasicGeographicMapFactory Extends JObject

    Method jinit_BasicGeographicMapFactory:BasicGeographicMapFactory()
        Return Self
    End Method
    

    Method getInstance:BasicGeographicMap(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData, tiledLayerFactoryInterface:AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface_l:GeographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory)
        Return New BasicGeographicMap.jinit_BasicGeographicMap(SmallIntegerSingletonFactory_S.getInstance().getAt((raceTrackInfo_l.getId().intValue() + 100) + 1), raceTrackInfo_l.getName(), raceTrackData_l.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayerFactoryInterface.getMiniInstance(raceTrackData_l), BasicColorFactory_S.getInstance().CLEAR_COLOR, BasicColorFactory_S.getInstance().CLEAR_COLOR, geographicMapCellPositionFactoryInterface_l, New GeographicMapCellPositionBaseFactory.jinit_GeographicMapCellPositionBaseFactory(), geographicMapCellTypeFactory_l)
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

