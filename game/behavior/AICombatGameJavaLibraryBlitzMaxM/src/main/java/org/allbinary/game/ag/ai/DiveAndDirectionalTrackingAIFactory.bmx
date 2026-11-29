' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface BasicAI ThrustAIVisitorFactory BasicProbabilityAIDataFactory ABHashtable LastKeyAIVisitorFactory BasicRandomAIFactory ArtificialIntelligenceInterface DiveAndDirectionalTrackingAI Visitor AllBinaryLayer GameInput Exception

Type DiveAndDirectionalTrackingAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_DiveAndDirectionalTrackingAIFactory:DiveAndDirectionalTrackingAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Local visitorCanBeNull:Object = hashtable.get(BasicAI_S.jc().AI_VISITOR)
        If visitorCanBeNull = Null Then
            visitorCanBeNull = ThrustAIVisitorFactory_S.getInstance()
        End If
        Local hashtable2:ABHashtable = New BasicProbabilityAIDataFactory.jinit_BasicProbabilityAIDataFactory().getInstance()
        hashtable2.put(BasicAI_S.jc().AI_VISITOR, LastKeyAIVisitorFactory_S.getInstance())
        Local artificialIntelligenceInterface_l:ArtificialIntelligenceInterface = New BasicRandomAIFactory.jinit_BasicRandomAIFactory().getInstance(hashtable2, ownerLayerInterface, gameInput_l)
        Return New DiveAndDirectionalTrackingAI.jinit_DiveAndDirectionalTrackingAI(ownerLayerInterface, artificialIntelligenceInterface_l, gameInput_l, Visitor(visitorCanBeNull))
    End Method
End Type

Type DiveAndDirectionalTrackingAIFactory_S
    Global jinst:DiveAndDirectionalTrackingAIFactory_S

    Function jc:DiveAndDirectionalTrackingAIFactory_S()
        If jinst = Null Then
            jinst = New DiveAndDirectionalTrackingAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

