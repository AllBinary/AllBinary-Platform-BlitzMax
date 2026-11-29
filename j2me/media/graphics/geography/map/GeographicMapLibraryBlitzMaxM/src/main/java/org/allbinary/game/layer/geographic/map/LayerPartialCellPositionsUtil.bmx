' Generated Code Do Not Modify
' package org.allbinary.game.layer.geographic.map
' juses GeographicMapCellPosition SimpleGeographicMapCellPositionFactory BasicArrayList BasicGeographicMap AllBinaryLayer Exception

Type LayerPartialCellPositionsUtil Extends JObject

    Method jinit_LayerPartialCellPositionsUtil:LayerPartialCellPositionsUtil()
        Return Self
    End Method
    

    Method getAll:BasicArrayList(geographicMapInterface:BasicGeographicMap, layerInterface:AllBinaryLayer, reusableList:BasicArrayList)
        reusableList.clear()
        Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP())
        Local topRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP())
        Local bottomLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP() + layerInterface.getHeight())
        Local bottomRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP() + layerInterface.getHeight())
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
        Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, layerInterface.getYP() + dy)
        Local topRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()) + dx, layerInterface.getYP() + dy)
        Local bottomLeftGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, (layerInterface.getYP() + layerInterface.getHeight()) + dy)
        Local bottomRightGeographicMapCellPosition:GeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()) + dx, (layerInterface.getYP() + layerInterface.getHeight()) + dy)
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

