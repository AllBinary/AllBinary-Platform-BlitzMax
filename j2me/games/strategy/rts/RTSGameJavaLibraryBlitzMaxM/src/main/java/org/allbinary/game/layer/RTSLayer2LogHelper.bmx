' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses PathFindingLayerInterface

Type RTSLayer2LogHelper Extends JObject

    Method jinit_RTSLayer2LogHelper:RTSLayer2LogHelper()
        Return Self
    End Method
    

    Method steeringUp(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
    

    Method steeringFireOrStop(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
    

    Method buildingAbove(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
    

    Method buildingChaseLeft(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
    End Method
    

    Method buildingChaseRight(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
    End Method
    

    Method buildingDown(pathFindingLayerInterface_l:PathFindingLayerInterface)
    End Method
    

    Method buildingChaseDown(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
    End Method
    

    Method buildingChaseUp(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
    End Method
    

    Method buildingLeft()
    End Method
    

    Method buildingRight()
    End Method
End Type

Type RTSLayer2LogHelper_S
    Global jinst:RTSLayer2LogHelper_S
    Field instance:RTSLayer2LogHelper

    Function jc:RTSLayer2LogHelper_S()
        If jinst = Null Then
            jinst = New RTSLayer2LogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New RTSLayer2LogHelper.jinit_RTSLayer2LogHelper()
    End Method
    

    Function getInstance:RTSLayer2LogHelper()
        Return RTSLayer2LogHelper_S.jc().instance
    End Function
End Type

