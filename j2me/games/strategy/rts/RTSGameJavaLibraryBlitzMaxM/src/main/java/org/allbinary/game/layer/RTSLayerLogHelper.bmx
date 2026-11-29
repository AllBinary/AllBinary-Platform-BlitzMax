' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses PathFindingLayerInterface BasicArrayList GeographicMapCellPosition AngleInfo NamedAngle GeographicMapCellHistory

Type RTSLayerLogHelper Extends JObject

    Method jinit_RTSLayerLogHelper:RTSLayerLogHelper()
        Return Self
    End Method
    

    Method setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, pathsList:BasicArrayList)
    End Method
    

    Method trackTo(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition, dx:Int, dy:Int, reason:String)
    End Method
    

    Method turnTo(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int, angleInfo_l:AngleInfo, angle:Int, movementAngle:NamedAngle, evading:Int, targetAngle:Int)
    End Method
    

    Method doneMoving(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method closeEnough(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method movingLeft(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method movingRight(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method movingUp(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method movingDown(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method currentMoveEnded(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method evade(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method rotateLeft(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method rotateRight(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method handle(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, movementAngle:NamedAngle)
    End Method
    

    Method noRotation(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
    End Method
    

    Method notOnPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, geographicMapCellHistory_l:GeographicMapCellHistory, currentGeographicMapCellPosition:GeographicMapCellPosition, pathList:BasicArrayList)
    End Method
End Type

Type RTSLayerLogHelper_S
    Global jinst:RTSLayerLogHelper_S
    Field instance:RTSLayerLogHelper

    Function jc:RTSLayerLogHelper_S()
        If jinst = Null Then
            jinst = New RTSLayerLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSLayerLogHelper.jinit_RTSLayerLogHelper()
    End Method
    

    Function getInstance:RTSLayerLogHelper()
        Return RTSLayerLogHelper_S.jc().instance
    End Function
End Type

