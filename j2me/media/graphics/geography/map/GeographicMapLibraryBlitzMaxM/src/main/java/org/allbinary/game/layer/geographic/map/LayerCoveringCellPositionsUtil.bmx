' Generated Code Do Not Modify
' package org.allbinary.game.layer.geographic.map
' juses CellPositionsUtil GeographicMapCellPosition BasicArrayList BasicGeographicMap AllBinaryLayer Exception

Type LayerCoveringCellPositionsUtil Extends JObject
    Field cellPositionsUtil_LayerCoveringCellPositionsUtil_t:CellPositionsUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerCoveringCellPositionsUtil()
        Self.cellPositionsUtil_LayerCoveringCellPositionsUtil_t = CellPositionsUtil_S.getInstance()
    End Method

    Method jinit_LayerCoveringCellPositionsUtil:LayerCoveringCellPositionsUtil()
        Self.jfields_LayerCoveringCellPositionsUtil()
        Return Self
    End Method
    

    Method getAllXY:BasicArrayList(geographicMapInterface:BasicGeographicMap, layerInterface:AllBinaryLayer, x:Int, y:Int, reusableList:BasicArrayList)
        Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y)
        Return Self.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList)
    End Method
    

    Method getAll:BasicArrayList(geographicMapInterface:BasicGeographicMap, topLeftGeographicMapCellPosition:GeographicMapCellPosition, layerInterface:AllBinaryLayer, reusableList:BasicArrayList)
        reusableList.clear()
        Local columns:Int = layerInterface.getWidth() / JR.nzI(geographicMapInterface.getAllBinaryTiledLayer().getCellWidth())
        Local rows:Int = layerInterface.getHeight() / JR.nzI(geographicMapInterface.getAllBinaryTiledLayer().getCellHeight())
        If columns = 0 Then
            columns = 1
        End If
        If rows = 0 Then
            rows = 1
        End If
        Return Self.cellPositionsUtil_LayerCoveringCellPositionsUtil_t.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList)
    End Method
End Type

Type LayerCoveringCellPositionsUtil_S
    Global jinst:LayerCoveringCellPositionsUtil_S
    Field instance:LayerCoveringCellPositionsUtil

    Function jc:LayerCoveringCellPositionsUtil_S()
        If jinst = Null Then
            jinst = New LayerCoveringCellPositionsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerCoveringCellPositionsUtil.jinit_LayerCoveringCellPositionsUtil()
    End Method
    

    Function getInstance:LayerCoveringCellPositionsUtil()
        Return LayerCoveringCellPositionsUtil_S.jc().instance
    End Function
End Type

