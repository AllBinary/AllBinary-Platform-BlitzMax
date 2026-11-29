' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasePatrolAI TrackingEventListenerInterface BasicArrayList TrackingEventHandler BasicArrayListD ABHashtable AllBinaryLayer GameInput Exception Direction DirectionFactory Canvas AllBinaryLayerManager TrackingEvent LayerInterface DirectionCompositeInterface JMath ForcedLogUtil EventStrings AllBinaryEventObject

Type PacePatrolAI Extends BasePatrolAI Implements TrackingEventListenerInterface
    Field trackingList_PacePatrolAI:BasicArrayList
    Field firingDistance_PacePatrolAI:Int
    Field isFollowLimitedByTerrain:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PacePatrolAI()
        Self.isFollowLimitedByTerrain = False
    End Method
    

    Method jinit_PacePatrolAI:PacePatrolAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasePatrolAI(hashtable, ownerLayerInterface, gameInput_l)
        Self.jfields_PacePatrolAI()
        TrackingEventHandler_S.getInstance().addListenerInterface(Self)
        Self.trackingList_PacePatrolAI = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Self.update()
        Local direction_l:Direction = Self.setFiringDirectionForTargetIfInRange()
        Local directionFactory_l:DirectionFactory = DirectionFactory_S.getInstance()
        If direction_l = directionFactory_l.LEFT Then
            If (Self.lastKeyDirection <> Self.keyDirection) Or (Not Self.isFollowLimitedByTerrain) Then
                Super.processKeyAI(Canvas_S.jc().LEFT)
            End If
            Self.keyDirection = Canvas_S.jc().LEFT
            Self.lastKeyDirection = Self.keyDirection
            Self.xTotalDistance = 0
            Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
        ElseIf direction_l = directionFactory_l.RIGHT Then
            If (Self.lastKeyDirection <> Self.keyDirection) Or (Not Self.isFollowLimitedByTerrain) Then
                Super.processKeyAI(Canvas_S.jc().RIGHT)
            End If
            Self.keyDirection = Canvas_S.jc().RIGHT
            Self.lastKeyDirection = Self.keyDirection
            Self.xTotalDistance = 0
            Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
        Else
            Super.processKeyAI(Self.keyDirection)
        End If
    End Method
    

    Method setFiringDirectionForTargetIfInRange:Direction()
        Local directionFactory_l:DirectionFactory = DirectionFactory_S.getInstance()
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local direction_l:Direction = directionFactory_l.NOT_BORDERED_WITH
        Local lastTrackingEvent:TrackingEvent
        Local lastTrackingLayerInterface:LayerInterface
        Local directionCompositeInterface_l:DirectionCompositeInterface
        Local size:Int = Self.trackingList_PacePatrolAI.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            lastTrackingEvent = TrackingEvent(Self.trackingList_PacePatrolAI.get(0))
            lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface()
            Local x:Int = lastTrackingLayerInterface.getXP()
            Local y:Int = lastTrackingLayerInterface.getYP()
            Local yDistance:Int = (ownerLayerInterface.getYP() - y) - ownerLayerInterface.getHeight()
            Local xDistance:Int = (ownerLayerInterface.getXP() - x) - ownerLayerInterface.getWidth()
            Local absXDistance:Int = JMath_S.abs(xDistance)
            Local absYDistance:Int = JMath_S.abs(yDistance)
            If absYDistance <= 100 Then
                If absXDistance < (Self.getFiringDistance() / 2) Then
                    directionCompositeInterface_l = DirectionCompositeInterface(Self.getOwnerLayerInterface())
                    If (xDistance < 0) And (directionCompositeInterface_l.getDirection() = directionFactory_l.RIGHT) Then
                        direction_l = directionFactory_l.RIGHT
                    ElseIf (xDistance > 0) And (directionCompositeInterface_l.getDirection() = directionFactory_l.LEFT) Then
                        direction_l = directionFactory_l.LEFT
                    End If
                End If
            End If
                index :+ 1
            Wend
        End If
        Return direction_l
    End Method
    

    Method disable()
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onMovement(trackingEvent_l:TrackingEvent)
        Self.trackingList_PacePatrolAI.clear()
        Self.trackingList_PacePatrolAI.add(trackingEvent_l)
    End Method
    

    Method getFiringDistance:Int()
        Return Self.firingDistance_PacePatrolAI
    End Method
    

    Method setFiringDistance(firingDistance:Int)
        Self.firingDistance_PacePatrolAI = firingDistance
    End Method
End Type

Type PacePatrolAI_S
    Global jinst:PacePatrolAI_S

    Function jc:PacePatrolAI_S()
        If jinst = Null Then
            jinst = New PacePatrolAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

