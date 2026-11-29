' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.racetrack
' juses LogUtil GeographicMapCellPositionFactoryInitVisitorInterface BasicGeographicMap PathFindingInfo GeographicMapCellTypeFactory RaceTrackRoadsGeographicMapCellHistoryFactory CommonSeps StringMaker Exception AllBinaryTiledLayer GeographicMapCellPosition PathFindingNode NullUtil RuntimeException

Type BasePathFindingInfoFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasePathFindingInfoFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_BasePathFindingInfoFactory:BasePathFindingInfoFactory()
        Self.jfields_BasePathFindingInfoFactory()
        Return Self
    End Method
    

    Method init(geographicMapInterface:BasicGeographicMap, pathFindingInfo_l:PathFindingInfo, mapArray:Int[][])
        ' Java local class RaceTrackGeographicMapCellPositionFactoryInitVisitor is not converted
        geographicMapInterface.getGeographicMapCellPositionFactory().visit(New BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor(Self, Self, geographicMapInterface, pathFindingInfo_l, mapArray))
    End Method
    

    Method addStartPathFindingNode(pathFindingInfo_l:PathFindingInfo, startGeographicMapCellPosition:GeographicMapCellPosition)
        pathFindingInfo_l.addStartPathFindingNode(New PathFindingNode.jinit_PathFindingNode(NullUtil_S.getInstance().NULL_OBJECT, startGeographicMapCellPosition))
    End Method
    

    Method addEndPathFindingNode(pathFindingInfo_l:PathFindingInfo, endGeographicMapCellPosition:GeographicMapCellPosition)
        pathFindingInfo_l.addEndPathFindingNode(New PathFindingNode.jinit_PathFindingNode(NullUtil_S.getInstance().NULL_OBJECT, endGeographicMapCellPosition))
    End Method
    

    Method getInstancePathFindingInfo:PathFindingInfo(geographicMapInterface:BasicGeographicMap, graphArray:Int[][])
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type BasePathFindingInfoFactory_S
    Global jinst:BasePathFindingInfoFactory_S

    Function jc:BasePathFindingInfoFactory_S()
        If jinst = Null Then
            jinst = New BasePathFindingInfoFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

