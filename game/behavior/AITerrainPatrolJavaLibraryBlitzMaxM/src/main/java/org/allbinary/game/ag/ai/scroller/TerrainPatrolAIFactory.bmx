' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses ArtificialIntelligenceInterfaceFactoryInterface BasePatrolAI SmallIntegerSingletonFactory TerrainPatrolAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type TerrainPatrolAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_TerrainPatrolAIFactory:TerrainPatrolAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        hashtable.put(BasePatrolAI_S.jc().MAX_DISTANCE, SmallIntegerSingletonFactory_S.getInstance().getAt(220))
        Return New TerrainPatrolAI.jinit_TerrainPatrolAI(hashtable, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type TerrainPatrolAIFactory_S
    Global jinst:TerrainPatrolAIFactory_S

    Function jc:TerrainPatrolAIFactory_S()
        If jinst = Null Then
            jinst = New TerrainPatrolAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

