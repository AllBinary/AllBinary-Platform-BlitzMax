' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface UpDownVectorAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type UpDownVectorAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_UpDownVectorAIFactory:UpDownVectorAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New UpDownVectorAI.jinit_UpDownVectorAI(ownerLayerInterface, gameInput_l)
    End Method
End Type

Type UpDownVectorAIFactory_S
    Global jinst:UpDownVectorAIFactory_S

    Function jc:UpDownVectorAIFactory_S()
        If jinst = Null Then
            jinst = New UpDownVectorAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

