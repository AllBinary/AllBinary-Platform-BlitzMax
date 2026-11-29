' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses JInteger AllBinaryTiledLayer ABLayer GeographicMapCellPosition Exception GeographicMapCellType BasicGeographicMapCellPositionFactory GeographicMapCellPositionFactoryInterface BasicColor

Interface GeographicMapInterface
    Method getId:JInteger()
    Method getName:String()
    Method reset()
    Method getAllBinaryTiledLayer:AllBinaryTiledLayer()
    Method getCellPositionsAt:Int(layer_l:ABLayer, currentCellPositionArray:GeographicMapCellPosition[][], cellPositionArray:GeographicMapCellPosition[][])
    Method getCellPositionAtXY:GeographicMapCellPosition(x:Int, y:Int)
    Method getCellPositionAtXYNoThrow:GeographicMapCellPosition(x:Int, y:Int)
    Method getCellTypeFromMapCellTypeInt:Int(cellTypeId:Int)
    Method getCellTypeAtXY:GeographicMapCellType(x:Int, y:Int)
    Method getCellTypeAt:GeographicMapCellType(geographicMapCellPosition_l:GeographicMapCellPosition)
    Method getGeographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory()
    Method getGeographicMapCellPositionFactoryInterface:GeographicMapCellPositionFactoryInterface()
    Method getForegroundBasicColor:BasicColor()
    Method getBackgroundBasicColor:BasicColor()
End Interface

Type GeographicMapInterface_S
    Global jinst:GeographicMapInterface_S

    Function jc:GeographicMapInterface_S()
        If jinst = Null Then
            jinst = New GeographicMapInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

