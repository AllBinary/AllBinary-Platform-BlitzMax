' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.pathfinding
' juses JInteger

Type PathFindingNodeCostInfoData Extends JObject
    Field MAX_TOTAL_COST:Int
    Field MAX_NODE_COST:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PathFindingNodeCostInfoData()
        Self.MAX_TOTAL_COST = JInteger_S.jc().MAX_VALUE
        Self.MAX_NODE_COST = JInteger_S.jc().MAX_VALUE / 10000
    End Method
    

    Method jinit_PathFindingNodeCostInfoData:PathFindingNodeCostInfoData()
        Self.jfields_PathFindingNodeCostInfoData()
        Return Self
    End Method
End Type

Type PathFindingNodeCostInfoData_S
    Global jinst:PathFindingNodeCostInfoData_S
    Field instance:PathFindingNodeCostInfoData

    Function jc:PathFindingNodeCostInfoData_S()
        If jinst = Null Then
            jinst = New PathFindingNodeCostInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New PathFindingNodeCostInfoData.jinit_PathFindingNodeCostInfoData()
    End Method
    

    Function getInstance:PathFindingNodeCostInfoData()
        Return PathFindingNodeCostInfoData_S.jc().instance
    End Function
End Type

