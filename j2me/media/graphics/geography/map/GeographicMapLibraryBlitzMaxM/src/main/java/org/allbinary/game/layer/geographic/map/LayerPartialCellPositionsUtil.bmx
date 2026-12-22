' Generated Code Do Not Modify
' package org.allbinary.game.layer.geographic.map
' juses GeographicMapCellPosition SimpleGeographicMapCellPositionFactory BasicArrayList BasicGeographicMap AllBinaryLayer Exception

Type LayerPartialCellPositionsUtil Extends JObject

    Method jinit_LayerPartialCellPositionsUtil:LayerPartialCellPositionsUtil()
        Return Self
    End Method
    

    Method getAll:BasicArrayList(geographicMapInterface:BasicGeographicMap, layerInterface:AllBinaryLayer, reusableList:BasicArrayList)
        reusableList.clear()
        Local jhaN70088:Int = layerInterface.getXP(); Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN70088, layerInterface.getYP())
        Local jhaN70166:Int = layerInterface.getXP() + layerInterface.getWidth(); Local topRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN70166, layerInterface.getYP())
        Local jhaN70265:Int = layerInterface.getXP(); Local bottomLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN70265, layerInterface.getYP() + layerInterface.getHeight())
        Local jhaN70364:Int = layerInterface.getXP() + layerInterface.getWidth(); Local bottomRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN70364, layerInterface.getYP() + layerInterface.getHeight())
        If topLeftGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            reusableList.add(topLeftGeographicMapCellPosition)
        End If
        If (topRightGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (topLeftGeographicMapCellPosition <> topRightGeographicMapCellPosition) Then
            reusableList.add(topRightGeographicMapCellPosition)
        End If
        If (bottomLeftGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (Not reusableList.contains(bottomLeftGeographicMapCellPosition)) Then
            reusableList.add(bottomLeftGeographicMapCellPosition)
        End If
        If (bottomRightGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (Not reusableList.contains(bottomRightGeographicMapCellPosition)) Then
            reusableList.add(bottomRightGeographicMapCellPosition)
        End If
        Return reusableList
    End Method
    

    Method getAllDXY:BasicArrayList(geographicMapInterface:BasicGeographicMap, layerInterface:AllBinaryLayer, dx:Int, dy:Int, reusableList:BasicArrayList)
        reusableList.clear()
        Local jhaN71003:Int = layerInterface.getXP() + dx; Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN71003, layerInterface.getYP() + dy)
        Local jhaN71107:Int = (layerInterface.getXP() + layerInterface.getWidth()) + dx; Local topRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN71107, layerInterface.getYP() + dy)
        Local jhaN71232:Int = layerInterface.getXP() + dx; Local bottomLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN71232, (layerInterface.getYP() + layerInterface.getHeight()) + dy)
        Local jhaN71357:Int = (layerInterface.getXP() + layerInterface.getWidth()) + dx; Local bottomRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(jhaN71357, (layerInterface.getYP() + layerInterface.getHeight()) + dy)
        If topLeftGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            reusableList.add(topLeftGeographicMapCellPosition)
        End If
        If (topRightGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (topLeftGeographicMapCellPosition <> topRightGeographicMapCellPosition) Then
            reusableList.add(topRightGeographicMapCellPosition)
        End If
        If (bottomLeftGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (Not reusableList.contains(bottomLeftGeographicMapCellPosition)) Then
            reusableList.add(bottomLeftGeographicMapCellPosition)
        End If
        If (bottomRightGeographicMapCellPosition <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) And (Not reusableList.contains(bottomRightGeographicMapCellPosition)) Then
            reusableList.add(bottomRightGeographicMapCellPosition)
        End If
        Return reusableList
    End Method
End Type

Type LayerPartialCellPositionsUtil_S
    Global jinst:LayerPartialCellPositionsUtil_S
    Field instance:LayerPartialCellPositionsUtil

    Function jc:LayerPartialCellPositionsUtil_S()
        If jinst = Null Then
            jinst = New LayerPartialCellPositionsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerPartialCellPositionsUtil.jinit_LayerPartialCellPositionsUtil()
    End Method
    

    Function getInstance:LayerPartialCellPositionsUtil()
        Return LayerPartialCellPositionsUtil_S.jc().instance
    End Function
End Type

