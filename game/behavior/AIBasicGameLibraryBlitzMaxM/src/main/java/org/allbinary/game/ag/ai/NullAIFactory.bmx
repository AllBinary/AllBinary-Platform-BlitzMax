' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface NullAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type NullAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_NullAIFactory:NullAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return NullAIFactory_S.jc().NULL_AI
    End Method
End Type

Type NullAIFactory_S
    Global jinst:NullAIFactory_S
    Field NULL_AI:NullAI

    Function jc:NullAIFactory_S()
        If jinst = Null Then
            jinst = New NullAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_AI = New NullAI.jinit_NullAI()
    End Method
    

    Function getInstance:ArtificialIntelligenceInterface()
        Return NullAIFactory_S.jc().NULL_AI
    End Function
End Type

