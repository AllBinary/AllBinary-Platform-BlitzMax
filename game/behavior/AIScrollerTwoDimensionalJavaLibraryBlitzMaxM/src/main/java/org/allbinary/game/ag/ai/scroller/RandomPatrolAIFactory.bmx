' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses ArtificialIntelligenceInterfaceFactoryInterface RandomPatrolAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type RandomPatrolAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_RandomPatrolAIFactory:RandomPatrolAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New RandomPatrolAI.jinit_RandomPatrolAI(hashtable, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type RandomPatrolAIFactory_S
    Global jinst:RandomPatrolAIFactory_S

    Function jc:RandomPatrolAIFactory_S()
        If jinst = Null Then
            jinst = New RandomPatrolAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

