' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses ArtificialIntelligenceInterfaceFactoryInterface BasePatrolAI SmallIntegerSingletonFactory PacePatrolAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type PacePatrolAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_PacePatrolAIFactory:PacePatrolAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        hashtable.put(BasePatrolAI_S.jc().MAX_DISTANCE, SmallIntegerSingletonFactory_S.getInstance().getAt(220))
        Return New PacePatrolAI.jinit_PacePatrolAI(hashtable, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type PacePatrolAIFactory_S
    Global jinst:PacePatrolAIFactory_S

    Function jc:PacePatrolAIFactory_S()
        If jinst = Null Then
            jinst = New PacePatrolAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

