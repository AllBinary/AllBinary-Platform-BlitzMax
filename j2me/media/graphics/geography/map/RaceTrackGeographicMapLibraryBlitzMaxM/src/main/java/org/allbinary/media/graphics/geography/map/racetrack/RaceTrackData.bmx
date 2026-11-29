' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses NullImage Image NullUtil CellPosition JInteger

Type RaceTrackData Extends JObject
    Field tileSetImage_RaceTrackData:Image
    Field miniTileSetImage_RaceTrackData:Image
    Field cellWidth_RaceTrackData:Int
    Field cellHeight_RaceTrackData:Int
    Field miniCellWidth_RaceTrackData:Int
    Field miniCellHeight_RaceTrackData:Int
    Field mapArray_RaceTrackData:Int[][]
    Field cellTypeIdToGeographicMapCellTypeArray_RaceTrackData:Int[]
    Field NO_OVER_PASSES_ARRAY_RaceTrackData:CellPosition[]
    Field overPassGeographicMapCellPositionArray_RaceTrackData:CellPosition[]
    Field id_RaceTrackData:JInteger

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackData()
        Self.tileSetImage_RaceTrackData = NullImage_S.jc().NULL_IMAGE
        Self.miniTileSetImage_RaceTrackData = NullImage_S.jc().NULL_IMAGE
        Self.cellWidth_RaceTrackData = 0
        Self.cellHeight_RaceTrackData = 0
        Self.miniCellWidth_RaceTrackData = 0
        Self.miniCellHeight_RaceTrackData = 0
        Self.mapArray_RaceTrackData = NullUtil_S.getInstance().NULL_INT_ARRAY_ARRAY
        Self.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = NullUtil_S.getInstance().NULL_INT_ARRAY
        Self.NO_OVER_PASSES_ARRAY_RaceTrackData = New CellPosition[0]
        Self.overPassGeographicMapCellPositionArray_RaceTrackData = Self.NO_OVER_PASSES_ARRAY_RaceTrackData
    End Method
    

    Method jinit_RaceTrackData:RaceTrackData(id:JInteger, cellWidth:Int, cellHeight:Int, miniCellWidth:Int, miniCellHeight:Int, cellTypeIdToGeographicMapCellTypeArray:Int[], mapArray:Int[][])
        Self.jfields_RaceTrackData()
        Self.id_RaceTrackData = id
        Self.cellWidth_RaceTrackData = cellWidth
        Self.cellHeight_RaceTrackData = cellHeight
        Self.miniCellWidth_RaceTrackData = miniCellWidth
        Self.miniCellHeight_RaceTrackData = miniCellHeight
        Self.mapArray_RaceTrackData = mapArray
        Self.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = cellTypeIdToGeographicMapCellTypeArray
        Return Self
    End Method
    

    Method setMapArray(mapArray:Int[][])
        Self.mapArray_RaceTrackData = mapArray
    End Method
    

    Method getMapArray:Int[][]()
        Return Self.mapArray_RaceTrackData
    End Method
    

    Method setCellTypeIdToGeographicMapCellTypeArray(cellTypeIdToGeographicMapCellTypeArray:Int[])
        Self.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData = cellTypeIdToGeographicMapCellTypeArray
    End Method
    

    Method getCellTypeIdToGeographicMapCellTypeArray:Int[]()
        Return Self.cellTypeIdToGeographicMapCellTypeArray_RaceTrackData
    End Method
    

    Method setCellWidth(cellWidth:Int)
        Self.cellWidth_RaceTrackData = cellWidth
    End Method
    

    Method getCellWidth:Int()
        Return Self.cellWidth_RaceTrackData
    End Method
    

    Method setCellHeight(cellHeight:Int)
        Self.cellHeight_RaceTrackData = cellHeight
    End Method
    

    Method getCellHeight:Int()
        Return Self.cellHeight_RaceTrackData
    End Method
    

    Method getOverPassGeographicMapCellPositionArray:CellPosition[]()
        Return Self.overPassGeographicMapCellPositionArray_RaceTrackData
    End Method
    

    Method setOverPassGeographicMapCellPositionArray(overPassGeographicMapCellPositionArray:CellPosition[])
        Self.overPassGeographicMapCellPositionArray_RaceTrackData = overPassGeographicMapCellPositionArray
    End Method
    

    Method getTileSetImage:Image()
        Return Self.tileSetImage_RaceTrackData
    End Method
    

    Method setTileSetImage(tileSetImage:Image)
        Self.tileSetImage_RaceTrackData = tileSetImage
    End Method
    

    Method getMiniTileSetImage:Image()
        Return Self.miniTileSetImage_RaceTrackData
    End Method
    

    Method setMiniTileSetImage(miniTileSetImage:Image)
        Self.miniTileSetImage_RaceTrackData = miniTileSetImage
    End Method
    

    Method getMiniCellWidth:Int()
        Return Self.miniCellWidth_RaceTrackData
    End Method
    

    Method setMiniCellWidth(miniCellWidth:Int)
        Self.miniCellWidth_RaceTrackData = miniCellWidth
    End Method
    

    Method getMiniCellHeight:Int()
        Return Self.miniCellHeight_RaceTrackData
    End Method
    

    Method setMiniCellHeight(miniCellHeight:Int)
        Self.miniCellHeight_RaceTrackData = miniCellHeight
    End Method
    

    Method setId(id:JInteger)
        Self.id_RaceTrackData = id
    End Method
    

    Method getId:JInteger()
        Return Self.id_RaceTrackData
    End Method
End Type

Type RaceTrackData_S
    Global jinst:RaceTrackData_S

    Function jc:RaceTrackData_S()
        If jinst = Null Then
            jinst = New RaceTrackData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

