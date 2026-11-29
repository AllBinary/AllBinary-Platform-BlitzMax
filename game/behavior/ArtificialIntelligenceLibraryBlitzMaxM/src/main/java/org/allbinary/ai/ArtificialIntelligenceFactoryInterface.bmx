' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ArtificialIntelligence Exception

Interface ArtificialIntelligenceFactoryInterface
    Method getInstance:ArtificialIntelligence(anyType:Object)
End Interface

Type ArtificialIntelligenceFactoryInterface_S
    Global jinst:ArtificialIntelligenceFactoryInterface_S

    Function jc:ArtificialIntelligenceFactoryInterface_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

