' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses WaypointPathRunnableBase LogUtil WaypointBehaviorBase GeographicMapCellPosition Exception Thread CommonStrings

Type WaypointPathRunnable Extends WaypointPathRunnableBase
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WaypointPathRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_WaypointPathRunnable:WaypointPathRunnable()
        Self.jinit_WaypointPathRunnableBase()
        Self.jfields_WaypointPathRunnable()
        Return Self
    End Method
    

    Method run()
        Try
            Self.pathFindingLayer.getWaypointRunnableLogHelper().start(Self.pathFindingLayer)
            Local waypointBehavior:WaypointBehaviorBase = WaypointBehaviorBase(Self.pathFindingLayer.getWaypointBehavior())
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.pathFindingLayer.getCurrentGeographicMapCellPosition())
            If geographicMapCellPosition_l = Null Then
                Throw New Exception.jinit_Exception("Should never be running here")
            End If
            waypointBehavior.setWaypointPathsList(Self.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition_l))
            Self.pathFindingLayer.getWaypointRunnableLogHelper().end_(Self.pathFindingLayer)
            Thread_S.sleep(15:Long + (Self.priorityP * 2))
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            Self.setRunning(False)
        End Try
    End Method
    

    Method isDone:Int()
        Return True
    End Method
End Type

Type WaypointPathRunnable_S
    Global jinst:WaypointPathRunnable_S

    Function jc:WaypointPathRunnable_S()
        If jinst = Null Then
            jinst = New WaypointPathRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

