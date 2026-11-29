' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses SequenceAI JInteger ArtificialIntelligenceInterface AllBinaryLayer GameInput GroupLayerManagerListener AllBinaryLayerManager Exception

Type NumberOnOwnGroupSequenceAI Extends SequenceAI
    Field numberOnSameTeam_NumberOnOwnGroupSequenceAI:JInteger[]
    

    Method jinit_NumberOnOwnGroupSequenceAI:NumberOnOwnGroupSequenceAI(numberOnSameTeam:JInteger[], artificialIntelligenceInterface_l:ArtificialIntelligenceInterface[], ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_SequenceAI(artificialIntelligenceInterface_l, ownerLayerInterface, gameInput_l)
        Self.numberOnSameTeam_NumberOnOwnGroupSequenceAI = numberOnSameTeam
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local layerInterface:AllBinaryLayer = Self.getOwnerLayerInterface()
        Local index:Int = Self.getIndex()
        If Self.numberOnSameTeam_NumberOnOwnGroupSequenceAI.Length > index Then
            Local size:Int = GroupLayerManagerListener_S.getInstance().getGroupSizeFromInterface(layerInterface)
            If Self.numberOnSameTeam_NumberOnOwnGroupSequenceAI[index].intValue() > size Then
                Self.next_()
            End If
        End If
        Super.processAI(allBinaryLayerManager_l)
    End Method
End Type

Type NumberOnOwnGroupSequenceAI_S
    Global jinst:NumberOnOwnGroupSequenceAI_S

    Function jc:NumberOnOwnGroupSequenceAI_S()
        If jinst = Null Then
            jinst = New NumberOnOwnGroupSequenceAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

