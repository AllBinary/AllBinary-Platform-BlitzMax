' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack.drop
' juses RaceTrackDropCellPositionGenerator DropCellPositionGeneratorInterface LayerCoveringCellPositionsUtil GroupCommonFactory GeographicMapCellPosition SimpleGeographicMapCellPositionFactory BasicGeographicMapCellPositionFactory BaseRaceTrackGeographicMap RaceTrackGeographicMapCellTypeFactory RaceTrackGeographicMapCellType Exception StdUtil ABHashtable AllBinaryGameLayerManager BasicGeographicMap GeographicMapDirectionUtil DropCellPositionHistory Direction BasicGroupFactory DirectionFactory GPoint RaceTrackAdjacentDropLayerFactory AllBinaryLayer BasicArrayListD BasicArrayList GeographicMapCellType AllBinaryLayerManager

Type RaceTrackAdjacentDropCellPositionGenerator Extends RaceTrackDropCellPositionGenerator
    Field layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator_t:LayerCoveringCellPositionsUtil
    Field groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator_t:GroupCommonFactory
    Field surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator:GeographicMapCellPosition[]
    Field hashtable_RaceTrackAdjacentDropCellPositionGenerator_t:ABHashtable
    Field geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator_t:GeographicMapDirectionUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackAdjacentDropCellPositionGenerator()
        Self.layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator_t = LayerCoveringCellPositionsUtil_S.getInstance()
        Self.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator_t = GroupCommonFactory_S.getInstance()
        Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator = New GeographicMapCellPosition[4]
        Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t = StdUtil_S.getInstance().createHashtable()
        Self.geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator_t = GeographicMapDirectionUtil_S.getInstance()
    End Method
    

    Method jinit_RaceTrackAdjacentDropCellPositionGenerator:RaceTrackAdjacentDropCellPositionGenerator()
        Self.jinit_RaceTrackDropCellPositionGenerator()
        Self.jfields_RaceTrackAdjacentDropCellPositionGenerator()
        Return Self
    End Method
    

    Method getFirstNonRoadAdjacentCellPosition:GeographicMapCellPosition(column:Int, row:Int)
        Local nonRoadGeographicMapCellPosition:GeographicMapCellPosition = SimpleGeographicMapCellPositionFactory_S.jc().NULL_GEOGRAPHIC_MAP_CELL_POSITION
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = BasicGeographicMapCellPositionFactory(Self.raceTrackGeographicMap.getGeographicMapCellPositionFactory())
        Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[0] = geographicMapCellPositionFactory.getAt(column, row - 1)
        Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[1] = geographicMapCellPositionFactory.getAt(column, row + 1)
        Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[2] = geographicMapCellPositionFactory.getAt(column - 1, row)
        Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[3] = geographicMapCellPositionFactory.getAt(column + 1, row)
        Local baseRaceTrackGeographicMap_l:BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(Self.raceTrackGeographicMap)
        Local raceTrackGeographicMapCellTypeFactory_l:RaceTrackGeographicMapCellTypeFactory = jcast_RaceTrackAdjacentDropCellPositionGenerator_racetrackgeographicmapcelltypefactory(baseRaceTrackGeographicMap_l.getGeographicMapCellTypeFactory())
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        Local raceTrackGeographicMapCellType_l:RaceTrackGeographicMapCellType
        If 1 Then
            Local index:Int = Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator.Length
            #jl1
            While JR.preAddI(index, -1) >= 0
            geographicMapCellPosition_l = Self.surroundingCellPositions_RaceTrackAdjacentDropCellPositionGenerator[index]
            raceTrackGeographicMapCellType_l = RaceTrackGeographicMapCellType(Self.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition_l))
            If (Not raceTrackGeographicMapCellTypeFactory_l.isPath(raceTrackGeographicMapCellType_l)) Then
                nonRoadGeographicMapCellPosition = geographicMapCellPosition_l
                Exit jl1
            End If
            Wend
        End If
        Return nonRoadGeographicMapCellPosition
    End Method
    

    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
        Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t.put(AllBinaryGameLayerManager_S.jc().ID, allBinaryGameLayerManager_l)
        Super.update(allBinaryGameLayerManager_l, geographicMapInterface)
    End Method
    

    Method drop(allBinaryLayerManager_l:AllBinaryLayerManager, index:Int)
        Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.list_t.get(index))
        Local jhaN76369:Int = geographicMapCellPosition_l.getColumn(); Local randomGeographicMapCellPosition:GeographicMapCellPosition = Self.getFirstNonRoadAdjacentCellPosition(jhaN76369, geographicMapCellPosition_l.getRow())
        If randomGeographicMapCellPosition = Null Then
            Return
        End If
        Local dropCellPositionHistory_l:DropCellPositionHistory = DropCellPositionHistory_S.getInstance()
        If (Not dropCellPositionHistory_l.isCellPositionWithDrop(geographicMapCellPosition_l)) Then
            Local direction_l:Direction = Self.geographicMapDirectionUtil_RaceTrackAdjacentDropCellPositionGenerator_t.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition_l)
            Local objectCanBeNull:Object = Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t.get(Self.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator_t.ID)
            If objectCanBeNull <> Null Then
            Else
                Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t.put(Self.groupCommonFactory_RaceTrackAdjacentDropCellPositionGenerator_t.ID, BasicGroupFactory_S.getInstance().NONE_ARRAY)
            End If
            Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t.put(DirectionFactory_S.getInstance().NAME, direction_l)
            Local point:GPoint = randomGeographicMapCellPosition.getPoint()
            Local x:Int = point.getX()
            Local y:Int = point.getY()
            Local z:Int = point.getZ()
            Local layerInterface:AllBinaryLayer = AllBinaryLayer(RaceTrackAdjacentDropLayerFactory_S.getInstance().getRandomInstance().getNextInstance(Self.hashtable_RaceTrackAdjacentDropCellPositionGenerator_t, x, y, z))
            Local baseRaceTrackGeographicMap_l:BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(Self.raceTrackGeographicMap)
            Local list:BasicArrayList = Self.layerCoveringCellPositionsUtil_RaceTrackAdjacentDropCellPositionGenerator_t.getAll(baseRaceTrackGeographicMap_l, randomGeographicMapCellPosition, layerInterface, New BasicArrayListD.jinit_BasicArrayListD())
            If dropCellPositionHistory_l.anyCellPositionWithDrop(list) Then
                Return
            End If
            Local geographicMapCellType_l:GeographicMapCellType
            If 1 Then
                Local index2:Int = list.size()
                #jl2
                While JR.preAddI(index2, -1) >= 0
                geographicMapCellType_l = GeographicMapCellType(Self.raceTrackGeographicMap.getCellTypeAt(GeographicMapCellPosition(list.get(index2))))
                If Self.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType_l) Then
                    Return
                End If
                Wend
            End If
            dropCellPositionHistory_l.addAll(list, layerInterface)
            allBinaryLayerManager_l.append(layerInterface)
        End If
    End Method
End Type

Type RaceTrackAdjacentDropCellPositionGenerator_S
    Global jinst:RaceTrackAdjacentDropCellPositionGenerator_S
    Field SINGLETON:RaceTrackAdjacentDropCellPositionGenerator

    Function jc:RaceTrackAdjacentDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New RaceTrackAdjacentDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New RaceTrackAdjacentDropCellPositionGenerator.jinit_RaceTrackAdjacentDropCellPositionGenerator()
    End Method
    

    Function getInstance:DropCellPositionGeneratorInterface()
        Return RaceTrackAdjacentDropCellPositionGenerator_S.jc().SINGLETON
    End Function
End Type

Function jcast_RaceTrackAdjacentDropCellPositionGenerator_racetrackgeographicmapcelltypefactory:RaceTrackGeographicMapCellTypeFactory(o:Object)
    Return RaceTrackGeographicMapCellTypeFactory(o)
End Function

