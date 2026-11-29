' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.sequence
' juses SequenceAI ArtificialIntelligenceInterface AllBinaryLayer GameInput AllBinaryLayerManager Exception

Type ComboSequenceAI Extends SequenceAI
    

    Method jinit_ComboSequenceAI:ComboSequenceAI(artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_SequenceAI(artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local artificialIntelligenceInterfaceArray:ArtificialIntelligenceInterface[] = Self.getArtificialIntelligenceInterface()
        Local size:Int = artificialIntelligenceInterfaceArray.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.setIndex(index)
            Super.processAI(allBinaryLayerManager_l)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type ComboSequenceAI_S
    Global jinst:ComboSequenceAI_S

    Function jc:ComboSequenceAI_S()
        If jinst = Null Then
            jinst = New ComboSequenceAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

