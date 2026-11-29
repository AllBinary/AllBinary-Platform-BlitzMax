' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses ArtificialIntelligenceInterfaceFactoryInterface HorizontalScreenPatrolAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type HorizontalScreenPatrolFiringAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_HorizontalScreenPatrolFiringAIFactory:HorizontalScreenPatrolFiringAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New HorizontalScreenPatrolAI.jinit_HorizontalScreenPatrolAI(hashtable, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type HorizontalScreenPatrolFiringAIFactory_S
    Global jinst:HorizontalScreenPatrolFiringAIFactory_S

    Function jc:HorizontalScreenPatrolFiringAIFactory_S()
        If jinst = Null Then
            jinst = New HorizontalScreenPatrolFiringAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

