' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses BasicAI ArtificialIntelligenceInterface AllBinaryLayer GameInput AllBinaryLayerManager Exception

Type ArrayAI Extends BasicAI
    Field artificialIntelligenceInterfaceArray_ArrayAI:ArtificialIntelligenceInterface[]
    

    Method jinit_ArrayAI:ArrayAI(artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_BasicAI(ownerLayerInterface, gameInput_l)
        Self.artificialIntelligenceInterfaceArray_ArrayAI = artificialIntelligenceInterface_l
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local size:Int = Self.artificialIntelligenceInterfaceArray_ArrayAI.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.artificialIntelligenceInterfaceArray_ArrayAI[index].processAI(allBinaryLayerManager_l)
                index :+ 1
            Wend
        End If
    End Method
    

    Method getArtificialIntelligenceInterface:ArtificialIntelligenceInterface[]()
        Return Self.artificialIntelligenceInterfaceArray_ArrayAI
    End Method
End Type

Type ArrayAI_S
    Global jinst:ArrayAI_S

    Function jc:ArrayAI_S()
        If jinst = Null Then
            jinst = New ArrayAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

