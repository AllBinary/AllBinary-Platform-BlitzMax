' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasicAI SmallIntegerSingletonFactory JInteger TimeDelayHelper AllBinaryLayer GameInput Exception TimeFiredInterface GameTickTimeDelayHelperFactory Canvas AllBinaryLayerManager

Type TimedFireAI Extends BasicAI
    Field maxFireDelayTimeHelper:TimeDelayHelper
    Field delay_TimedFireAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TimedFireAI()
        Self.maxFireDelayTimeHelper = New TimeDelayHelper.jinit_TimeDelayHelper(0)
    End Method
    

    Method jinit_TimedFireAI:TimedFireAI(delay:Int, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_TimedFireAI()
        Self.delay_TimedFireAI = delay
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local timeFiredInterface_l:TimeFiredInterface = TimeFiredInterface(Self.getOwnerLayerInterface())
        If Self.maxFireDelayTimeHelper.isTime(GameTickTimeDelayHelperFactory_S.getInstance().startTime) And ((timeFiredInterface_l.getLastFireTime() + Self.maxFireDelayTimeHelper.delay) < Self.maxFireDelayTimeHelper.getStartTime()) Then
            Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
            Self.maxFireDelayTimeHelper.delay = Self.delay_TimedFireAI
        End If
    End Method
End Type

Type TimedFireAI_S
    Global jinst:TimedFireAI_S
    Field TIME:JInteger

    Function jc:TimedFireAI_S()
        If jinst = Null Then
            jinst = New TimedFireAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.TIME = SmallIntegerSingletonFactory_S.getInstance().getAt(1)
    End Method
End Type

