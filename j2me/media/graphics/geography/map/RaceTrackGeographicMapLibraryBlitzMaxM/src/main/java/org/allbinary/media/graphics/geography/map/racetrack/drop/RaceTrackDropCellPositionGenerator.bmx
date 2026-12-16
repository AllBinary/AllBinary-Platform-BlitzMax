' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack.drop
' juses BaseDropCellPositionGenerator BasicArrayListD BasicArrayList TimeDelayHelper NullRaceTrackGeographicMap RaceTrackGeographicMapInterface GeographicMapCellTypeFactory RaceTrackGeographicMapCellType RaceTrackGeographicMapCellTypeFactory GeographicMapCellPosition Exception BaseRaceTrackGeographicMap RaceTrackRoadsGeographicMapCellHistoryFactory GeographicMapCellHistory AllBinaryGameLayerManager BasicGeographicMap BasicArrayListUtil GameTickTimeDelayHelperFactory AllBinaryLayerManager CommonStrings

Type RaceTrackDropCellPositionGenerator Extends BaseDropCellPositionGenerator
    Field list_t:BasicArrayList
    Field timeDelayHelper_RaceTrackDropCellPositionGenerator_t:TimeDelayHelper
    Field STRAIGHTAWAY_RaceTrackDropCellPositionGenerator:Int
    Field raceTrackGeographicMap:RaceTrackGeographicMapInterface
    Field raceTrackGeographicMapCellTypeFactory:GeographicMapCellTypeFactory
    Field basicArrayListUtil_RaceTrackDropCellPositionGenerator_t:BasicArrayListUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RaceTrackDropCellPositionGenerator()
        Self.list_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.STRAIGHTAWAY_RaceTrackDropCellPositionGenerator = 4
        Self.raceTrackGeographicMap = NullRaceTrackGeographicMap_S.jc().NULL_RACE_TRACK_GEOGRAPHIC_MAP
        Self.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory_S.getInstance()
        Self.basicArrayListUtil_RaceTrackDropCellPositionGenerator_t = BasicArrayListUtil_S.getInstance()
    End Method
    

    Method jinit_RaceTrackDropCellPositionGenerator:RaceTrackDropCellPositionGenerator()
        Self.jinit_BaseDropCellPositionGenerator()
        Self.jfields_RaceTrackDropCellPositionGenerator()
        Self.timeDelayHelper_RaceTrackDropCellPositionGenerator_t = New TimeDelayHelper.jinit_TimeDelayHelper(10000)
        Return Self
    End Method
    

    Method init()
        Self.list_t.clear()
    End Method
    

    Method isDropAllowedAt:Int(geographicMapCellPosition_l:GeographicMapCellPosition)
        Local raceTrackGeographicMapCellType_l:RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(Self.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition_l))
        Local raceTrackGeographicMapCellTypeFactory_l:RaceTrackGeographicMapCellTypeFactory = jcast_RaceTrackDropCellPositionGenerator_racetrackgeographicmapcelltypefactory(Self.raceTrackGeographicMapCellTypeFactory)
        If (raceTrackGeographicMapCellType_l = raceTrackGeographicMapCellTypeFactory_l.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE) Or (raceTrackGeographicMapCellType_l = raceTrackGeographicMapCellTypeFactory_l.VERTICAL_STRAIGHT_ROAD_CELL_TYPE) Then
            Return True
        End If
        Return False
    End Method
    

    Method update(allBinaryGameLayerManager_l:AllBinaryGameLayerManager, geographicMapInterface:BasicGeographicMap)
        Self.init()
        Local baseRaceTrackGeographicMap_l:BaseRaceTrackGeographicMap = BaseRaceTrackGeographicMap(geographicMapInterface)
        Self.raceTrackGeographicMap = baseRaceTrackGeographicMap_l
        Self.raceTrackGeographicMapCellTypeFactory = jcast_RaceTrackDropCellPositionGenerator_racetrackgeographicmapcelltypefactory(baseRaceTrackGeographicMap_l.getGeographicMapCellTypeFactory())
        Local roadGeographicMapCellHistory:GeographicMapCellHistory = GeographicMapCellHistory(RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance())
        Local trackedList:BasicArrayList = roadGeographicMapCellHistory.getTracked()
        Local geographicMapCellPosition_l:GeographicMapCellPosition
        Local lastIndex:Int = trackedList.size() - 1
        Local total:Int = 0
        Local ahead:Int = 0
        If 1 Then
            Local index:Int = lastIndex
            #jl1
            While index > 0
            geographicMapCellPosition_l = GeographicMapCellPosition(trackedList.get(index))
            total = 0
            ahead = index
            #jl2
            While Self.isDropAllowedAt(GeographicMapCellPosition(trackedList.get(ahead)))
                total :+ 1
                If total > Self.STRAIGHTAWAY_RaceTrackDropCellPositionGenerator Then
                    Self.list_t.add(geographicMapCellPosition_l)
                    Exit jl2
                End If
                ahead :+ 1
                If ahead > lastIndex Then
                    Exit jl2
                End If
            Wend
                index :- 1
            Wend
        End If
        Local size:Int = Self.list_t.size()
        If 1 Then
            Local index:Int = size - 1
            #jl3
            While index >= 0
            Self.drop(allBinaryGameLayerManager_l, index)
                index :- 1
            Wend
        End If
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.timeDelayHelper_RaceTrackDropCellPositionGenerator_t.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) Then
            Local index:Int = Self.basicArrayListUtil_RaceTrackDropCellPositionGenerator_t.getRandomIndex(Self.list_t)
            Self.drop(allBinaryLayerManager_l, index)
        End If
    End Method
    

    Method drop(allBinaryLayerManager_l:AllBinaryLayerManager, index:Int)
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
    End Method
End Type

Type RaceTrackDropCellPositionGenerator_S
    Global jinst:RaceTrackDropCellPositionGenerator_S

    Function jc:RaceTrackDropCellPositionGenerator_S()
        If jinst = Null Then
            jinst = New RaceTrackDropCellPositionGenerator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_RaceTrackDropCellPositionGenerator_racetrackgeographicmapcelltypefactory:RaceTrackGeographicMapCellTypeFactory(o:Object)
    Return RaceTrackGeographicMapCellTypeFactory(o)
End Function

