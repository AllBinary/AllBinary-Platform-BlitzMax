' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses PathFindingNode Comparable CommonSeps PathFindingNodeCostInfo Exception GeographicMapCellPosition StringMaker CommonLabels

Type PathFindingNodeCost Extends PathFindingNode Implements Comparable
    Field commonSeps_PathFindingNodeCost_t:CommonSeps
    Field pathFindingNodeCostInfoP:PathFindingNodeCostInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingNodeCost()
        Self.commonSeps_PathFindingNodeCost_t = CommonSeps_S.getInstance()
    End Method
    

    Method jinit_PathFindingNodeCost:PathFindingNodeCost(parent:Object, geographicMapCellPosition_l:GeographicMapCellPosition, pathFindingNodeCostInfo_l:PathFindingNodeCostInfo)
        Self.jinit_PathFindingNode(parent, geographicMapCellPosition_l)
        Self.jfields_PathFindingNodeCost()
        Self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo_l
        If Self.geographicMapCellPosition_t = Null Then
            Throw New Exception.jinit_Exception("No GeographicMapCellPosition")
        End If
        If Self.getPathFindingNodeCostInfo() = Null Then
            Throw New Exception.jinit_Exception("No PathFindingNodeCostInfo")
        End If
        Return Self
    End Method
    

    Method getPathFindingNodeCostInfo:PathFindingNodeCostInfo()
        Return Self.pathFindingNodeCostInfoP
    End Method
    

    Method setPathFindingNodeCostInfo(pathFindingNodeCostInfo_l:PathFindingNodeCostInfo)
        Self.pathFindingNodeCostInfoP = pathFindingNodeCostInfo_l
    End Method
    

    Method compareTo:Int(pathFindingNodeCost_l:PathFindingNodeCost)
        Return Self.pathFindingNodeCostInfoP.compareTo(pathFindingNodeCost_l.pathFindingNodeCostInfoP)
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(CommonLabels_S.getInstance().COLON_SEP)
        stringBuffer.append(Self.getPathFindingNodeCostInfo().toString())
        stringBuffer.append(" Path: ")
        stringBuffer.append(Self.geographicMapCellPosition_t.toString())
        Local pathFindingNode_l:PathFindingNode = PathFindingNode(Self.parent)
        #jl1
        While pathFindingNode_l <> Null
            stringBuffer.append(pathFindingNode_l.geographicMapCellPosition_t.toString())
            stringBuffer.append(Self.commonSeps_PathFindingNodeCost_t.SPACE)
            pathFindingNode_l = PathFindingNode(pathFindingNode_l.parent)
        Wend
        Return stringBuffer.toString()
    End Method
End Type

Type PathFindingNodeCost_S
    Global jinst:PathFindingNodeCost_S
    Field NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY:PathFindingNodeCost[][]

    Function jc:PathFindingNodeCost_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCost_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY = PathFindingNodeCost_S.jnewArray2_PathFindingNodeCost(0, 0)
    End Method

    Function jnewArray2_PathFindingNodeCost:PathFindingNodeCost[][](a:Int, b:Int)
        Local result:PathFindingNodeCost[][] = New PathFindingNodeCost[][a]
        For Local i:Int = 0 Until a
            result[i] = New PathFindingNodeCost[b]
        Next
        Return result
    End Function
End Type

