' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses BasePathFindingInfoFactory SimplePathFinderGraphVisitorFactory JInteger PathFindingInfo BasicGeographicMapGraph BasicGeographicMapPathFinder PathFinderGraphVisitorFactoryBase CommonStrings PreLogUtil PathFindingNodeCostInfoFactory BasicArrayListS RaceTrackRoadsGeographicMapCellHistoryFactory BasicGeographicMap Exception BasicGeographicMapCellPositionFactory GeographicMapCellTypeFactory GeographicMapCellType RaceTrackGeographicMapCellType AllBinaryTiledLayer PathFindingNodeCostInfoFactoryBase BasicGeographicMapUtil GeographicMapCellPosition

Type PathFindingInfoFactory Extends BasePathFindingInfoFactory
    Field MAX_DIRECTIONS_PathFindingInfoFactory:Int
    Field pathFindingInfo_PathFindingInfoFactory_t:PathFindingInfo
    Field basicGeographicMapGraph_PathFindingInfoFactory_t:BasicGeographicMapGraph
    Field basicGeographicMapPathFinder_PathFindingInfoFactory_t:BasicGeographicMapPathFinder
    Field pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory:PathFinderGraphVisitorFactoryBase

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingInfoFactory()
        Self.MAX_DIRECTIONS_PathFindingInfoFactory = 4
    End Method
    

    Method jinit_PathFindingInfoFactory:PathFindingInfoFactory(pathFinderGraphVisitorFactoryInterface:PathFinderGraphVisitorFactoryBase, max:Int)
        Self.jinit_BasePathFindingInfoFactory()
        Self.jfields_PathFindingInfoFactory()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        PreLogUtil_S.put("Using Dynamic Path Finding", Self, commonStrings_l.GET_INSTANCE)
        Self.basicGeographicMapPathFinder_PathFindingInfoFactory_t = New BasicGeographicMapPathFinder.jinit_BasicGeographicMapPathFinder(max)
        Self.pathFindingInfo_PathFindingInfoFactory_t = New PathFindingInfo.jinit_PathFindingInfo(New PathFindingNodeCostInfoFactory.jinit_PathFindingNodeCostInfoFactory(max), New BasicArrayListS.jinit_BasicArrayListS(1), New BasicArrayListS.jinit_BasicArrayListS(1))
        Self.basicGeographicMapGraph_PathFindingInfoFactory_t = New BasicGeographicMapGraph.jinit_BasicGeographicMapGraph(PathFindingNodeCostInfoFactory(Self.pathFindingInfo_PathFindingInfoFactory_t.getPathFindingNodeCostInfoFactoryInterface()))
        Self.pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory = pathFinderGraphVisitorFactoryInterface
        Return Self
    End Method
    

    Method getInstancePathFindingInfo:PathFindingInfo(geographicMapInterface:BasicGeographicMap, mapArray:Int[][])
        Local pathFindingInfo_l:PathFindingInfo = New PathFindingInfo.jinit_PathFindingInfo(Self.pathFindingInfo_PathFindingInfoFactory_t.getPathFindingNodeCostInfoFactoryInterface(), New BasicArrayListS.jinit_BasicArrayListS(1), New BasicArrayListS.jinit_BasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance().init()
        Self.init(geographicMapInterface, pathFindingInfo_l, mapArray)
        Self.basicGeographicMapPathFinder_PathFindingInfoFactory_t.init(geographicMapInterface, Self.basicGeographicMapGraph_PathFindingInfoFactory_t, Self.pathFinderGraphVisitorFactoryInterface_PathFindingInfoFactory.getInstance(geographicMapInterface))
        pathFindingInfo_l.setPathFinder(Self.basicGeographicMapPathFinder_PathFindingInfoFactory_t)
        Return pathFindingInfo_l
    End Method
    

    Method init(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        Super.init(geographicMapInterface, pathFindingInfo_l, mapArray)
        Self.buildPathFindingNodes(geographicMapInterface, pathFindingInfo_l, mapArray)
    End Method
    

    Method buildPathFindingNodesForCellPosition(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][], cellPosition:GeographicMapCellPosition)
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local cellTypeId:Int = mapArray[cellPosition.getRow()][cellPosition.getColumn()]
        Local geographicMapCellType_l:GeographicMapCellType = GeographicMapCellTypeFactory_S.getInstance().get(geographicMapInterface.getCellTypeFromMapCellTypeInt(cellTypeId))
        Local raceTrackGeographicMapCellType_l:RaceTrackGeographicMapCellType = RaceTrackGeographicMapCellType(geographicMapCellType_l)
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local pathFindingNodeCostInfoFactoryInterface:PathFindingNodeCostInfoFactoryBase = pathFindingInfo_l.getPathFindingNodeCostInfoFactoryInterface()
        Local basicGeographicMapUtil_l:BasicGeographicMapUtil = BasicGeographicMapUtil_S.getInstance()
        Local row:Int = 0
        Local column:Int = 0
        Local goingToGeographicMapCellPosition:GeographicMapCellPosition
        Local costFromStart:Int = 0
        Local costToEnd:Int = 0
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < Self.MAX_DIRECTIONS_PathFindingInfoFactory
            row = basicGeographicMapUtil_l.getBorderingRow(index, cellPosition)
            column = basicGeographicMapUtil_l.getBorderingColumn(index, cellPosition)
            If (((row < allBinaryTiledLayer_l.getRows()) And (column < allBinaryTiledLayer_l.getColumns())) And (row >= 0)) And (column >= 0) Then
                goingToGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row)
                costFromStart = raceTrackGeographicMapCellType_l.getTravelCost()
                costToEnd = costFromStart
                pathFindingNodeCostInfoFactoryInterface.create(geographicMapInterface, goingToGeographicMapCellPosition, cellPosition, costFromStart, costToEnd)
            End If
                index :+ 1
            Wend
        End If
    End Method
    

    Method buildPathFindingNodes(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local totalColumns:Int = allBinaryTiledLayer_l.getColumns()
        Local totalRows:Int = allBinaryTiledLayer_l.getRows()
        If 1 Then
            Local column:Int = 0
            #jl2
            While column < totalColumns
            If 1 Then
                Local row:Int = 0
                #jl3
                While row < totalRows
                Self.buildPathFindingNodesForCellPosition(geographicMapInterface, pathFindingInfo_l, mapArray, geographicMapCellPositionFactory.getAt(column, row))
                    row :+ 1
                Wend
            End If
                column :+ 1
            Wend
        End If
    End Method
End Type

Type PathFindingInfoFactory_S
    Global jinst:PathFindingInfoFactory_S
    Field instance:PathFindingInfoFactory

    Function jc:PathFindingInfoFactory_S()
        If jinst = Null Then
            jinst = New PathFindingInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:PathFindingInfoFactory()
        Return PathFindingInfoFactory_S.jc().instance
    End Function
    

    Function initMax(max:Int)
        PathFindingInfoFactory_S.jc().instance = New PathFindingInfoFactory.jinit_PathFindingInfoFactory(New SimplePathFinderGraphVisitorFactory.jinit_SimplePathFinderGraphVisitorFactory(1, 1, JInteger_S.jc().MAX_VALUE), max)
    End Function
End Type

