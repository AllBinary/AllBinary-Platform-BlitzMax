' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasicAI SmallIntegerSingletonFactory JInteger Canvas ABHashtable AllBinaryLayer GameInput Exception VelocityInterfaceCompositeInterface BasicVelocityProperties MathUtil

Type BasePatrolAI Extends BasicAI
    Field maxDistance:JInteger
    Field currentDistance:Int
    Field xTotalDistance:Int
    Field lastKeyDirection:Int
    Field keyDirection:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasePatrolAI()
        Self.lastKeyDirection = Canvas_S.jc().RIGHT
        Self.keyDirection = Canvas_S.jc().RIGHT
    End Method
    

    Method jinit_BasePatrolAI:BasePatrolAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_BasePatrolAI()
        Self.maxDistance = JInteger(hashtable.get(BasePatrolAI_S.jc().MAX_DISTANCE))
        Self.currentDistance = Self.maxDistance.intValue()
        Return Self
    End Method
    

    Method update()
        Self.updateTotalDistance()
        Self.changeDirectionIfReachedPacingAreaMax()
    End Method
    

    Method updateTotalDistance()
        Local velocityInterfaceCompositeInterface_l:VelocityInterfaceCompositeInterface = VelocityInterfaceCompositeInterface(Self.getOwnerLayerInterface())
        Local velocityProperties:BasicVelocityProperties = velocityInterfaceCompositeInterface_l.getVelocityProperties()
        Self.xTotalDistance :+ velocityProperties.getVelocityXBasicDecimalP().getScaled()
    End Method
    

    Method changeDirectionIfReachedPacingAreaMax()
        Local mathUtil_l:MathUtil = MathUtil_S.getInstance()
        Local totalDistance:Int = mathUtil_l.abs(Self.xTotalDistance)
        If totalDistance > Self.currentDistance Then
            Self.nextDirection()
        End If
    End Method
    

    Method nextDirection()
        If Self.lastKeyDirection = Canvas_S.jc().LEFT Then
            Self.keyDirection = Canvas_S.jc().RIGHT
            Self.lastKeyDirection = Self.keyDirection
            Self.xTotalDistance = 0
        ElseIf Self.lastKeyDirection = Canvas_S.jc().RIGHT Then
            Self.keyDirection = Canvas_S.jc().LEFT
            Self.lastKeyDirection = Self.keyDirection
            Self.xTotalDistance = 0
        End If
    End Method
    

    Method disable()
    End Method
End Type

Type BasePatrolAI_S
    Global jinst:BasePatrolAI_S
    Field MAX_DISTANCE:JInteger
    Field DIRECTION_ARRAY:JInteger
    Field FIRING_DISTANCE:JInteger
    Field SPEED:JInteger

    Function jc:BasePatrolAI_S()
        If jinst = Null Then
            jinst = New BasePatrolAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.MAX_DISTANCE = SmallIntegerSingletonFactory_S.getInstance().getAt(2)
        Self.DIRECTION_ARRAY = SmallIntegerSingletonFactory_S.getInstance().getAt(3)
        Self.FIRING_DISTANCE = SmallIntegerSingletonFactory_S.getInstance().getAt(4)
        Self.SPEED = SmallIntegerSingletonFactory_S.getInstance().getAt(5)
    End Method
End Type

