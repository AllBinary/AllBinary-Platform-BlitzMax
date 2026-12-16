' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.drop
' juses BaseDropCellPositionGenerator BasicArrayListD BasicArrayList NullUtil BasicGeographicMapCellPositionFactory MyRandomFactory AllBinaryTiledLayer GeographicMapCellPosition AllBinaryGameLayerManager BasicGeographicMap Exception AllBinaryLayerManager

Type AnyRandomDropCellPositionGenerator Extends BaseDropCellPositionGenerator
    Field list_t:BasicArrayList
    Field geographicMapInterface:Object

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AnyRandomDropCellPositionGenerator()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.geographicMapInterface = NullUtil_S.getInstance().NULL_OBJECT
    End Method

    Method jinit_AnyRandomDropCellPositionGenerator:AnyRandomDropCellPositionGenerator()
        Self.jinit_BaseDropCellPositionGenerator()
        Self.jfields_AnyRandomDropCellPositionGenerator()
        Return Self
    End Method
    

    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
        Self.geographicMapInterface = geographicMapInterface
        Local basicGeographicMapCellPositionFactory_l:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local randomFactory:MyRandomFactory = MyRandomFactory(MyRandomFactory_S.getInstance())
        Local tiledLayer:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local total:Int = tiledLayer.getColumns() * tiledLayer.getRows()
        Local randomColumn:Int = 0
        Local randomRow:Int = 0
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        If 1 Then
            Local index:Int = total
            #jl1
            While JR.preAddI(index, -1) >= 0
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns())
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows())
            geographicMapCellPosition_l = basicGeographicMapCellPositionFactory_l.getAt(randomColumn, randomRow)
            If Self.isDropAllowedAt(geographicMapCellPosition_l) Then
                Self.list_t.add(geographicMapCellPosition_l)
            End If
            Wend
        End If
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
End Type

Type AnyRandomDropCellPositionGenerator_S
    Global jinst:AnyRandomDropCellPositionGenerator_S

    Function jc:AnyRandomDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New AnyRandomDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

