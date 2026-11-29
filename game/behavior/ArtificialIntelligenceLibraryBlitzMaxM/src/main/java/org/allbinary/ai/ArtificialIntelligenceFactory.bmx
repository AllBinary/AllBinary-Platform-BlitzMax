' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ArtificialIntelligenceFactoryInterface RuntimeException ArtificialIntelligence Exception

Type ArtificialIntelligenceFactory Extends JObject Implements ArtificialIntelligenceFactoryInterface

    Method jinit_ArtificialIntelligenceFactory:ArtificialIntelligenceFactory()
        Return Self
    End Method
    

    Method getInstance:ArtificialIntelligence(anyType:Object)
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type ArtificialIntelligenceFactory_S
    Global jinst:ArtificialIntelligenceFactory_S

    Function jc:ArtificialIntelligenceFactory_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

