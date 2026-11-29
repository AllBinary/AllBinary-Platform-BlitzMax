' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses BaseRaceTrackGeographicMap CustomMapGeneratorBase BasicGeographicMapFactory RaceTrackInfo RaceTrackData AllBinaryTiledLayerFactoryInterface GeographicMapCellPositionFactoryInterface GeographicMapCellPositionBaseFactory GeographicMapCellTypeFactory CustomMapGeneratorBaseFactory Exception StringMaker GeographicMapCellPosition

Type RaceTrackGeographicMap Extends BaseRaceTrackGeographicMap
    Field customMapGenerator_RaceTrackGeographicMap:CustomMapGeneratorBase
    

    Method jinit_RaceTrackGeographicMap:RaceTrackGeographicMap(raceTrackInfo_l:RaceTrackInfo, raceTrackData_l:RaceTrackData, tiledLayerFactoryInterface:AllBinaryTiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface_l:GeographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory_l:GeographicMapCellPositionBaseFactory, geographicMapCellTypeFactory_l:GeographicMapCellTypeFactory, customMapGeneratorBaseFactory_l:CustomMapGeneratorBaseFactory)
        Self.jinit_BaseRaceTrackGeographicMap(raceTrackInfo_l, raceTrackData_l, tiledLayerFactoryInterface.getInstance(raceTrackInfo_l, raceTrackData_l), New BasicGeographicMapFactory.jinit_BasicGeographicMapFactory().getInstance(raceTrackInfo_l, raceTrackData_l, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface_l, geographicMapCellTypeFactory_l), geographicMapCellPositionFactoryInterface_l, geographicMapCellPositionBaseFactory_l, geographicMapCellTypeFactory_l)
        Self.customMapGenerator_RaceTrackGeographicMap = customMapGeneratorBaseFactory_l.create(Self)
        Return Self
    End Method
    

    Method getCustomMapGenerator:CustomMapGeneratorBase()
        Return Self.customMapGenerator_RaceTrackGeographicMap
    End Method
    

    Method isValid:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local customMapArray:Int[][] = Self.customMapGenerator_RaceTrackGeographicMap.getCustomMapArray()
        If geographicMapCellPosition_l.getColumn() >= customMapArray[0].Length Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Column: ")
            stringBuffer.appendint(geographicMapCellPosition_l.getColumn())
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray[0].Length)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
            If geographicMapCellPosition_l.getColumn() = customMapArray[0].Length Then
                Return True
            Else
                Return False
            End If
        ElseIf geographicMapCellPosition_l.getRow() > customMapArray.Length Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Row: ")
            stringBuffer.appendint(geographicMapCellPosition_l.getRow())
            stringBuffer.append(" not in: ")
            stringBuffer.appendint(customMapArray.Length)
            Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
            If geographicMapCellPosition_l.getRow() = customMapArray.Length Then
                Return True
            Else
                Return False
            End If
        End If
        Return True
    End Method
End Type

Type RaceTrackGeographicMap_S
    Global jinst:RaceTrackGeographicMap_S

    Function jc:RaceTrackGeographicMap_S()
        If jinst = Null Then
            jinst = New RaceTrackGeographicMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

