' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface InputFeatureFactory MultiKeyPressesAI KeyPressesAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput Exception

Type KeyPressesAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_KeyPressesAIFactory:KeyPressesAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local isSingleKeyProcessing:Int = InputFeatureFactory_S.getInstance().isSingleKeyProcessing()
        If isSingleKeyProcessing Then
            Return New KeyPressesAI.jinit_KeyPressesAI(hashtable, ownerLayerInterface, gameInput_l)
        Else
            Return New MultiKeyPressesAI.jinit_MultiKeyPressesAI(hashtable, ownerLayerInterface, gameInput_l)
        End If
        Return Null
    End Method
End Type

Type KeyPressesAIFactory_S
    Global jinst:KeyPressesAIFactory_S

    Function jc:KeyPressesAIFactory_S()
        If jinst = Null Then
            jinst = New KeyPressesAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

