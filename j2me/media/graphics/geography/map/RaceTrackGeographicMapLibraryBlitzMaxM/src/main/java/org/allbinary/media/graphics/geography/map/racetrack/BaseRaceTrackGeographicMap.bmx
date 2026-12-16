' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses BasicGeographicMap RaceTrackGeographicMapInterface LogUtil RaceTrackInfo RaceTrackData AllBinaryTiledLayer StringMaker CommonStrings Exception GeographicMapCellPositionFactoryInterface GeographicMapCellPositionBaseFactory GeographicMapCellTypeFactory JInteger GeographicMapCellType GeographicMapCellPosition BasicColor

Type BaseRaceTrackGeographicMap Extends BasicGeographicMap Implements RaceTrackGeographicMapInterface
    Field logUtil_t:LogUtil
    Field raceTrackInfo_BaseRaceTrackGeographicMap_t:RaceTrackInfo
    Field raceTrackData_BaseRaceTrackGeographicMap_t:RaceTrackData
    Field miniGeographicMap_BaseRaceTrackGeographicMap:BasicGeographicMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BaseRaceTrackGeographicMap()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BaseRaceTrackGeographicMap:BaseRaceTrackGeographicMap(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData, tiledLayer:AllBinaryTiledLayer, miniGeographicMap:BasicGeographicMap, geographicMapCellPositionFactoryInterface_l:GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory_l:GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory)
        Self.jinit_BasicGeographicMap(raceTrackInfo_l.getId(), raceTrackInfo_l.getName(), raceTrackData_l.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo_l.getForegroundBasicColor(), raceTrackInfo_l.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface_l, geographicMapCellPositionBaseFactory_l, geographicMapCellTypeFactory_l)
        Self.jfields_BaseRaceTrackGeographicMap()
        Self.raceTrackInfo_BaseRaceTrackGeographicMap_t = raceTrackInfo_l
        Self.raceTrackData_BaseRaceTrackGeographicMap_t = raceTrackData_l
        Self.miniGeographicMap_BaseRaceTrackGeographicMap = miniGeographicMap
        Local miniTiledLayer:AllBinaryTiledLayer = Self.miniGeographicMap_BaseRaceTrackGeographicMap.getAllBinaryTiledLayer()
        If miniTiledLayer.getColumns() <> Self.getGeographicMapCellPositionFactory().getColumns() Then
            Local error:String = New StringMaker.jinit_StringMaker().append("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append(" != ").appendint(Self.getGeographicMapCellPositionFactory().getColumns()).toString()
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.putF(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t)
            Throw New Exception.jinit_Exception(error)
        End If
        If miniTiledLayer.getRows() <> Self.getGeographicMapCellPositionFactory().getRows() Then
            Local error:String = "RaceTrackMap has incorrect Mini Map rows"
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.putF(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t)
            Throw New Exception.jinit_Exception(error)
        End If
        Return Self
    End Method
    

    Method getRaceTrackInfo:RaceTrackInfo()
        Return Self.raceTrackInfo_BaseRaceTrackGeographicMap_t
    End Method
    

    Method setRaceTrackInfo(aRaceTrackInfo:RaceTrackInfo)
        Self.raceTrackInfo_BaseRaceTrackGeographicMap_t = aRaceTrackInfo
    End Method
    

    Method setMiniBasicGeographicMap(miniBasicGeographicMap:BasicGeographicMap)
        Self.miniGeographicMap_BaseRaceTrackGeographicMap = miniBasicGeographicMap
    End Method
    

    Method getMiniBasicGeographicMap:BasicGeographicMap()
        Return Self.miniGeographicMap_BaseRaceTrackGeographicMap
    End Method
    

    Method getRaceTrackData:RaceTrackData()
        Return Self.raceTrackData_BaseRaceTrackGeographicMap_t
    End Method
    

    Method setRaceTrackData(raceTrackData_l:RaceTrackData)
        Self.raceTrackData_BaseRaceTrackGeographicMap_t = raceTrackData_l
    End Method
    

    Method getId:JInteger()
        Return Super.getId()
    End Method
    

    Method getName:String()
        Return Super.getName()
    End Method
    

    Method reset()
        Super.reset()
    End Method
    

    Method getAllBinaryTiledLayer:AllBinaryTiledLayer()
        Return Super.getAllBinaryTiledLayer()
    End Method
    

    Method getCellTypeFromMapCellTypeInt:Int(cellTypeId:Int)
        Return Super.getCellTypeFromMapCellTypeInt(cellTypeId)
    End Method
    

    Method getCellTypeAt:GeographicMapCellType(cellPosition:GeographicMapCellPosition)
        Return Super.getCellTypeAt(cellPosition)
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return Super.getForegroundBasicColor()
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Return Super.getBackgroundBasicColor()
    End Method
End Type

Type BaseRaceTrackGeographicMap_S
    Global jinst:BaseRaceTrackGeographicMap_S

    Function jc:BaseRaceTrackGeographicMap_S()
        If jinst = Null Then
            jinst = New BaseRaceTrackGeographicMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

