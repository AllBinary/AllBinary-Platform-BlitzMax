' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses GeographicMapTopViewLayerBehavior GravityUtil MultiGeographicMapBehavior SimpleGeographicMapCellPositionFactory GeographicMapCellPosition VelocityProperties BasicGeographicMap GeographicMapCellType Exception AllBinaryLayer AllBinaryTiledLayer TopViewCharacterInterface

Type GeographicMapTopViewGameLayerBehavior2 Extends GeographicMapTopViewLayerBehavior
    Field gravityUtil_GeographicMapTopViewGameLayerBehavior2_t:GravityUtil
    Field geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2:MultiGeographicMapBehavior
    Field autoStepBlocks_GeographicMapTopViewGameLayerBehavior2:Int
    Field offsetY_GeographicMapTopViewGameLayerBehavior2:Int
    Field previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2:GeographicMapCellPosition

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapTopViewGameLayerBehavior2()
        Self.gravityUtil_GeographicMapTopViewGameLayerBehavior2_t = GravityUtil_S.getInstance()
        Self.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2 = New MultiGeographicMapBehavior.jinit_MultiGeographicMapBehavior()
        Self.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method jinit_GeographicMapTopViewGameLayerBehavior2:GeographicMapTopViewGameLayerBehavior2(maxGravityActionIndex:Int, autoStepBlocks:Int, offsetY:Int)
        Self.jinit_GeographicMapTopViewLayerBehavior(maxGravityActionIndex)
        Self.jfields_GeographicMapTopViewGameLayerBehavior2()
        Self.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2 = autoStepBlocks
        Self.offsetY_GeographicMapTopViewGameLayerBehavior2 = offsetY
        Return Self
    End Method
    

    Method gravity_a4(velocityProperties_l:VelocityProperties, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Self.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition_l)
            Local hasSolidBlock:Int = Self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            If (Not hasSolidBlock) Then
                Self.gravityUtil_GeographicMapTopViewGameLayerBehavior2_t.process(velocityProperties_l, Self.gravityUtil_GeographicMapTopViewGameLayerBehavior2_t.GAME_GRAVITY_VELOCITY)
                velocityProperties_l.limitXYToForwardAndReverseMaxVelocity()
                Self.gravity()
            Else
            End If
        End If
    End Method
    

    Method getPositionTopLeft:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer, x:Int, y:Int)
        Local xCellPosition:Int = layer.getXP() + -x
        Local yCellPosition:Int = layer.getYP() + -y
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getPositionTopRight:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer, x:Int, y:Int)
        Local xCellPosition:Int = (layer.getXP() + -x) + layer.getWidth()
        Local yCellPosition:Int = layer.getYP() + -y
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getPositionBottomLeft:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer, x:Int, y:Int)
        Local xCellPosition:Int = layer.getXP() + -x
        Local yCellPosition:Int = (layer.getYP() + -y) + layer.getHeight()
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getPositionBottomRight:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer, x:Int, y:Int)
        Local xCellPosition:Int = (layer.getXP() + -x) + layer.getWidth()
        Local yCellPosition:Int = (layer.getYP() + -y) + layer.getHeight()
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getLeftPosition:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer)
        Local xCellPosition:Int = layer.getXP()
        Local yCellPosition:Int = layer.getYP() + layer.getHeight()
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getRightPosition:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], layer:AllBinaryLayer)
        Local xCellPosition:Int = layer.getXP() + layer.getWidth()
        Local yCellPosition:Int = layer.getYP() + layer.getHeight()
        Return geographicMapInterfaceArray[0].getCellPositionAtXYNoThrow(xCellPosition, yCellPosition)
    End Method
    

    Method getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Local topLeftGeographicMapCellPosition:GeographicMapCellPosition = Self.getPositionTopLeft(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition_l = Self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topLeftGeographicMapCellPosition, velocityProperties_l, layer)
        If geographicMapCellPosition_l = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        End If
        Local topRightGeographicMapCellPosition:GeographicMapCellPosition = Self.getPositionTopRight(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition_l = Self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, topRightGeographicMapCellPosition, velocityProperties_l, layer)
        If geographicMapCellPosition_l = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        End If
        Local bottomLeftGeographicMapCellPosition:GeographicMapCellPosition = Self.getPositionBottomLeft(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition_l = Self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomLeftGeographicMapCellPosition, velocityProperties_l, layer)
        If geographicMapCellPosition_l = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        End If
        Local bottomRightGeographicMapCellPosition:GeographicMapCellPosition = Self.getPositionBottomRight(geographicMapInterfaceArray, layer, x, y)
        geographicMapCellPosition_l = Self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray, bottomRightGeographicMapCellPosition, velocityProperties_l, layer)
        If geographicMapCellPosition_l = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
        Else
        End If
        Return geographicMapCellPosition_l
    End Method
    

    Method getGeographicMapCellPositionIfNotSolidBlockOrOffMap:GeographicMapCellPosition(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition, velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Local possibleStepGeographicMapCellPosition:GeographicMapCellPosition = geographicMapCellPosition_l
            Local tiledLayer:AllBinaryTiledLayer = geographicMapInterfaceArray[0].getAllBinaryTiledLayer()
            If (((possibleStepGeographicMapCellPosition.getColumn() > 0) And (possibleStepGeographicMapCellPosition.getRow() > 0)) And (possibleStepGeographicMapCellPosition.getColumn() < tiledLayer.getColumns())) And (possibleStepGeographicMapCellPosition.getRow() < tiledLayer.getRows()) Then
                Self.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
                Local hasSolidBlock:Int = Self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
                Local hasOffMap:Int = Self.isOffMap(geographicMapInterfaceArray, geographicMapCellTypeArray)
                If hasSolidBlock Or hasOffMap Then
                    Self.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                    Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
                Else
                    Self.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = possibleStepGeographicMapCellPosition
                    Return possibleStepGeographicMapCellPosition
                End If
            End If
        Else
        End If
        Self.previousGeographicMapCellPosition_GeographicMapTopViewGameLayerBehavior2 = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Return SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
    End Method
    

    Method moveAndLand(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition, velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Local topViewCharacterInterface_l:TopViewCharacterInterface = (TopViewCharacterInterface(layer))
            topViewCharacterInterface_l.terrainMove(geographicMapInterfaceArray, geographicMapCellTypeArray, x, y)
        Else
        End If
    End Method
    

    Method move:Int(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer, x:Int, y:Int)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation(geographicMapInterfaceArray, geographicMapCellTypeArray, velocityProperties_l, layer, x, y)
        Self.moveAndLand(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition_l, velocityProperties_l, layer, x, y)
        If geographicMapCellPosition_l = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method left(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getLeftPosition(geographicMapInterfaceArray, layer)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Local possibleStepGeographicMapCellPosition:GeographicMapCellPosition = GeographicMapCellPosition(geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition_l.getColumn(), geographicMapCellPosition_l.getRow() - 1))
            Self.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            Local hasSolidBlock:Int = Self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            If hasSolidBlock Then
                If Self.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2 Then
                    Local topViewCharacterInterface_l:TopViewCharacterInterface = (TopViewCharacterInterface(layer))
                    topViewCharacterInterface_l.leftp()
                Else
                    velocityProperties_l.getVelocityXBasicDecimalP().setint(0)
                End If
            Else
                Local topViewCharacterInterface_l:TopViewCharacterInterface = (TopViewCharacterInterface(layer))
                topViewCharacterInterface_l.leftp()
            End If
        End If
    End Method
    

    Method right(geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], velocityProperties_l:VelocityProperties, layer:AllBinaryLayer)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.getRightPosition(geographicMapInterfaceArray, layer)
        If geographicMapCellPosition_l <> SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION Then
            Local possibleStepGeographicMapCellPosition:GeographicMapCellPosition = GeographicMapCellPosition(geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory().getAt(geographicMapCellPosition_l.getColumn(), geographicMapCellPosition_l.getRow() - 1))
            Self.geographicMapBehavior_GeographicMapTopViewGameLayerBehavior2.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, possibleStepGeographicMapCellPosition)
            Local hasSolidBlock:Int = Self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            If hasSolidBlock Then
                If Self.autoStepBlocks_GeographicMapTopViewGameLayerBehavior2 Then
                    Local topViewCharacterInterface_l:TopViewCharacterInterface = (TopViewCharacterInterface(layer))
                    topViewCharacterInterface_l.rightp()
                Else
                    velocityProperties_l.getVelocityXBasicDecimalP().setint(0)
                End If
            Else
                Local topViewCharacterInterface_l:TopViewCharacterInterface = (TopViewCharacterInterface(layer))
                topViewCharacterInterface_l.rightp()
            End If
        End If
    End Method
End Type

Type GeographicMapTopViewGameLayerBehavior2_S
    Global jinst:GeographicMapTopViewGameLayerBehavior2_S

    Function jc:GeographicMapTopViewGameLayerBehavior2_S()
        If jinst = Null Then
            jinst = New GeographicMapTopViewGameLayerBehavior2_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

