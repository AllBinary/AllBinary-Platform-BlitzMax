' Generated Code Do Not Modify
' package org.allbinary.game.layer.waypoint
' juses Waypoint SmallIntegerSingletonFactory JInteger WorkSound PathFindingLayerInterface Exception BasicArrayList GeologicalGeographicMapCellPosition GeologicalResource WaypointInfoHudPaintable UnitWaypointBehavior RTSLayer UnitLayer

Type WorkWaypoint Extends Waypoint
    

    Method jinit_WorkWaypoint:WorkWaypoint(ownerLayer:PathFindingLayerInterface)
        Self.jinit_Waypoint(ownerLayer, WorkSound_S.getInstance())
        Return Self
    End Method
    

    Method visit(unitLayer_l:UnitLayer)
        If Group(JR.agetO(unitLayer_l.getGroupInterface(), 0)) <> Self.ownerLayer.getGroupInterface()[0] Then
            Return
        End If
        Local size:Int = Self.getConnectedWaypointList().size()
        If size > 0 Then
            Local occupyList:BasicArrayList = BasicArrayList(Self.ownerLayer.getGeographicMapCellPositionArea().getOccupyingGeographicMapCellPositionList())
            Local outOfResources:Int = True
            Local geologicalGeographicMapCellPosition_l:GeologicalGeographicMapCellPosition
            Local geologicalResource_l:GeologicalResource
            If 1 Then
                Local index:Int = occupyList.size()
                #jl1
                While JR.preAddI(index, -1) >= 0
                geologicalGeographicMapCellPosition_l = GeologicalGeographicMapCellPosition(occupyList.get(index))
                geologicalResource_l = geologicalGeographicMapCellPosition_l.getGeologicalResource()
                If geologicalResource_l.getTotal() >= 1 Then
                    outOfResources = False
                    Local maxResourceLoad:Int = unitLayer_l.getMaxResourceLoad()
                    geologicalResource_l.remove(maxResourceLoad)
                    unitLayer_l.setLoad(maxResourceLoad)
                End If
                Wend
            End If
            Local waypointInfoHudPaintable_l:WaypointInfoHudPaintable = WaypointInfoHudPaintable(Self.ownerLayer.getHudPaintable())
            If Self.ownerLayer = waypointInfoHudPaintable_l.getRtsLayer() Then
                waypointInfoHudPaintable_l.updateSelectionInfo()
            End If
            If (Not outOfResources) Then
                Local unitWaypointBehavior_l:UnitWaypointBehavior = UnitWaypointBehavior(unitLayer_l.getWaypointBehavior())
                Local rtsLayer_l:RTSLayer
                #jl2
                While Self.getConnectedWaypointList().size() > 0
                    rtsLayer_l = RTSLayer(Self.getConnectedWaypointList().get(0))
                    If rtsLayer_l.isDestroyed() Then
                        Self.getConnectedWaypointList().remove(rtsLayer_l)
                    Else
                        unitWaypointBehavior_l.insertWaypoint(0, rtsLayer_l)
                        Exit jl2
                    End If
                Wend
            End If
        End If
    End Method
    

    Method getType:Int()
        Return 2
    End Method
End Type

Type WorkWaypoint_S
    Global jinst:WorkWaypoint_S
    Field ID:JInteger

    Function jc:WorkWaypoint_S()
        If jinst = Null Then
            jinst = New WorkWaypoint_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.ID = SmallIntegerSingletonFactory_S.getInstance().getAt(25)
    End Method
End Type

