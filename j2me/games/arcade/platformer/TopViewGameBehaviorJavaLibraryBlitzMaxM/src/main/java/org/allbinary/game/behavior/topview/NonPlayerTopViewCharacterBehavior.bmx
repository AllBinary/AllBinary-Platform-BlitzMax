' Generated Code Do Not Modify
' package org.allbinary.game.behavior.topview
' juses TopViewCharacterBehavior MultiGeographicMapBehavior BasicTerrainInfo AngleFactory SimpleGeographicMapCellPositionFactory GeographicMapCellPosition BasicGeographicMapCellPositionFactory DirectionFactory TerrainEventCircularStaticPool TerrainEvent TerrainEventHandler AllBinaryLayer Direction BasicGeographicMap GeographicMapCellType Exception

Type NonPlayerTopViewCharacterBehavior Extends TopViewCharacterBehavior
    Field geographicMapBehavior_NonPlayerTopViewCharacterBehavior:MultiGeographicMapBehavior
    Field CLIFF_NonPlayerTopViewCharacterBehavior:BasicTerrainInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NonPlayerTopViewCharacterBehavior()
        Self.geographicMapBehavior_NonPlayerTopViewCharacterBehavior = New MultiGeographicMapBehavior.jinit_MultiGeographicMapBehavior()
        Self.CLIFF_NonPlayerTopViewCharacterBehavior = New BasicTerrainInfo.jinit_BasicTerrainInfo(AngleFactory_S.getInstance().DOWN)
    End Method

    Method jinit_NonPlayerTopViewCharacterBehavior:NonPlayerTopViewCharacterBehavior()
        Self.jinit_TopViewCharacterBehavior()
        Self.jfields_NonPlayerTopViewCharacterBehavior()
        Return Self
    End Method
    

    Method terrainEvent_a7(layer:AllBinaryLayer, direction_l:Direction, x:Int, y:Int, geographicMapInterfaceArray:BasicGeographicMap[], geographicMapCellTypeArray:GeographicMapCellType[], geographicMapCellPosition_l:GeographicMapCellPosition)
        Local maxColumns:Int = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns()
        If (geographicMapCellPosition_l.getColumn() > 0) And (geographicMapCellPosition_l.getColumn() < maxColumns) Then
            Local nextTerrainGeographicMapCellPosition:GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
            Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory()
            If direction_l = DirectionFactory_S.getInstance().LEFT Then
                Local jhaN71876:Int = geographicMapCellPosition_l.getColumn() - 1; nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(jhaN71876, geographicMapCellPosition_l.getRow())
            ElseIf direction_l = DirectionFactory_S.getInstance().RIGHT Then
                Local jhaN71791:Int = geographicMapCellPosition_l.getColumn() + 1; nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(jhaN71791, geographicMapCellPosition_l.getRow())
            End If
            Self.geographicMapBehavior_NonPlayerTopViewCharacterBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition)
            Local hasSolidBlock:Int = Self.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray)
            If (Not hasSolidBlock) Then
                Local terrainEvent_l:TerrainEvent = TerrainEventCircularStaticPool_S.getInstance().getNext(Self.CLIFF_NonPlayerTopViewCharacterBehavior)
                TerrainEventHandler_S.getInstance(layer).fireEvent(terrainEvent_l)
            End If
        End If
    End Method
    

    Method terrainMove(layer:AllBinaryLayer, geographicMapInterfaceArray:BasicGeographicMap[], x:Int, y:Int)
        layer.moveDXY(x, y)
    End Method
End Type

Type NonPlayerTopViewCharacterBehavior_S
    Global jinst:NonPlayerTopViewCharacterBehavior_S

    Function jc:NonPlayerTopViewCharacterBehavior_S()
        If jinst = Null Then
            jinst = New NonPlayerTopViewCharacterBehavior_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

