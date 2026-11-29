' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligenceInterfaceFactoryInterface HorizontaRotationManeuverAI ArtificialIntelligenceInterface ABHashtable AllBinaryLayer GameInput

Type HorizontalRotationManeuverAIFactory Extends JObject Implements ArtificialIntelligenceInterfaceFactoryInterface

    Method jinit_HorizontalRotationManeuverAIFactory:HorizontalRotationManeuverAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New HorizontaRotationManeuverAI.jinit_HorizontaRotationManeuverAI(ownerLayerInterface, gameInput_l)
    End Method
End Type

Type HorizontalRotationManeuverAIFactory_S
    Global jinst:HorizontalRotationManeuverAIFactory_S

    Function jc:HorizontalRotationManeuverAIFactory_S()
        If jinst = Null Then
            jinst = New HorizontalRotationManeuverAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

