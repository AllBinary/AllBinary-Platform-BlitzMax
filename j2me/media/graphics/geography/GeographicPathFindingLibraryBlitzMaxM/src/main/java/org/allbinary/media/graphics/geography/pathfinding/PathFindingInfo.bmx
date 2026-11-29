' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingInfoInterface PathFindingNodeCostInfoFactoryBase BasicArrayListUtil GeographicPathFinderBase BasicArrayList PathFindingNode

Type PathFindingInfo Extends JObject Implements PathFindingInfoInterface
    Field pathFinder_PathFindingInfo:GeographicPathFinderBase
    Field startPathFindingNodeList_PathFindingInfo:BasicArrayList
    Field endPathFindingNodeList_PathFindingInfo:BasicArrayList
    Field pathFindingNodeCostInfoFactoryInterface_PathFindingInfo:PathFindingNodeCostInfoFactoryBase

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingInfo()
        Self.pathFinder_PathFindingInfo = GeographicPathFinderBase_S.jc().NULL_GEOGRAPHIC_PATH_FINDER_BASE
    End Method
    

    Method jinit_PathFindingInfo:PathFindingInfo(pathFindingNodeCostInfoFactoryInterface:PathFindingNodeCostInfoFactoryBase, startPathFindingNodeList:BasicArrayList, endPathFindingNodeList:BasicArrayList)
        Self.jfields_PathFindingInfo()
        Self.pathFindingNodeCostInfoFactoryInterface_PathFindingInfo = pathFindingNodeCostInfoFactoryInterface
        Self.startPathFindingNodeList_PathFindingInfo = startPathFindingNodeList
        Self.endPathFindingNodeList_PathFindingInfo = endPathFindingNodeList
        Return Self
    End Method
    

    Method getStartPathFindingNodeList:BasicArrayList()
        Return Self.startPathFindingNodeList_PathFindingInfo
    End Method
    

    Method getEndPathFindingNodeList:BasicArrayList()
        Return Self.endPathFindingNodeList_PathFindingInfo
    End Method
    

    Method getPathFinder:GeographicPathFinderBase()
        Return Self.pathFinder_PathFindingInfo
    End Method
    

    Method addStartPathFindingNode(startPathFindingNode:PathFindingNode)
        Self.startPathFindingNodeList_PathFindingInfo.add(startPathFindingNode)
    End Method
    

    Method addEndPathFindingNode(endPathFindingNode:PathFindingNode)
        Self.endPathFindingNodeList_PathFindingInfo.add(endPathFindingNode)
    End Method
    

    Method setPathFinder(pathFinder:GeographicPathFinderBase)
        Self.pathFinder_PathFindingInfo = pathFinder
    End Method
    

    Method getPathFindingNodeCostInfoFactoryInterface:PathFindingNodeCostInfoFactoryBase()
        Return Self.pathFindingNodeCostInfoFactoryInterface_PathFindingInfo
    End Method
End Type

Type PathFindingInfo_S
    Global jinst:PathFindingInfo_S
    Field NULL_PATH_FINDING_INFO:PathFindingInfo

    Function jc:PathFindingInfo_S()
        If jinst = Null Then
            jinst = New PathFindingInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PATH_FINDING_INFO = New PathFindingInfo.jinit_PathFindingInfo(PathFindingNodeCostInfoFactoryBase_S.jc().NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE, BasicArrayListUtil_S.getInstance().getImmutableInstance(), BasicArrayListUtil_S.getInstance().getImmutableInstance())
    End Method
End Type

