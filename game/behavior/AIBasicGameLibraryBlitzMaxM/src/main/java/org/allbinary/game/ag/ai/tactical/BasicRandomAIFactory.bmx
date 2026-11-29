' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.tactical
' juses ArtificialIntelligenceInterfaceFactoryInterface BasicAI Visitor Exception InputProbability BasicRandomAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type BasicRandomAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_BasicRandomAIFactory:BasicRandomAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local visitor_l:Visitor = Visitor(hashtable.get(BasicAI_S.jc().AI_VISITOR))
        If visitor_l = Null Then
            Throw New Exception.jinit_Exception("No Visitor Provided")
        End If
        Local inputProbability_l:InputProbability = InputProbability(hashtable.get(InputProbability_S.jc().INPUT_PROBABILITY))
        Return New BasicRandomAI.jinit_BasicRandomAI(ownerLayerInterface, gameInput_l, inputProbability_l, visitor_l)
    End Method
End Type

Type BasicRandomAIFactory_S
    Global jinst:BasicRandomAIFactory_S

    Function jc:BasicRandomAIFactory_S()
        If jinst = Null Then
            jinst = New BasicRandomAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

