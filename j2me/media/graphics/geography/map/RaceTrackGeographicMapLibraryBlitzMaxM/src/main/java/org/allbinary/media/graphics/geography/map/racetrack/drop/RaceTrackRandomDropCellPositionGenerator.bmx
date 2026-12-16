' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack.drop
' juses RaceTrackDropCellPositionGenerator MyRandomFactory AllBinaryTiledLayer AllBinaryGameLayerManager BasicGeographicMap Exception GeographicMapCellPosition GPoint DropLayerFactory PickedUpLayerInterfaceFactoryInterface PickupLayerCircularStaticPool RaceTrackPickupLayer AllBinaryLayerManager

Type RaceTrackRandomDropCellPositionGenerator Extends RaceTrackDropCellPositionGenerator
    Field myRandomFactory_RaceTrackRandomDropCellPositionGenerator_t:MyRandomFactory
    Field cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator:Int
    Field totalCells_RaceTrackRandomDropCellPositionGenerator:Int
    Field rowArray_RaceTrackRandomDropCellPositionGenerator:Int[]
    Field columnArray_RaceTrackRandomDropCellPositionGenerator:Int[]
    Field cellWidth_RaceTrackRandomDropCellPositionGenerator:Int
    Field cellHeight_RaceTrackRandomDropCellPositionGenerator:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackRandomDropCellPositionGenerator()
        Self.myRandomFactory_RaceTrackRandomDropCellPositionGenerator_t = MyRandomFactory_S.getInstance()
        Self.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator = 3
        Self.totalCells_RaceTrackRandomDropCellPositionGenerator = Self.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator * Self.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator
        Self.rowArray_RaceTrackRandomDropCellPositionGenerator = [Int(0), Int(1), Int(2), Int(0), Int(1), Int(2), Int(0), Int(1), Int(2)]
        Self.columnArray_RaceTrackRandomDropCellPositionGenerator = [Int(0), Int(0), Int(0), Int(1), Int(1), Int(1), Int(2), Int(2), Int(2)]
    End Method
    

    Method jinit_RaceTrackRandomDropCellPositionGenerator:RaceTrackRandomDropCellPositionGenerator()
        Self.jinit_RaceTrackDropCellPositionGenerator()
        Self.jfields_RaceTrackRandomDropCellPositionGenerator()
        Return Self
    End Method
    

    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
        Super.update(allBinaryGameLayerManager_l, geographicMapInterface)
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Self.cellWidth_RaceTrackRandomDropCellPositionGenerator = tiledLayer.getCellWidth() / JR.nzI(Self.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator)
        Self.cellHeight_RaceTrackRandomDropCellPositionGenerator = tiledLayer.getCellHeight() / JR.nzI(Self.cellsPerRowOrColumn_RaceTrackRandomDropCellPositionGenerator)
    End Method
    

    Method drop(allBinaryLayerManager_l:AllBinaryLayerManager, index:Int)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.list_t.get(index))
        Local point:GPoint = geographicMapCellPosition_l.getPoint()
        Local randomCell:Int = Self.myRandomFactory_RaceTrackRandomDropCellPositionGenerator_t.getAbsoluteNextInt(Self.totalCells_RaceTrackRandomDropCellPositionGenerator)
        Local row:Int = Self.rowArray_RaceTrackRandomDropCellPositionGenerator[randomCell]
        Local column:Int = Self.columnArray_RaceTrackRandomDropCellPositionGenerator[randomCell]
        Local x:Int = point.getX() + (row * Self.cellWidth_RaceTrackRandomDropCellPositionGenerator)
        Local y:Int = point.getY() + (column * Self.cellHeight_RaceTrackRandomDropCellPositionGenerator)
        Local pickedUpLayerInterfaceFactory:PickedUpLayerInterfaceFactoryInterface = DropLayerFactory_S.getInstance().getRandomInstance()
        Local tiledLayer:AllBinaryTiledLayer = AllBinaryTiledLayer(Self.raceTrackGeographicMap.getAllBinaryTiledLayer())
        Local pickupLayer:RaceTrackPickupLayer = RaceTrackPickupLayer(PickupLayerCircularStaticPool_S.getInstance_a0().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3))
        pickupLayer.setTiledLayer(tiledLayer)
        allBinaryLayerManager_l.append(pickupLayer)
    End Method
End Type

Type RaceTrackRandomDropCellPositionGenerator_S
    Global jinst:RaceTrackRandomDropCellPositionGenerator_S
    Field SINGLETON:RaceTrackRandomDropCellPositionGenerator

    Function jc:RaceTrackRandomDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New RaceTrackRandomDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RaceTrackRandomDropCellPositionGenerator.jinit_RaceTrackRandomDropCellPositionGenerator()
    End Method
    

    Function getInstance:RaceTrackRandomDropCellPositionGenerator()
        Return RaceTrackRandomDropCellPositionGenerator_S.jc().SINGLETON
    End Function
End Type

