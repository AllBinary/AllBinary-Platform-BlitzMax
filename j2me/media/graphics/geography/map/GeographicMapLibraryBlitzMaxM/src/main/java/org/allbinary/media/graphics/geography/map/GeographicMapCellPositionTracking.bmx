' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map
' juses SimpleGeographicMapCellPositionFactory GeographicMapCellPosition GeographicMapCellType BasicGeographicMap Exception GeographicMapCompositeInterface AllBinaryGameCanvasInterface AllBinaryLayer

Type GeographicMapCellPositionTracking Extends JObject
    Field currentGeographicMapCellPosition_GeographicMapCellPositionTracking:GeographicMapCellPosition
    Field previousGeographicMapCellPosition_GeographicMapCellPositionTracking:GeographicMapCellPosition
    Field newGeographicMapCellPosition_GeographicMapCellPositionTracking:GeographicMapCellPosition
    Field currentCellType_GeographicMapCellPositionTracking:GeographicMapCellType

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionTracking()
        Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.previousGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.newGeographicMapCellPosition_GeographicMapCellPositionTracking = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Self.currentCellType_GeographicMapCellPositionTracking = GeographicMapCellType_S.jc().NULL_GEOGRAPHIC_MAP_CELL_TYPE
    End Method
    

    Method jinit_GeographicMapCellPositionTracking:GeographicMapCellPositionTracking()
        Self.jfields_GeographicMapCellPositionTracking()
        Return Self
    End Method
    

    Method getCurrentOverCellType:GeographicMapCellType(geographicMap:BasicGeographicMap)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking
        If geographicMapCellPosition_l <> Self.previousGeographicMapCellPosition_GeographicMapCellPositionTracking Then
            Self.currentCellType_GeographicMapCellPositionTracking = geographicMap.getCellTypeAt(geographicMapCellPosition_l)
        End If
        Return Self.currentCellType_GeographicMapCellPositionTracking
    End Method
    

    Method updateStart:Int(gameCanvasInterface:AllBinaryGameCanvasInterface, layer:AllBinaryLayer)
        If Object(gameCanvasInterface) <> Object(SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION) Then
            Local geographicMapCompositeInterface_l:GeographicMapCompositeInterface = GeographicMapCompositeInterface(gameCanvasInterface.getLayerManager())
            Local geographicMapInterface:BasicGeographicMap = BasicGeographicMap(JR.agetO(geographicMapCompositeInterface_l.getGeographicMapInterface(), 0))
            Local jhaN70915:Int = layer.getXP() + layer.getHalfWidth(); Self.newGeographicMapCellPosition_GeographicMapCellPositionTracking = geographicMapInterface.getCellPositionAtXY(jhaN70915, layer.getYP() + layer.getHalfHeight())
            If Self.newGeographicMapCellPosition_GeographicMapCellPositionTracking <> Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking Then
                Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking = Self.newGeographicMapCellPosition_GeographicMapCellPositionTracking
                Return True
            End If
        End If
        Return False
    End Method
    

    Method updateEnd:Int()
        If Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking <> Self.previousGeographicMapCellPosition_GeographicMapCellPositionTracking Then
            Self.previousGeographicMapCellPosition_GeographicMapCellPositionTracking = Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking
            Return True
        End If
        Return False
    End Method
    

    Method getPreviousGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.previousGeographicMapCellPosition_GeographicMapCellPositionTracking
    End Method
    

    Method getCurrentGeographicMapCellPosition:GeographicMapCellPosition()
        Return Self.currentGeographicMapCellPosition_GeographicMapCellPositionTracking
    End Method
End Type

Type GeographicMapCellPositionTracking_S
    Global jinst:GeographicMapCellPositionTracking_S

    Function jc:GeographicMapCellPositionTracking_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionTracking_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

