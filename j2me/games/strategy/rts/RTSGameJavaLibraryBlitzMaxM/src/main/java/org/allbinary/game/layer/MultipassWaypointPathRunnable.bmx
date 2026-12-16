' Generated Code Do Not Modify
' package org.allbinary.game.layer
' juses WaypointPathRunnableBase LogUtil BasicArrayListUtil MultipassState BasicArrayList NullUtil ARunnable Runnable RuntimeException CommonStrings Exception GeographicMapCellPosition PathFindingInfo WaypointBehaviorBase

Type MultipassWaypointPathRunnable Extends WaypointPathRunnableBase
    Field logUtil_t:LogUtil
    Field basicArrayListUtil_MultipassWaypointPathRunnable_t:BasicArrayListUtil
    Field multipassState_MultipassWaypointPathRunnable_t:MultipassState
    Field done_MultipassWaypointPathRunnable:Int
    Field list_MultipassWaypointPathRunnable_t:BasicArrayList
    Field pathFindingInfo_MultipassWaypointPathRunnable:Object
    Field FIRST_RUNNABLE_MultipassWaypointPathRunnable:Runnable
    Field SECOND_RUNNABLE_MultipassWaypointPathRunnable:Runnable
    Field END_RUNNABLE_MultipassWaypointPathRunnable:Runnable
    Field ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable:Runnable
    Field currentPassRunnable_MultipassWaypointPathRunnable:Runnable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultipassWaypointPathRunnable()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicArrayListUtil_MultipassWaypointPathRunnable_t = BasicArrayListUtil_S.getInstance()
        Self.multipassState_MultipassWaypointPathRunnable_t = New MultipassState.jinit_MultipassState()
        Self.done_MultipassWaypointPathRunnable = False
        Self.list_MultipassWaypointPathRunnable_t = Self.basicArrayListUtil_MultipassWaypointPathRunnable_t.getImmutableInstance()
        Self.pathFindingInfo_MultipassWaypointPathRunnable = NullUtil_S.getInstance().NULL_OBJECT
        Self.FIRST_RUNNABLE_MultipassWaypointPathRunnable = New MultipassWaypointPathRunnable_FirstRunnable.jinit_MultipassWaypointPathRunnable_FirstRunnable(Self, Self)
        Self.SECOND_RUNNABLE_MultipassWaypointPathRunnable = New MultipassWaypointPathRunnable_SecondRunnable.jinit_MultipassWaypointPathRunnable_SecondRunnable(Self, Self)
        Self.END_RUNNABLE_MultipassWaypointPathRunnable = New MultipassWaypointPathRunnable_EndRunnable.jinit_MultipassWaypointPathRunnable_EndRunnable(Self, Self)
        Self.ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable = New MultipassWaypointPathRunnable_j1.jinit_MultipassWaypointPathRunnable_j1(Self)
        Self.currentPassRunnable_MultipassWaypointPathRunnable = Self.FIRST_RUNNABLE_MultipassWaypointPathRunnable
    End Method
    

    Method jinit_MultipassWaypointPathRunnable:MultipassWaypointPathRunnable()
        Self.jinit_WaypointPathRunnableBase()
        Self.jfields_MultipassWaypointPathRunnable()
        Return Self
    End Method
    

    Method setRunning(isRunning:Int)
        Self.runningP = isRunning
        If Self.runningP Then
            Self.reset()
            Self.done_MultipassWaypointPathRunnable = False
        End If
    End Method
    

    Method run()
        Local logUtil_l:LogUtil = LogUtil(LogUtil_S.getInstance())
        Try
            Self.currentPassRunnable_MultipassWaypointPathRunnable.run()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            logUtil_l.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            Self.setRunning(False)
        End Try
    End Method
    

    Method reset2()
        Self.multipassState_MultipassWaypointPathRunnable_t.step_ = 0
        Self.multipassState_MultipassWaypointPathRunnable_t.iteration = 0
        Self.multipassState_MultipassWaypointPathRunnable_t.iteration2 = 0
        Self.pathFindingInfo_MultipassWaypointPathRunnable = NullUtil_S.getInstance().NULL_OBJECT
    End Method
    

    Method finish()
        Self.reset2()
        Self.currentPassRunnable_MultipassWaypointPathRunnable = Self.ALREADY_ENDED_RUNNABLE_MultipassWaypointPathRunnable
        Self.done_MultipassWaypointPathRunnable = True
    End Method
    

    Method isDone:Int()
        Return Self.done_MultipassWaypointPathRunnable
    End Method
    

    Method reset()
        Self.reset2()
        Self.currentPassRunnable_MultipassWaypointPathRunnable = Self.FIRST_RUNNABLE_MultipassWaypointPathRunnable
        Self.done_MultipassWaypointPathRunnable = False
    End Method
    

    Method processFirstRunnable()
        Try
            Self.pathFindingLayer.getWaypointRunnableLogHelper().start(Self.pathFindingLayer)
            Self.reset2()
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.pathFindingLayer.getCurrentGeographicMapCellPosition())
            If geographicMapCellPosition_l = Null Then
                Throw New Exception.jinit_Exception("Should never be running here")
            End If
            Self.pathFindingInfo_MultipassWaypointPathRunnable = Self.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition_l)
            Local localPathFindingInfo:PathFindingInfo = jcast_MultipassWaypointPathRunnable_pathfindinginfo(Self.pathFindingInfo_MultipassWaypointPathRunnable)
            Self.list_MultipassWaypointPathRunnable_t = BasicArrayList(Self.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition_l, localPathFindingInfo, Self.multipassState_MultipassWaypointPathRunnable_t))
            If Self.list_MultipassWaypointPathRunnable_t <> Self.basicArrayListUtil_MultipassWaypointPathRunnable_t.getImmutableInstance() Then
                Self.END_RUNNABLE_MultipassWaypointPathRunnable.run()
            Else
                Self.currentPassRunnable_MultipassWaypointPathRunnable = Self.SECOND_RUNNABLE_MultipassWaypointPathRunnable
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            Self.setRunning(False)
            Self.finish()
        End Try
    End Method
    

    Method processSecondRunnable()
        Try
            Local geographicMapCellPosition_l:GeographicMapCellPosition = GeographicMapCellPosition(Self.pathFindingLayer.getCurrentGeographicMapCellPosition())
            Local localPathFindingInfo:PathFindingInfo = jcast_MultipassWaypointPathRunnable_pathfindinginfo(Self.pathFindingInfo_MultipassWaypointPathRunnable)
            Self.list_MultipassWaypointPathRunnable_t = BasicArrayList(Self.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition_l, localPathFindingInfo, Self.multipassState_MultipassWaypointPathRunnable_t))
            If Self.list_MultipassWaypointPathRunnable_t <> Self.basicArrayListUtil_MultipassWaypointPathRunnable_t.getImmutableInstance() Then
                Self.END_RUNNABLE_MultipassWaypointPathRunnable.run()
            End If
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            Self.setRunning(False)
            Self.finish()
        End Try
    End Method
    

    Method processEndRunnable()
        Try
            Local waypointBehavior:WaypointBehaviorBase = WaypointBehaviorBase(Self.pathFindingLayer.getWaypointBehavior())
            waypointBehavior.setWaypointPathsList(Self.list_MultipassWaypointPathRunnable_t)
            Self.pathFindingLayer.getWaypointRunnableLogHelper().end_(Self.pathFindingLayer)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings(CommonStrings_S.getInstance())
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.RUN, e)
            Self.setRunning(False)
        End Try
        Self.finish()
    End Method
