' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses ArtificialIntelligenceInterfaceFactoryInterface ArtificialIntelligenceInterface RandomPatrolAI TimedFireAI ArrayAI ABHashtable AllBinaryLayer GameInput Exception

Type RandomPatrolFlockingFiringAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_RandomPatrolFlockingFiringAIFactory:RandomPatrolFlockingFiringAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[] = New ArtificialIntelligenceInterface[2]
        artificialIntelligenceInterface_l[0] = New RandomPatrolAI.jinit_RandomPatrolAI(hashtable, ownerLayerInterface, gameInput_l)
        artificialIntelligenceInterface_l[1] = New TimedFireAI.jinit_TimedFireAI(1800, ownerLayerInterface, gameInput_l)
        Return New ArrayAI.jinit_ArrayAI(artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type RandomPatrolFlockingFiringAIFactory_S
    Global jinst:RandomPatrolFlockingFiringAIFactory_S

    Function jc:RandomPatrolFlockingFiringAIFactory_S()
        If jinst = Null Then
            jinst = New RandomPatrolFlockingFiringAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

