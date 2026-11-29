' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses BasePatrolAI ABHashtable AllBinaryLayer GameInput Exception MyRandomFactory Canvas AllBinaryLayerManager

Type RandomPatrolAI Extends BasePatrolAI
    Field changedDirection_RandomPatrolAI:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RandomPatrolAI()
        Self.changedDirection_RandomPatrolAI = True
    End Method
    

    Method jinit_RandomPatrolAI:RandomPatrolAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasePatrolAI(hashtable, ownerLayerInterface, gameInput_l)
        Self.jfields_RandomPatrolAI()
        Self.updateRandomDistance()
        Return Self
    End Method
    

    Method updateRandomDistance()
        Self.currentDistance = MyRandomFactory_S.getInstance().getAbsoluteNextInt(Self.maxDistance.intValue())
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Super.update()
        Super.processKeyAI(Self.keyDirection)
        If Self.changedDirection_RandomPatrolAI Then
            Super.processKeyAI(Canvas_S.jc().KEY_NUM1)
            Self.updateRandomDistance()
            Self.changedDirection_RandomPatrolAI = False
        End If
    End Method
    

    Method nextDirection()
        Super.nextDirection()
        Self.changedDirection_RandomPatrolAI = True
    End Method
End Type

Type RandomPatrolAI_S
    Global jinst:RandomPatrolAI_S

    Function jc:RandomPatrolAI_S()
        If jinst = Null Then
            jinst = New RandomPatrolAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

