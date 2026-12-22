' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses BasePathFindingInfoFactory PathFindingInfo PathFinder PathFindingNodeCostInfoFactory BasicArrayListS RaceTrackRoadsGeographicMapCellHistoryFactory BasicGeographicMap Exception GeographicMapCellPosition BasicGeographicMapCellPositionFactory AllBinaryTiledLayer

Type PathFindingInfoFactory Extends BasePathFindingInfoFactory
    Field pathFindingInfo_PathFindingInfoFactory_t:PathFindingInfo
    Field pathFinder_PathFindingInfoFactory_t:PathFinder
    

    Method jinit_PathFindingInfoFactory:PathFindingInfoFactory()
        Self.jinit_BasePathFindingInfoFactory()
        Local jhaN70887:PathFindingNodeCostInfoFactory = New PathFindingNodeCostInfoFactory.jinit_PathFindingNodeCostInfoFactory(PathFindingInfoFactory_S.jc().MAX); Local jhaN70918:BasicArrayListS = New BasicArrayListS.jinit_BasicArrayListS(1); Self.pathFindingInfo_PathFindingInfoFactory_t = New PathFindingInfo.jinit_PathFindingInfo(jhaN70887, jhaN70918, New BasicArrayListS.jinit_BasicArrayListS(1))
        Self.pathFinder_PathFindingInfoFactory_t = New PathFinder.jinit_PathFinder()
        Return Self
    End Method
    

    Method getInstancePathFindingInfo:PathFindingInfo(geographicMapInterface:BasicGeographicMap, mapArray:Int[][])
        Local jhaN71049:PathFindingNodeCostInfoFactoryBase = Self.pathFindingInfo_PathFindingInfoFactory_t.getPathFindingNodeCostInfoFactoryInterface(); Local jhaN71068:BasicArrayListS = New BasicArrayListS.jinit_BasicArrayListS(1); Local pathFindingInfo_l:PathFindingInfo = New PathFindingInfo.jinit_PathFindingInfo(jhaN71049, jhaN71068, New BasicArrayListS.jinit_BasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance().init()
        Self.init(geographicMapInterface, pathFindingInfo_l, mapArray)
        Self.pathFinder_PathFindingInfoFactory_t.init(geographicMapInterface)
        pathFindingInfo_l.setPathFinder(Self.pathFinder_PathFindingInfoFactory_t)
        Return pathFindingInfo_l
    End Method
    

    Method init(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        Super.init(geographicMapInterface, pathFindingInfo_l, mapArray)
        Self.buildPathFindingNodes(geographicMapInterface, pathFindingInfo_l, mapArray)
    End Method
    

    Method buildPathFindingNodesForCellPosition(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][], cellPosition:GeographicMapCellPosition)
    End Method
    

    Method buildPathFindingNodes(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        Local geographicMapCellPositionFactory:BasicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory()
        Local allBinaryTiledLayer_l:AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer()
        Local totalColumns:Int = allBinaryTiledLayer_l.getColumns()
        Local totalRows:Int = allBinaryTiledLayer_l.getRows()
        If 1 Then
            Local column:Int = 0
            #jl1
            While column < totalColumns
            If 1 Then
                Local row:Int = 0
                #jl2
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
    Field MAX:Int

    Function jc:PathFindingInfoFactory_S()
        If jinst = Null Then
            jinst = New PathFindingInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PathFindingInfoFactory.jinit_PathFindingInfoFactory()
        Self.MAX = 32768
    End Method
    

    Function getInstance:PathFindingInfoFactory()
        Return PathFindingInfoFactory_S.jc().instance
    End Function
    

    Function initMax(max:Int)
        PathFindingInfoFactory_S.jc().MAX = max
    End Function
End Type

