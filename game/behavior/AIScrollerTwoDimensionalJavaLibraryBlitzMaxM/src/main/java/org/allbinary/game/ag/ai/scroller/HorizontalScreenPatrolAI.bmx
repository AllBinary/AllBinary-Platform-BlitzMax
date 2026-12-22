' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasicAI Canvas DisplayInfoSingleton TimeDelayHelper SecondaryPlayerQueueFactory PlayerQueue Sound SmallIntegerSingletonFactory JInteger Exception ABHashtable AllBinaryLayer GameInput MyRandomFactory AllBinaryGameLayerManager AllBinaryLayerManager

Type HorizontalScreenPatrolAI Extends BasicAI
    Field keyDirection:Int
    Field displayInfoSingleton_HorizontalScreenPatrolAI_t:DisplayInfoSingleton
    Field firingX_HorizontalScreenPatrolAI:Int
    Field firedIndex_HorizontalScreenPatrolAI:Int
    Field MAX_FIRE_HorizontalScreenPatrolAI:Int
    Field timeDelayHelper_HorizontalScreenPatrolAI_t:TimeDelayHelper
    Field secondaryPlayerQueue_HorizontalScreenPatrolAI:PlayerQueue
    Field sound_HorizontalScreenPatrolAI_t:Sound

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HorizontalScreenPatrolAI()
        Self.keyDirection = Canvas_S.jc().LEFT
        Self.displayInfoSingleton_HorizontalScreenPatrolAI_t = DisplayInfoSingleton_S.getInstance()
        Self.firingX_HorizontalScreenPatrolAI = Self.displayInfoSingleton_HorizontalScreenPatrolAI_t.getLastHalfWidth()
        Self.firedIndex_HorizontalScreenPatrolAI = 0
        Self.MAX_FIRE_HorizontalScreenPatrolAI = 28
        Self.timeDelayHelper_HorizontalScreenPatrolAI_t = New TimeDelayHelper.jinit_TimeDelayHelper(240)
        Self.secondaryPlayerQueue_HorizontalScreenPatrolAI = SecondaryPlayerQueueFactory_S.getInstance()
    End Method
    

    Method jinit_HorizontalScreenPatrolAI:HorizontalScreenPatrolAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.jfields_HorizontalScreenPatrolAI()
        Self.sound_HorizontalScreenPatrolAI_t = jcast_HorizontalScreenPatrolAI_sound(hashtable.get(HorizontalScreenPatrolAI_S.jc().SOUND))
        If Self.sound_HorizontalScreenPatrolAI_t = Null Then
            Throw New Exception.jinit_Exception("No Sound Provided!!")
        End If
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Super.processKeyAI(Self.keyDirection)
        If Self.timeDelayHelper_HorizontalScreenPatrolAI_t.isTimeTNT() Then
            Local layerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
            Local currentOwnerLayerX:Int = layerInterface.getXP()
            If currentOwnerLayerX < -layerInterface.getWidth() Then
                Local y:Int = MyRandomFactory_S.getInstance().getAbsoluteNextIntAllowZero(50)
                Local jhaN80401:Int = (Self.displayInfoSingleton_HorizontalScreenPatrolAI_t.getLastWidth() + layerInterface.getWidth()) + 50; layerInterface.setPosition(jhaN80401, y, layerInterface.getZP())
                Self.firedIndex_HorizontalScreenPatrolAI = 0
                Self.firingX_HorizontalScreenPatrolAI = Self.displayInfoSingleton_HorizontalScreenPatrolAI_t.getLastHalfWidth() + MyRandomFactory_S.getInstance().getNextInt(Self.displayInfoSingleton_HorizontalScreenPatrolAI_t.getLastHalfWidth())
                Self.secondaryPlayerQueue_HorizontalScreenPatrolAI.add(Self.sound_HorizontalScreenPatrolAI_t)
            End If
            If (currentOwnerLayerX < Self.firingX_HorizontalScreenPatrolAI) And (currentOwnerLayerX > -layerInterface.getWidth()) Then
                Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
                Local gameLayerManager:AllBinaryGameLayerManager = AllBinaryGameLayerManager(allBinaryLayerManager_l)
                Local FIRE:Int = (gameLayerManager.getGameInfo().getCurrentLevel() + 12) Sar 2
                If FIRE > Self.MAX_FIRE_HorizontalScreenPatrolAI Then
                    FIRE = Self.MAX_FIRE_HorizontalScreenPatrolAI
                End If
                If Self.firedIndex_HorizontalScreenPatrolAI > FIRE Then
                    Self.firedIndex_HorizontalScreenPatrolAI = 0
                    Self.firingX_HorizontalScreenPatrolAI = JInteger_S.jc().MIN_VALUE
                End If
                Self.firedIndex_HorizontalScreenPatrolAI :+ 1
            End If
        End If
    End Method
    

    Method nextDirection()
    End Method
End Type

Type HorizontalScreenPatrolAI_S
    Global jinst:HorizontalScreenPatrolAI_S
    Field SOUND:JInteger

    Function jc:HorizontalScreenPatrolAI_S()
        If jinst = Null Then
            jinst = New HorizontalScreenPatrolAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SOUND = SmallIntegerSingletonFactory_S.getInstance().getAt(433)
    End Method
End Type

Function jcast_HorizontalScreenPatrolAI_sound:Sound(o:Object)
    Return Sound(o)
End Function

