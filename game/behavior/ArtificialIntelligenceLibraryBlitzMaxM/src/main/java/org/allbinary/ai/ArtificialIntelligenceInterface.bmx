' Generated Code Do Not Modify
' package org.allbinary.ai
' juses IdentifierInterface AllBinaryLayerManager Exception

Interface ArtificialIntelligenceInterface Extends IdentifierInterface
    Method processAI(layerManager:AllBinaryLayerManager)
End Interface

Type ArtificialIntelligenceInterface_S
    Global jinst:ArtificialIntelligenceInterface_S

    Function jc:ArtificialIntelligenceInterface_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

