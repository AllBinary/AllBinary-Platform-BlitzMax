' Generated Code Do Not Modify
' package org.allbinary.game.media.graphics.geography.map.racetrack
' juses BasePathFindingInfoFactory CommonStrings PreLogUtil PathFindingInfo PathFindingNodeCostInfoFactoryBase BasicArrayListS RaceTrackRoadsGeographicMapCellHistoryFactory BasicGeographicMap Exception

Type PathFindingInfoFactory Extends BasePathFindingInfoFactory
    

    Method jinit_PathFindingInfoFactory:PathFindingInfoFactory()
        Self.jinit_BasePathFindingInfoFactory()
        Return Self
    End Method
    

    Method getInstancePathFindingInfo:PathFindingInfo(geographicMapInterface:BasicGeographicMap, graphArray:Int[][])
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        PreLogUtil_S.put(commonStrings_l.START, Self, commonStrings_l.GET_INSTANCE)
        Local pathFindingInfo_l:PathFindingInfo = New PathFindingInfo.jinit_PathFindingInfo(New PathFindingNodeCostInfoFactoryBase.jinit_PathFindingNodeCostInfoFactoryBase(), New BasicArrayListS.jinit_BasicArrayListS(1), New BasicArrayListS.jinit_BasicArrayListS(1))
        RaceTrackRoadsGeographicMapCellHistoryFactory_S.getInstance().init()
        Self.init(geographicMapInterface, pathFindingInfo_l, graphArray)
        Return pathFindingInfo_l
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
        Self.instance = New PathFindingInfoFactory.jinit_PathFindingInfoFactory()
    End Method
    

    Function getInstance:PathFindingInfoFactory()
        Return PathFindingInfoFactory_S.jc().instance
    End Function
End Type