End Type

Type MultipassWaypointPathRunnable_S
    Global jinst:MultipassWaypointPathRunnable_S

    Function jc:MultipassWaypointPathRunnable_S()
        If jinst = Null Then
            jinst = New MultipassWaypointPathRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MultipassWaypointPathRunnable_j1 Extends ARunnable
    Field jouter:MultipassWaypointPathRunnable

    Method jinit_MultipassWaypointPathRunnable_j1:MultipassWaypointPathRunnable_j1(jouter:MultipassWaypointPathRunnable)
        Self.jouter = jouter
        Self.jinit_ARunnable()
        Return Self
    End Method


        Method run()
            Throw New RuntimeException.jinit_RuntimeException()
        End Method
End Type

Type MultipassWaypointPathRunnable_FirstRunnable Extends ARunnable
    Field jouter_MultipassWaypointPathRunnable_FirstRunnable:MultipassWaypointPathRunnable
    Field multipassWaypointPathRunnable_FirstRunnable_t:MultipassWaypointPathRunnable
        

        Method jinit_MultipassWaypointPathRunnable_FirstRunnable:MultipassWaypointPathRunnable_FirstRunnable(jouter:MultipassWaypointPathRunnable, multipassWaypointPathRunnable_l:MultipassWaypointPathRunnable)
            Self.jouter_MultipassWaypointPathRunnable_FirstRunnable = jouter
            Self.jinit_ARunnable()
            Self.multipassWaypointPathRunnable_FirstRunnable_t = multipassWaypointPathRunnable_l
            Return Self
        End Method
        

        Method run()
            Self.multipassWaypointPathRunnable_FirstRunnable_t.processFirstRunnable()
        End Method
