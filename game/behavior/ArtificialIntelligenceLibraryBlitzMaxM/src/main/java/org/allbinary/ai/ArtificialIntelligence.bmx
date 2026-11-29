' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ArtificialIntelligenceInterface AllBinaryLayerManager Exception

Type ArtificialIntelligence Extends JObject Implements ArtificialIntelligenceInterface
    

    Method jinit_ArtificialIntelligence:ArtificialIntelligence()
        Return Self
    End Method
    

    Method processAI(layerManager:AllBinaryLayerManager)
    End Method
    

    Method getId:Int()
        Return 1
    End Method
End Type

Type ArtificialIntelligence_S
    Global jinst:ArtificialIntelligence_S
    Field AI_ID:Int
    Field instance:ArtificialIntelligence

    Function jc:ArtificialIntelligence_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligence_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.AI_ID = 2
        Self.instance = New ArtificialIntelligence.jinit_ArtificialIntelligence()
    End Method
    

    Function getInstance:ArtificialIntelligence()
        Return ArtificialIntelligence_S.jc().instance
    End Function
End Type

