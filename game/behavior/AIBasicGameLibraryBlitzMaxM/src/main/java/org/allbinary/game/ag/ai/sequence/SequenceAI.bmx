' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.sequence
' juses ArrayAI ArtificialIntelligenceInterface AllBinaryLayer GameInput AllBinaryLayerManager Exception ArtificialIntelligence ArtificialIntelligenceTransitionInterface StringMaker StringUtil

Type SequenceAI Extends ArrayAI
    Field index_SequenceAI:Int
    

    Method jinit_SequenceAI:SequenceAI(artificialIntelligenceInterfaceArray:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_ArrayAI(artificialIntelligenceInterfaceArray, ownerLayerInterface, gameInput_l)
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        ArtificialIntelligenceInterface(JR.agetO(Self.getArtificialIntelligenceInterface(), Self.index_SequenceAI)).processAI(allBinaryLayerManager_l)
    End Method
    

    Method next_()
        Self.index_SequenceAI :+ 1
        Local artificialIntelligenceInterface_l:ArtificialIntelligenceInterface = Self.getSelectedArtificialIntelligenceInterface()
        If artificialIntelligenceInterface_l.getId() = ArtificialIntelligence_S.jc().AI_ID Then
            Local artificialIntelligenceTransitionInterface_l:ArtificialIntelligenceTransitionInterface = ArtificialIntelligenceTransitionInterface(artificialIntelligenceInterface_l)
            artificialIntelligenceTransitionInterface_l.transition()
        End If
    End Method
    

    Method getIndex:Int()
        Return Self.index_SequenceAI
    End Method
    

    Method setIndex(index:Int)
        Self.index_SequenceAI = index
    End Method
    

    Method getSelectedArtificialIntelligenceInterface:ArtificialIntelligenceInterface()
        Return ArtificialIntelligenceInterface(JR.agetO(Self.getArtificialIntelligenceInterface(), Self.index_SequenceAI))
    End Method
    

    Method getName:String()
        Return SequenceAI_S.jc().SEQUENCE_AI
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(Super.toString())
        stringBuffer.append(" Selected AI: ")
        stringBuffer.append(StringUtil_S.getInstance().toString(Self.getSelectedArtificialIntelligenceInterface()))
        Return stringBuffer.toString()
    End Method
End Type

Type SequenceAI_S
    Global jinst:SequenceAI_S
    Field SEQUENCE_AI:String

    Function jc:SequenceAI_S()
        If jinst = Null Then
            jinst = New SequenceAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SEQUENCE_AI = "Sequence AI"
    End Method
End Type

