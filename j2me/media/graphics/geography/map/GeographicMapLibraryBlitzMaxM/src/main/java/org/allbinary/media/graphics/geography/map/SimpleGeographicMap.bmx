' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses CommonStrings JInteger AllBinaryTiledLayer BasicColorFactory BasicColor Exception GeographicMapCellTypeFactory GeographicMapCellType GeographicMapCellPosition

Type SimpleGeographicMap Extends JObject
    Field commonStrings_t:CommonStrings
    Field id_SimpleGeographicMap:JInteger
    Field name_SimpleGeographicMap:String
    Field cellTypeIdToGeographicMapCellType:Int[]
    Field tiledLayer_SimpleGeographicMap:AllBinaryTiledLayer
    Field foregroundBasicColor_SimpleGeographicMap:BasicColor
    Field backgroundBasicColor_SimpleGeographicMap:BasicColor
    Field geographicMapCellTypeFactory_SimpleGeographicMap_t:GeographicMapCellTypeFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SimpleGeographicMap()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.foregroundBasicColor_SimpleGeographicMap = BasicColorFactory_S.getInstance().NULL_COLOR
        Self.backgroundBasicColor_SimpleGeographicMap = BasicColorFactory_S.getInstance().NULL_COLOR
        Self.geographicMapCellTypeFactory_SimpleGeographicMap_t = GeographicMapCellTypeFactory_S.getInstance()
    End Method
    

    Method jinit_SimpleGeographicMap:SimpleGeographicMap(id:JInteger, name:String, cellTypeIdToGeographicMapCellType:Int[], tiledLayer:AllBinaryTiledLayer, foregroundBasicColor:BasicColor, backgroundBasicColor:BasicColor)
        Self.jfields_SimpleGeographicMap()
        Self.id_SimpleGeographicMap = id
        Self.name_SimpleGeographicMap = name
        Self.cellTypeIdToGeographicMapCellType = cellTypeIdToGeographicMapCellType
        Self.tiledLayer_SimpleGeographicMap = tiledLayer
        Self.setBackgroundBasicColor(backgroundBasicColor)
        Self.setForegroundBasicColor(foregroundBasicColor)
        Return Self
    End Method
    

    Method getId:JInteger()
        Return Self.id_SimpleGeographicMap
    End Method
    

    Method getName:String()
        Return Self.name_SimpleGeographicMap
    End Method
    

    Method reset()
    End Method
    

    Method getAllBinaryTiledLayer:AllBinaryTiledLayer()
        Return Self.tiledLayer_SimpleGeographicMap
    End Method
    

    Method getCellTypeAt:GeographicMapCellType(cellPosition:GeographicMapCellPosition)
        Local i_column:Int = cellPosition.getColumn()
        Local i_row:Int = cellPosition.getRow()
        Local cellTypeId:Int = Self.tiledLayer_SimpleGeographicMap.getCell(i_column, i_row)
        If cellTypeId < 0 Then
            cellTypeId = Self.tiledLayer_SimpleGeographicMap.getAnimatedTile(cellTypeId)
        End If
        Return Self.geographicMapCellTypeFactory_SimpleGeographicMap_t.get(Self.cellTypeIdToGeographicMapCellType[cellTypeId])
    End Method
    

    Method getCellTypeFromMapCellTypeInt:Int(cellTypeId:Int)
        Return Self.cellTypeIdToGeographicMapCellType[cellTypeId]
    End Method
    

    Method getForegroundBasicColor:BasicColor()
        Return Self.foregroundBasicColor_SimpleGeographicMap
    End Method
    

    Method setForegroundBasicColor(foregroundBasicColor:BasicColor)
        Self.foregroundBasicColor_SimpleGeographicMap = foregroundBasicColor
    End Method
    

    Method getBackgroundBasicColor:BasicColor()
        Return Self.backgroundBasicColor_SimpleGeographicMap
    End Method
    

    Method setBackgroundBasicColor(backgroundBasicColor:BasicColor)
        Self.backgroundBasicColor_SimpleGeographicMap = backgroundBasicColor
    End Method
End Type

Type SimpleGeographicMap_S
    Global jinst:SimpleGeographicMap_S

    Function jc:SimpleGeographicMap_S()
        If jinst = Null Then
            jinst = New SimpleGeographicMap_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

