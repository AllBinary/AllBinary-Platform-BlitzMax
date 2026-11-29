' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses TickableInterface BasicArrayList WaypointBase BasicArrayListS AllBinaryLayerManager Exception RuntimeException CollidableDestroyableDamageableLayer GeographicMapCellPosition GeographicMapCellHistory PathFindingLayerInterface BasicArrayListD

Type WaypointBehaviorBase Extends JObject Implements TickableInterface
    Field ownedWaypointList_WaypointBehaviorBase:BasicArrayList
    Field waypointOverridesAttacking:Int
    Field waypoint_WaypointBehaviorBase:WaypointBase
    Field steeringVisitorList_WaypointBehaviorBase:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointBehaviorBase()
        Self.waypointOverridesAttacking = True
        Self.waypoint_WaypointBehaviorBase = WaypointBase_S.jc().NULL_WAYPOINT_BASE
        Self.steeringVisitorList_WaypointBehaviorBase = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_WaypointBehaviorBase:WaypointBehaviorBase()
        Self.jfields_WaypointBehaviorBase()
        Self.ownedWaypointList_WaypointBehaviorBase = New BasicArrayListS.jinit_BasicArrayListS(1)
        Return Self
    End Method
    

    Method getName:String()
        Return JR.className(Self)
    End Method
    

    Method isRunning:Int()
        Return False
    End Method
    

    Method processTick(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
    

    Method getOwnedWaypointList:BasicArrayList()
        Return Self.ownedWaypointList_WaypointBehaviorBase
    End Method
    

    Method getWaypoint:WaypointBase()
        Return Self.waypoint_WaypointBehaviorBase
    End Method
    

    Method setWaypoint(waypoint:WaypointBase)
        Self.waypoint_WaypointBehaviorBase = waypoint
    End Method
    

    Method getSteeringVisitorList:BasicArrayList()
        Return Self.steeringVisitorList_WaypointBehaviorBase
    End Method
    

    Method getMovementLogicAsString:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isWaypointListEmptyOrOnlyTargets:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isInSensorRange:Int(layerInterface:CollidableDestroyableDamageableLayer, targetDistance:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentTargetLayerInterface:CollidableDestroyableDamageableLayer()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentTargetingStateString:String()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isTrackingWaypoint:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentPathGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getCurrentGeographicMapCellHistory:GeographicMapCellHistory()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method isWaypointOverridesAttacking:Int()
        Return Self.waypointOverridesAttacking
    End Method
    

    Method getNextUnvisitedPathGeographicMapCellPosition:GeographicMapCellPosition()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method needToMove:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setWaypointPathsList(waypointPathsList:BasicArrayList)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getWaypointPathsList:BasicArrayList()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setTarget(layerInterface:PathFindingLayerInterface)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method setTargetWithDistance(layerInterface:PathFindingLayerInterface, anotherTargetDistance:Int)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method clearTarget()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method updatePathOnTargetMove(reason:String)
    End Method
End Type

Type WaypointBehaviorBase_S
    Global jinst:WaypointBehaviorBase_S

    Function jc:WaypointBehaviorBase_S()
        If jinst = Null Then
            jinst = New WaypointBehaviorBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

