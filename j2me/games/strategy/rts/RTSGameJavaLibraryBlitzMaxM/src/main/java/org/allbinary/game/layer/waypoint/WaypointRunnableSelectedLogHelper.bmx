' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses WaypointRunnableLogHelper LogUtil CommonStrings StringMaker PathFindingLayerInterface

Type WaypointRunnableSelectedLogHelper Extends WaypointRunnableLogHelper
    Field logUtil_t:LogUtil
    Field commonStrings_WaypointRunnableSelectedLogHelper_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointRunnableSelectedLogHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_WaypointRunnableSelectedLogHelper_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_WaypointRunnableSelectedLogHelper:WaypointRunnableSelectedLogHelper()
        Self.jinit_WaypointRunnableLogHelper()
        Self.jfields_WaypointRunnableSelectedLogHelper()
        Return Self
    End Method
    

    Method start(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(Self.commonStrings_WaypointRunnableSelectedLogHelper_t.START_RUNNABLE).toString(), Self, Self.commonStrings_WaypointRunnableSelectedLogHelper_t.RUN)
    End Method
    

    Method end_(pathFindingLayerInterface_l:PathFindingLayerInterface)
        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(pathFindingLayerInterface_l.getName()).append(Self.commonStrings_WaypointRunnableSelectedLogHelper_t.END_RUNNABLE).toString(), Self, Self.commonStrings_WaypointRunnableSelectedLogHelper_t.RUN)
    End Method
End Type

Type WaypointRunnableSelectedLogHelper_S
    Global jinst:WaypointRunnableSelectedLogHelper_S
    Field instanceC:WaypointRunnableSelectedLogHelper

    Function jc:WaypointRunnableSelectedLogHelper_S()
        If jinst = Null Then
            jinst = New WaypointRunnableSelectedLogHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instanceC = New WaypointRunnableSelectedLogHelper.jinit_WaypointRunnableSelectedLogHelper()
    End Method
    

    Function getInstance:WaypointRunnableSelectedLogHelper()
        Return WaypointRunnableSelectedLogHelper_S.jc().instanceC
    End Function
End Type

