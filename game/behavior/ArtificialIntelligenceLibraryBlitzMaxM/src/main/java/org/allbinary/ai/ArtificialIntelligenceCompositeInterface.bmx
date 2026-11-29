' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ArtificialIntelligenceInterface Exception

Interface ArtificialIntelligenceCompositeInterface
    Method getArtificialIntelligenceInterface:ArtificialIntelligenceInterface()
End Interface

Type ArtificialIntelligenceCompositeInterface_S
    Global jinst:ArtificialIntelligenceCompositeInterface_S

    Function jc:ArtificialIntelligenceCompositeInterface_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

