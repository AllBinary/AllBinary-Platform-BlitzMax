' Generated Code Do Not Modify
' package org.allbinary.game.input.form
' juses LogUtil RTSLayerEvent NullPathFindingLayer BasicArrayList UnitWaypointBehavior RTSLayer PrimaryWaypointHelper PathFindingLayerInterface CommonStrings Exception UnitLayer AdvancedRTSGameLayer

Type AssignWaypointsUtil Extends JObject
    Field logUtil_t:LogUtil
    Field WAYPOINT_EVENT_AssignWaypointsUtil:RTSLayerEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AssignWaypointsUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.WAYPOINT_EVENT_AssignWaypointsUtil = New RTSLayerEvent.jinit_RTSLayerEvent(NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER)
    End Method

    Method jinit_AssignWaypointsUtil:AssignWaypointsUtil()
        Self.jfields_AssignWaypointsUtil()
        Return Self
    End Method
    

    Method set(unitLayer_l:UnitLayer, ownerAdvancedRTSGameLayer:AdvancedRTSGameLayer)
        Try
            Local list:BasicArrayList = BasicArrayList(ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList())
            Local unitWaypointBehavior_l:UnitWaypointBehavior = UnitWaypointBehavior(unitLayer_l.getWaypointBehavior())
            If 1 Then
                Local index:Int = list.size() - 1
                #jl1
                While index >= 0
                Local ownedWaypointLayer:RTSLayer = jcast_AssignWaypointsUtil_rtslayer(list.get(index))
                Self.WAYPOINT_EVENT_AssignWaypointsUtil.setRtsLayer(ownedWaypointLayer)
                unitWaypointBehavior_l.onWaypointEvent(Self.WAYPOINT_EVENT_AssignWaypointsUtil)
                    index :- 1
                Wend
            End If
            Local waypointLayer:PathFindingLayerInterface = PrimaryWaypointHelper_S.getInstance().getWaypointLayer()
            If Object(waypointLayer) <> Object(NullPathFindingLayer_S.jc().NULL_PATH_FINDING_LAYER) Then
                Self.WAYPOINT_EVENT_AssignWaypointsUtil.setRtsLayer(waypointLayer)
                unitWaypointBehavior_l.onWaypointEvent(Self.WAYPOINT_EVENT_AssignWaypointsUtil)
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, "set", e)
        End Try
    End Method
End Type

Type AssignWaypointsUtil_S
    Global jinst:AssignWaypointsUtil_S
    Field instance:AssignWaypointsUtil

    Function jc:AssignWaypointsUtil_S()
        If jinst = Null Then
            jinst = New AssignWaypointsUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AssignWaypointsUtil.jinit_AssignWaypointsUtil()
    End Method
    

    Function getInstance:AssignWaypointsUtil()
        Return AssignWaypointsUtil_S.jc().instance
    End Function
End Type

Function jcast_AssignWaypointsUtil_rtslayer:RTSLayer(o:Object)
    Return RTSLayer(o)
End Function

