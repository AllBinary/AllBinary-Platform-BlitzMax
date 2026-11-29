' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.sequence
' juses SequenceAI ArtificialIntelligenceInterface AllBinaryLayer GameInput AllBinaryLayerManager Exception

Type NumberLayersSequenceAI Extends SequenceAI
    Field numberOfLayersLeft_NumberLayersSequenceAI:Int
    

    Method jinit_NumberLayersSequenceAI:NumberLayersSequenceAI(numberOfEnemiesLeft:Int, artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_SequenceAI(artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
        Self.numberOfLayersLeft_NumberLayersSequenceAI = numberOfEnemiesLeft
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        If Self.getIndex() = 0 Then
            If allBinaryLayerManager_l.getSize() < Self.numberOfLayersLeft_NumberLayersSequenceAI Then
                Self.setIndex(1)
            End If
        End If
        Super.processAI(allBinaryLayerManager_l)
    End Method
End Type

Type NumberLayersSequenceAI_S
    Global jinst:NumberLayersSequenceAI_S

    Function jc:NumberLayersSequenceAI_S()
        If jinst = Null Then
            jinst = New NumberLayersSequenceAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

