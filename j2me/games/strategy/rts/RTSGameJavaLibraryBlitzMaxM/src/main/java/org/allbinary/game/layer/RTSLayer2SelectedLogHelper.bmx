' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayer2LogHelper LogUtil StringMaker PathFindingLayerInterface

Type RTSLayer2SelectedLogHelper Extends RTSLayer2LogHelper
    Field logUtil_t:LogUtil
    Field TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper:String
    Field BUILDING_CHASE_RTSLayer2SelectedLogHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayer2SelectedLogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper = "trackTo:fireOrMove"
        Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper = "buildingChase"
    End Method

    Method jinit_RTSLayer2SelectedLogHelper:RTSLayer2SelectedLogHelper()
        Self.jinit_RTSLayer2LogHelper()
        Self.jfields_RTSLayer2SelectedLogHelper()
        Return Self
    End Method
    

    Method steeringUp(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Up").toString(), Self, Self.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method steeringFireOrStop(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Fire/All Stop").toString(), Self, Self.TRACK_TO_FIRE_OR_MOVE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingAbove(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" Building Above").toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingChaseLeft(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Going Left: ").appendint(angle).toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingChaseRight(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Going Right: ").appendint(angle).toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingDown(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" Building Below").toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingChaseDown(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Going Down: ").appendint(angle).toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingChaseUp(pathFindingLayerInterface_l:PathFindingLayerInterface, angle:Int)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" steering - Going Up: ").appendint(angle).toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingLeft_a1(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" Building Left").toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
    

    Method buildingRight_a1(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(" Building Right").toString(), Self, Self.BUILDING_CHASE_RTSLayer2SelectedLogHelper)
    End Method
End Type

Type RTSLayer2SelectedLogHelper_S
    Global jinst:RTSLayer2SelectedLogHelper_S
    Field instanceC:RTSLayer2SelectedLogHelper

    Function jc:RTSLayer2SelectedLogHelper_S()
        If jinst = Null Then
            jinst = New RTSLayer2SelectedLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New RTSLayer2SelectedLogHelper.jinit_RTSLayer2SelectedLogHelper()
    End Method
    

    Function getInstance:RTSLayer2SelectedLogHelper()
        Return RTSLayer2SelectedLogHelper_S.jc().instanceC
    End Function
End Type

