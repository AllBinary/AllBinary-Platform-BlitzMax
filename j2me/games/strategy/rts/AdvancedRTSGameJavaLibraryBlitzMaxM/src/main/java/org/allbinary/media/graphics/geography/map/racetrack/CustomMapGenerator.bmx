' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses CustomMapGeneratorBase RaceTrackGeographicMap GeographicMapCellTypeFactory Exception DropCellPositionHistory BasicGeographicMapCellPositionFactory CellPosition AllBinaryLayer AdvancedRTSGameLayer WaypointLayer

Type CustomMapGenerator Extends CustomMapGeneratorBase
    Field customMapArray_CustomMapGenerator:Int[][]
    Field raceTrackGeographicMap_CustomMapGenerator_t:RaceTrackGeographicMap
    Field geographicMapCellTypeFactory_CustomMapGenerator_t:GeographicMapCellTypeFactory
    Field dropCellPositionHistory_CustomMapGenerator_t:DropCellPositionHistory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomMapGenerator()
        Self.dropCellPositionHistory_CustomMapGenerator_t = DropCellPositionHistory_S.getInstance()
    End Method
    

    Method jinit_CustomMapGenerator:CustomMapGenerator(raceTrackGeographicMap_l:RaceTrackGeographicMap)
        Self.jinit_CustomMapGeneratorBase()
        Self.jfields_CustomMapGenerator()
        Self.raceTrackGeographicMap_CustomMapGenerator_t = raceTrackGeographicMap_l
        Self.geographicMapCellTypeFactory_CustomMapGenerator_t = Self.raceTrackGeographicMap_CustomMapGenerator_t.getGeographicMapCellTypeFactory()
        Local mapArray:Int[][] = Int[][](raceTrackGeographicMap_l.getRaceTrackData().getMapArray())
        Local size2:Int = mapArray[0].Length
        Self.customMapArray_CustomMapGenerator = JR.jnewArray2_Int(mapArray.Length, size2)
        If (mapArray.Length <> Self.customMapArray_CustomMapGenerator.Length) Or (mapArray[0].Length <> Self.customMapArray_CustomMapGenerator[0].Length) Then
            Throw New Exception.jinit_Exception("Array Incorrect")
        End If
        Return Self
    End Method
    

    Method copyMapIntoCustomMap()
        Local mapArray:Int[][] = Int[][](Self.raceTrackGeographicMap_CustomMapGenerator_t.getRaceTrackData().getMapArray())
        Local startIndex2:Int = mapArray[0].Length - 1
        If 1 Then
            Local index:Int = mapArray.Length - 1
            #jl1
            While index >= 0
            If 1 Then
                Local index2:Int = startIndex2
                #jl2
                While index2 >= 0
                Self.customMapArray_CustomMapGenerator[index][index2] = Self.getCustomType(index2, index, mapArray[index][index2])
                    index2 :- 1
                Wend
            End If
                index :- 1
            Wend
        End If
    End Method
    

    Method getCustomType:Int(column:Int, row:Int, currentType:Int)
        Local emptyType:Int = Self.geographicMapCellTypeFactory_CustomMapGenerator_t.getEmptyType()
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = Self.raceTrackGeographicMap_CustomMapGenerator_t.getGeographicMapCellPositionFactory()
        Local cellPosition_l:CellPosition = geographicMapCellPositionFactory.getAt(column, row)
        If Self.dropCellPositionHistory_CustomMapGenerator_t.isCellPositionWithDrop(cellPosition_l) Then
            Local layer:AllBinaryLayer = Self.dropCellPositionHistory_CustomMapGenerator_t.getLayerInterface(cellPosition_l)
            If layer = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER Then
                Return emptyType
            End If
            Local rtsLayer:AdvancedRTSGameLayer = AdvancedRTSGameLayer(layer)
            If (Not (rtsLayer.getType() = WaypointLayer_S.getStaticType())) Then
                Return emptyType
            End If
        End If
        Return currentType
    End Method
    

    Method getCustomMapArray:Int[][]()
        Return Self.customMapArray_CustomMapGenerator
    End Method
End Type

Type CustomMapGenerator_S
    Global jinst:CustomMapGenerator_S

    Function jc:CustomMapGenerator_S()
        If jinst = Null Then
            jinst = New CustomMapGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

