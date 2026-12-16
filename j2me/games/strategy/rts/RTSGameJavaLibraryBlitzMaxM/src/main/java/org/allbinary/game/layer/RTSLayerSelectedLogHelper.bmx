' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses RTSLayerLogHelper LogUtil CommonSeps PositionStrings StringMaker CommonLabels StringUtil PathFindingLayerInterface BasicArrayList GeographicMapCellPosition AngleInfo NamedAngle GeographicMapCellHistory

Type RTSLayerSelectedLogHelper Extends RTSLayerLogHelper
    Field logUtil_t:LogUtil
    Field commonSeps_RTSLayerSelectedLogHelper_t:CommonSeps
    Field positionStrings_RTSLayerSelectedLogHelper_t:PositionStrings
    Field TRACKTO_TURNTO_RTSLayerSelectedLogHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RTSLayerSelectedLogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonSeps_RTSLayerSelectedLogHelper_t = CommonSeps_S.getInstance()
        Self.positionStrings_RTSLayerSelectedLogHelper_t = PositionStrings_S.getInstance()
        Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper = "trackTo:turnTo"
    End Method

    Method jinit_RTSLayerSelectedLogHelper:RTSLayerSelectedLogHelper()
        Self.jinit_RTSLayerLogHelper()
        Self.jfields_RTSLayerSelectedLogHelper()
        Return Self
    End Method
    

    Method setClosestGeographicMapCellHistory(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, pathsList:BasicArrayList)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.SPACE)
        stringBuffer.append(CommonLabels_S.getInstance().START)
        stringBuffer.appendint(pathsList.size())
        stringBuffer.append(" -> ")
        stringBuffer.append(StringUtil_S.getInstance().toString(pathsList))
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: setClosestGeographicMapCellHistory")
    End Method
    

    Method trackTo(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, nextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition, dx:Int, dy:Int, reason:String)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.SPACE)
        stringBuffer.append(StringUtil_S.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition))
        stringBuffer.append(Self.positionStrings_RTSLayerSelectedLogHelper_t.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.positionStrings_RTSLayerSelectedLogHelper_t.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.SPACE)
        stringBuffer.append(reason)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, "selected: trackTo")
    End Method
    

    Method turnTo(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, dx:Int, dy:Int, angleInfo_l:AngleInfo, angle:Int, movementAngle:NamedAngle, evading:Int, targetAngle:Int)
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(associatedAdvancedRTSGameLayer.getName())
        stringBuffer.append(" steering - ")
        stringBuffer.append(Self.positionStrings_RTSLayerSelectedLogHelper_t.DX_LABEL)
        stringBuffer.appendint(dx)
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.SPACE)
        stringBuffer.append(Self.positionStrings_RTSLayerSelectedLogHelper_t.DY_LABEL)
        stringBuffer.appendint(dy)
        stringBuffer.append(" angle: ")
        stringBuffer.appendint(angle)
        stringBuffer.append(" movementAngle: ")
        stringBuffer.append(movementAngle.name)
        stringBuffer.append(Self.commonSeps_RTSLayerSelectedLogHelper_t.FORWARD_SLASH)
        stringBuffer.appendshort(movementAngle.getValue())
        If angleInfo_l <> Null Then
            Local angleIncrement:Int = angleInfo_l.getAngleIncrementInfo().getAngleIncrement()
            stringBuffer.append(" angleIncrement: ")
            stringBuffer.appendshort(angleIncrement)
        End If
        stringBuffer.append(" Evading: ")
        stringBuffer.appendboolean(evading)
        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method doneMoving(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - done moving 0,0").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method closeEnough(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - close enough").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method movingLeft(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingLeft").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method movingRight(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingRight").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method movingUp(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingUp").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method movingDown(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - allow movingDown").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method currentMoveEnded(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - correct angle, but movement not needed for current deltas so reseting movement angle").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method evade(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - evade").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method rotateLeft(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating left").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method rotateRight(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - rotating right").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method handle(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, movementAngle:NamedAngle)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - movementAngle: ").append(movementAngle.name).append(Self.commonSeps_RTSLayerSelectedLogHelper_t.FORWARD_SLASH).appendshort(movementAngle.getValue()).toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method noRotation(associatedAdvancedRTSGameLayer:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(" steering - Do not rotate").toString(), Self, Self.TRACKTO_TURNTO_RTSLayerSelectedLogHelper)
    End Method
    

    Method notOnPath(associatedAdvancedRTSGameLayer:PathFindingLayerInterface, geographicMapCellHistory_l:GeographicMapCellHistory, currentGeographicMapCellPosition:GeographicMapCellPosition, pathList:BasicArrayList)
        Local stringUtil_l:StringUtil = StringUtil(StringUtil_S.getInstance())
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(associatedAdvancedRTSGameLayer.getName()).append(CommonSeps_S.getInstance().SPACE).appendint(geographicMapCellHistory_l.getTotalVisited()).append(CommonSeps_S.getInstance().SPACE).append(stringUtil_l.toString(currentGeographicMapCellPosition)).append(" - trying to move but not on path: ").append(stringUtil_l.toString(pathList)).toString(), Self, "turnTo")
    End Method
End Type

Type RTSLayerSelectedLogHelper_S
    Global jinst:RTSLayerSelectedLogHelper_S
    Field instanceC:RTSLayerSelectedLogHelper

    Function jc:RTSLayerSelectedLogHelper_S()
        If jinst = Null Then
            jinst = New RTSLayerSelectedLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New RTSLayerSelectedLogHelper.jinit_RTSLayerSelectedLogHelper()
    End Method
    

    Function getInstance:RTSLayerSelectedLogHelper()
        Return RTSLayerSelectedLogHelper_S.jc().instanceC
    End Function
End Type

