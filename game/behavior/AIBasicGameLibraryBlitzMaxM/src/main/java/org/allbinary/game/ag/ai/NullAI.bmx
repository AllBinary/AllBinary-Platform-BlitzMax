' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai
' juses ArtificialIntelligence AllBinaryLayerManager Exception

Type NullAI Extends ArtificialIntelligence
    

    Method jinit_NullAI:NullAI()
        Self.jinit_ArtificialIntelligence()
        Return Self
    End Method
    

    Method processAI(allBinaryLayerManager_l:AllBinaryLayerManager)
    End Method
End Type

Type NullAI_S
    Global jinst:NullAI_S

    Function jc:NullAI_S()
        If jinst = Null Then
            jinst = New NullAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