End Type

Type MultipassWaypointPathRunnable_FirstRunnable_S
    Global jinst:MultipassWaypointPathRunnable_FirstRunnable_S

    Function jc:MultipassWaypointPathRunnable_FirstRunnable_S()
        If jinst = Null Then
            jinst = New MultipassWaypointPathRunnable_FirstRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MultipassWaypointPathRunnable_SecondRunnable Extends ARunnable
    Field jouter_MultipassWaypointPathRunnable_SecondRunnable:MultipassWaypointPathRunnable
    Field multipassWaypointPathRunnable_FirstRunnable_t:MultipassWaypointPathRunnable
        

        Method jinit_MultipassWaypointPathRunnable_SecondRunnable:MultipassWaypointPathRunnable_SecondRunnable(jouter:MultipassWaypointPathRunnable, multipassWaypointPathRunnable_l:MultipassWaypointPathRunnable)
            Self.jouter_MultipassWaypointPathRunnable_SecondRunnable = jouter
            Self.jinit_ARunnable()
            Self.multipassWaypointPathRunnable_FirstRunnable_t = multipassWaypointPathRunnable_l
            Return Self
        End Method
        

        Method run()
            Self.multipassWaypointPathRunnable_FirstRunnable_t.processSecondRunnable()
        End Method
End Type

Type MultipassWaypointPathRunnable_SecondRunnable_S
    Global jinst:MultipassWaypointPathRunnable_SecondRunnable_S

    Function jc:MultipassWaypointPathRunnable_SecondRunnable_S()
        If jinst = Null Then
            jinst = New MultipassWaypointPathRunnable_SecondRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Type MultipassWaypointPathRunnable_EndRunnable Extends ARunnable
    Field jouter_MultipassWaypointPathRunnable_EndRunnable:MultipassWaypointPathRunnable
    Field multipassWaypointPathRunnable_FirstRunnable_t:MultipassWaypointPathRunnable
        

        Method jinit_MultipassWaypointPathRunnable_EndRunnable:MultipassWaypointPathRunnable_EndRunnable(jouter:MultipassWaypointPathRunnable, multipassWaypointPathRunnable_l:MultipassWaypointPathRunnable)
            Self.jouter_MultipassWaypointPathRunnable_EndRunnable = jouter
            Self.jinit_ARunnable()
            Self.multipassWaypointPathRunnable_FirstRunnable_t = multipassWaypointPathRunnable_l
            Return Self
        End Method
        

        Method run()
            Self.multipassWaypointPathRunnable_FirstRunnable_t.processEndRunnable()
        End Method
End Type

Type MultipassWaypointPathRunnable_EndRunnable_S
    Global jinst:MultipassWaypointPathRunnable_EndRunnable_S

    Function jc:MultipassWaypointPathRunnable_EndRunnable_S()
        If jinst = Null Then
            jinst = New MultipassWaypointPathRunnable_EndRunnable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_MultipassWaypointPathRunnable_pathfindinginfo:PathFindingInfo(o:Object)
    Return PathFindingInfo(o)
End Function

