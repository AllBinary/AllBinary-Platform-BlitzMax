' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface LurchRotationAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type LurchRotationAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_LurchRotationAIFactory:LurchRotationAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New LurchRotationAI.jinit_LurchRotationAI(ownerLayerInterface, gameInput_l)
    End Method
End Type

Type LurchRotationAIFactory_S
    Global jinst:LurchRotationAIFactory_S

    Function jc:LurchRotationAIFactory_S()
        If jinst = Null Then
            jinst = New LurchRotationAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

