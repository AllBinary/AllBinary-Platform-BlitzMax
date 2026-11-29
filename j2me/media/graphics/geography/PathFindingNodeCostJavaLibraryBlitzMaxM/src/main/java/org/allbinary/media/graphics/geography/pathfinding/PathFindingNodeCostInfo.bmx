' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses Comparable PathFindingNodeCostInfoData Exception StringMaker CommonLabels

Type PathFindingNodeCostInfo Extends JObject Implements Comparable
    Field pathFindingNodeCostInfoData_PathFindingNodeCostInfo_t:PathFindingNodeCostInfoData
    Field costFromStartP:Long
    Field costToEndP:Long
    Field totalCostP:Long

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingNodeCostInfo()
        Self.pathFindingNodeCostInfoData_PathFindingNodeCostInfo_t = PathFindingNodeCostInfoData_S.getInstance()
    End Method
    

    Method jinit_PathFindingNodeCostInfo:PathFindingNodeCostInfo(costFromStart:Long, costToGoal:Long)
        Self.jfields_PathFindingNodeCostInfo()
        Self.costFromStartP = costFromStart
        Self.costToEndP = costToGoal
        Self.setCalculatedTotalCost()
        Return Self
    End Method
    

    Method setCostToEnd(costToEnd:Long)
        Self.costToEndP = costToEnd
    End Method
    

    Method setTotalCost(totalCost:Long)
        Self.totalCostP = totalCost
    End Method
    

    Method setCalculatedTotalCost()
        Self.totalCostP = Self.costFromStartP + Self.costToEndP
        If Self.totalCostP > Long(Self.pathFindingNodeCostInfoData_PathFindingNodeCostInfo_t.MAX_NODE_COST) Then
            Throw New Exception.jinit_Exception("Max Cost Exceeded")
        End If
    End Method
    

    Method setCostFromStart(cost:Long)
        Self.costFromStartP = cost
    End Method
    

    Method addCostFromStart(cost:Long)
        Self.costFromStartP :+ cost
    End Method
    

    Method compareTo:Int(pathFindingNodeCostInfo_l:PathFindingNodeCostInfo)
        If Self.totalCostP < pathFindingNodeCostInfo_l.totalCostP Then
            Return -1
        ElseIf Self.totalCostP > pathFindingNodeCostInfo_l.totalCostP Then
            Return 1
        End If
        Return 0
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(JR.className(Self))
        stringBuffer.append(CommonLabels_S.getInstance().COLON_SEP)
        stringBuffer.append("CostFromStart: ")
        stringBuffer.appendlong(Self.costFromStartP)
        stringBuffer.append(" CostToEnd: ")
        stringBuffer.appendlong(Self.costToEndP)
        stringBuffer.append(" TotalCost: ")
        stringBuffer.appendlong(Self.totalCostP)
        Return stringBuffer.toString()
    End Method
End Type

Type PathFindingNodeCostInfo_S
    Global jinst:PathFindingNodeCostInfo_S

    Function jc:PathFindingNodeCostInfo_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfo_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

