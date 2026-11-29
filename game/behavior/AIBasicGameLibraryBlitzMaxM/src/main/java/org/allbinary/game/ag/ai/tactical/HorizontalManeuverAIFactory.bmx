' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.tactical
' juses ArtificialIntelligenceInterfaceFactoryInterface HorizontalManeuverAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type HorizontalManeuverAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_HorizontalManeuverAIFactory:HorizontalManeuverAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New HorizontalManeuverAI.jinit_HorizontalManeuverAI(ownerLayerInterface, gameInput_l)
    End Method
End Type

Type HorizontalManeuverAIFactory_S
    Global jinst:HorizontalManeuverAIFactory_S

    Function jc:HorizontalManeuverAIFactory_S()
        If jinst = Null Then
            jinst = New HorizontalManeuverAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

