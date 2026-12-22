' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI TrackingEventListenerInterface DestroyedEventListenerInterface MathUtil DirectionFactory GameTickTimeDelayHelperFactory GameTickTimeDelayHelper TimeDelayHelper BasicArrayListD BasicArrayList DirectionalInterface BasicVelocityProperties Canvas Direction AllBinaryLayer ArtificialIntelligenceInterface Visitor DirectionalCompositeInterface VelocityInterfaceCompositeInterface DestroyedEventHandler GameInput AllBinaryLayerManager Exception TrackingEventHandler TrackingEvent Group ForcedLogUtil EventStrings AllBinaryEventObject DestroyedEvent StringMaker StringUtil

Type DiveAndDirectionalTrackingAI Extends BasicAI Implements TrackingEventListenerInterface, DestroyedEventListenerInterface
    Field mathUtil_DiveAndDirectionalTrackingAI_t:MathUtil
    Field directionFactory_DiveAndDirectionalTrackingAI_t:DirectionFactory
    Field gameTickTimeDelayHelper_DiveAndDirectionalTrackingAI_t:GameTickTimeDelayHelper
    Field timeDelayHelper_DiveAndDirectionalTrackingAI_t:TimeDelayHelper
    Field list_DiveAndDirectionalTrackingAI_t:BasicArrayList
    Field directionalInterface_DiveAndDirectionalTrackingAI_t:DirectionalInterface
    Field velocityInterface_DiveAndDirectionalTrackingAI:BasicVelocityProperties
    Field directionToKeyMap_DiveAndDirectionalTrackingAI:Int[]
    Field initialDropped_DiveAndDirectionalTrackingAI:Int
    Field diveP_DiveAndDirectionalTrackingAI:Int
    Field directionOfTarget_DiveAndDirectionalTrackingAI:Direction
    Field MIN_DISTANCE_DiveAndDirectionalTrackingAI:Int
    Field lastTrackingLayerInterface_DiveAndDirectionalTrackingAI:AllBinaryLayer
    Field artificialIntelligenceInterface_DiveAndDirectionalTrackingAI_t:ArtificialIntelligenceInterface
    Field aiVistor_DiveAndDirectionalTrackingAI:Visitor
    Field lastDirection_DiveAndDirectionalTrackingAI:Direction

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DiveAndDirectionalTrackingAI()
        Self.mathUtil_DiveAndDirectionalTrackingAI_t = MathUtil_S.getInstance()
        Self.directionFactory_DiveAndDirectionalTrackingAI_t = DirectionFactory_S.getInstance()
        Self.gameTickTimeDelayHelper_DiveAndDirectionalTrackingAI_t = GameTickTimeDelayHelperFactory_S.getInstance()
        Self.timeDelayHelper_DiveAndDirectionalTrackingAI_t = New TimeDelayHelper.jinit_TimeDelayHelper(500)
        Self.list_DiveAndDirectionalTrackingAI_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.directionToKeyMap_DiveAndDirectionalTrackingAI = [Int(Canvas_S.jc().LEFT), Int(Canvas_S.jc().DOWN), Int(Canvas_S.jc().UP), Int(Canvas_S.jc().RIGHT)]
        Self.directionOfTarget_DiveAndDirectionalTrackingAI = Direction_S.getInstance(0)
        Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI = 40
        Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI = AllBinaryLayer_S.jc().NULL_ALLBINARY_LAYER
        Self.lastDirection_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().NO_DIRECTION
    End Method
    

    Method jinit_DiveAndDirectionalTrackingAI:DiveAndDirectionalTrackingAI(ownerLayerInterface:AllBinaryLayer, artificialIntelligenceInterface_l:ArtificialIntelligenceInterface, gameInput_l:GameInput, visitor_l:Visitor)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_DiveAndDirectionalTrackingAI()
        Self.aiVistor_DiveAndDirectionalTrackingAI = visitor_l
        Self.artificialIntelligenceInterface_DiveAndDirectionalTrackingAI_t = artificialIntelligenceInterface_l
        Local directionalCompositeInterface_l:DirectionalCompositeInterface = DirectionalCompositeInterface(Self.getOwnerLayerInterface())
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t = directionalCompositeInterface_l.getDirectionalInterface()
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Self.velocityInterface_DiveAndDirectionalTrackingAI = velocityInterfaceCompositeInterface_l.getVelocityProperties()
        DestroyedEventHandler_S.getInstance().addListenerInterface(Self)
        Self.init()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.isBeyondTarget() Then
            Self.init()
            Self.velocityInterface_DiveAndDirectionalTrackingAI.zero()
        End If
        If (Not Self.diveP_DiveAndDirectionalTrackingAI) Then
            Self.target(allBinaryLayerManager_l)
        Else
            Self.dive()
            Self.attack()
        End If
        Self.list_DiveAndDirectionalTrackingAI_t.clear()
    End Method
    

    Method init()
        Self.diveP_DiveAndDirectionalTrackingAI = False
        Self.directionOfTarget_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().NOT_BORDERED_WITH
        TrackingEventHandler_S.getInstance().addListenerInterface(Self)
    End Method
    

    Method target(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.list_DiveAndDirectionalTrackingAI_t.size() = 0 Then
            Return
        End If
        Local lastTrackingEvent:TrackingEvent = TrackingEvent(Self.list_DiveAndDirectionalTrackingAI_t.removeAt(0))
        Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI = lastTrackingEvent.getLayerInterface()
        Local layerInterface:AllBinaryLayer = Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local groupArray:Group[] = layerInterface.getGroupInterface()
        Local ownerGroupArray:Group[] = ownerLayerInterface.getGroupInterface()
        If groupArray = ownerGroupArray Then
            Return
        End If
        Local x:Int = Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getXP()
        Local y:Int = Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getYP()
        Local yDistance:Int = (ownerLayerInterface.getYP() - y) - ownerLayerInterface.getHeight()
        Local xDistance:Int = (ownerLayerInterface.getXP() - x) - ownerLayerInterface.getWidth()
        Local directionFactory_l:DirectionFactory = DirectionFactory_S.getInstance()
        If Self.mathUtil_DiveAndDirectionalTrackingAI_t.abs(yDistance) > Self.mathUtil_DiveAndDirectionalTrackingAI_t.abs(xDistance) Then
            If yDistance > Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI Then
                Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.UP
            ElseIf yDistance < -Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI Then
                Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.DOWN
            End If
        Else
            If xDistance > Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI Then
                Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.LEFT
            ElseIf xDistance < -Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI Then
                Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.RIGHT
            End If
        End If
        If (Not Self.initialDropped_DiveAndDirectionalTrackingAI) And (Self.directionOfTarget_DiveAndDirectionalTrackingAI <> directionFactory_l.NOT_BORDERED_WITH) Then
            Self.drop()
        End If
        If Self.initialDropped_DiveAndDirectionalTrackingAI Then
            If (Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.UP) Or (Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.DOWN) Then
                Self.verticalTargeting(x)
            ElseIf (Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.LEFT) Or (Self.directionOfTarget_DiveAndDirectionalTrackingAI = directionFactory_l.RIGHT) Then
                Self.horizontalTargeting(y)
            Else
                Self.artificialIntelligenceInterface_DiveAndDirectionalTrackingAI_t.processAI(allBinaryLayerManager_l)
            End If
        End If
    End Method
    

    Method verticalTargeting(x:Int)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        If ownerLayerInterface.getXP() < x Then
            Self.moveRight()
        End If
        If ownerLayerInterface.getXP() > x Then
            Self.moveLeft()
        End If
        If (ownerLayerInterface.getXP() > (x - 3)) And (ownerLayerInterface.getXP() < (x + 3)) Then
            Self.setDive()
        End If
    End Method
    

    Method horizontalTargeting(y:Int)
        Local ownerLayerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        If ownerLayerInterface.getYP() < y Then
            Self.moveDown()
        End If
        If ownerLayerInterface.getYP() > y Then
            Self.moveUp()
        End If
        If (ownerLayerInterface.getYP() > (y - 3)) And (ownerLayerInterface.getYP() < (y + 3)) Then
            Self.setDive()
        End If
    End Method
    

    Method setDive()
        Self.diveP_DiveAndDirectionalTrackingAI = True
        Self.velocityInterface_DiveAndDirectionalTrackingAI.zero()
        TrackingEventHandler_S.getInstance().removeListener(Self)
    End Method
    

    Method moveRight()
        Self.setLastDirection(Self.directionFactory_DiveAndDirectionalTrackingAI_t.RIGHT)
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t.setFrameByDirection(Self.lastDirection_DiveAndDirectionalTrackingAI)
        Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
    End Method
    

    Method moveLeft()
        Self.setLastDirection(Self.directionFactory_DiveAndDirectionalTrackingAI_t.LEFT)
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t.setFrameByDirection(Self.lastDirection_DiveAndDirectionalTrackingAI)
        Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
    End Method
    

    Method moveDown()
        Self.setLastDirection(Self.directionFactory_DiveAndDirectionalTrackingAI_t.DOWN)
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t.setFrameByDirection(Self.lastDirection_DiveAndDirectionalTrackingAI)
        Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
    End Method
    

    Method moveUp()
        Self.setLastDirection(Self.directionFactory_DiveAndDirectionalTrackingAI_t.UP)
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t.setFrameByDirection(Self.lastDirection_DiveAndDirectionalTrackingAI)
        Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
    End Method
    

    Method dive()
        Self.directionalInterface_DiveAndDirectionalTrackingAI_t.setFrameByDirection(Self.directionOfTarget_DiveAndDirectionalTrackingAI)
        Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
    End Method
    

    Method attack()
        Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
    End Method
    

    Method drop()
        If Self.timeDelayHelper_DiveAndDirectionalTrackingAI_t.isTime(Self.gameTickTimeDelayHelper_DiveAndDirectionalTrackingAI_t.startTime) Then
            Self.initialDropped_DiveAndDirectionalTrackingAI = True
            Self.aiVistor_DiveAndDirectionalTrackingAI.visit(Self)
        End If
    End Method
    

    Method isBeyondTarget:Int()
        If Self.directionOfTarget_DiveAndDirectionalTrackingAI = Self.directionFactory_DiveAndDirectionalTrackingAI_t.DOWN Then
            If Self.getOwnerLayerInterface().getYP() > (Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getYP() + Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI) Then
                Return True
            Else
                Return False
            End If
        ElseIf Self.directionOfTarget_DiveAndDirectionalTrackingAI = Self.directionFactory_DiveAndDirectionalTrackingAI_t.UP Then
            If Self.getOwnerLayerInterface().getYP() < (Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getYP() + Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI) Then
                Return True
            Else
                Return False
            End If
        ElseIf Self.directionOfTarget_DiveAndDirectionalTrackingAI = Self.directionFactory_DiveAndDirectionalTrackingAI_t.RIGHT Then
            If Self.getOwnerLayerInterface().getXP() > (Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getXP() + Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI) Then
                Return True
            Else
                Return False
            End If
        ElseIf Self.directionOfTarget_DiveAndDirectionalTrackingAI = Self.directionFactory_DiveAndDirectionalTrackingAI_t.LEFT Then
            If Self.getOwnerLayerInterface().getXP() < (Self.lastTrackingLayerInterface_DiveAndDirectionalTrackingAI.getXP() + Self.MIN_DISTANCE_DiveAndDirectionalTrackingAI) Then
                Return True
            Else
                Return False
            End If
        Else
            Return False
        End If
        Return False
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onMovement(trackingEvent_l:TrackingEvent)
        Self.list_DiveAndDirectionalTrackingAI_t.add(trackingEvent_l)
    End Method
    

    Method onDestroyed(destroyedEvent_l:DestroyedEvent)
        If Self.getOwnerLayerInterface() = destroyedEvent_l.getLayerInterface() Then
            TrackingEventHandler_S.getInstance().removeListener(Self)
            DestroyedEventHandler_S.getInstance().removeListener(Self)
            Self.list_DiveAndDirectionalTrackingAI_t.clear()
        End If
    End Method
    

    Method setLastDirection(lastDirection:Direction)
        Self.lastDirection_DiveAndDirectionalTrackingAI = lastDirection
        Local value:Int = Self.getLastDirection().getValue()
        If value < 4 Then
            Super.setLastKey(Self.directionToKeyMap_DiveAndDirectionalTrackingAI[value])
        End If
    End Method
    

    Method setLastKey(lastKey:Int)
        Super.setLastKey(lastKey)
        If Self.getLastKey() = Canvas_S.jc().LEFT Then
            Self.lastDirection_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().LEFT
        ElseIf Self.getLastKey() = Canvas_S.jc().DOWN Then
            Self.lastDirection_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().DOWN
        ElseIf Self.getLastKey() = Canvas_S.jc().UP Then
            Self.lastDirection_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().UP
        ElseIf Self.getLastKey() = Canvas_S.jc().RIGHT Then
            Self.lastDirection_DiveAndDirectionalTrackingAI = DirectionFactory_S.getInstance().RIGHT
        End If
    End Method
    

    Method getLastDirection:Direction()
        Return Self.lastDirection_DiveAndDirectionalTrackingAI
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(" LastDirection: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getLastDirection()))
        Return stringBuffer.toString()
    End Method
End Type

Type DiveAndDirectionalTrackingAI_S
    Global jinst:DiveAndDirectionalTrackingAI_S

    Function jc:DiveAndDirectionalTrackingAI_S()
        If jinst = Null Then
            jinst = New DiveAndDirectionalTrackingAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

