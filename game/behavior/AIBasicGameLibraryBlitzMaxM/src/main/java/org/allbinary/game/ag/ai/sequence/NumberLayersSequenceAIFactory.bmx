' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.sequence
' juses NumberLayersSequenceAI ArtificialIntelligenceInterface AllBinaryLayer GameInput

Type NumberLayersSequenceAIFactory Extends JObject

    Method jinit_NumberLayersSequenceAIFactory:NumberLayersSequenceAIFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligenceInterface(numberOfEnemiesLeft:Int, artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Return New NumberLayersSequenceAI.jinit_NumberLayersSequenceAI(numberOfEnemiesLeft, artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
    End Method
End Type

Type NumberLayersSequenceAIFactory_S
    Global jinst:NumberLayersSequenceAIFactory_S

    Function jc:NumberLayersSequenceAIFactory_S()
        If jinst = Null Then
            jinst = New NumberLayersSequenceAIFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

