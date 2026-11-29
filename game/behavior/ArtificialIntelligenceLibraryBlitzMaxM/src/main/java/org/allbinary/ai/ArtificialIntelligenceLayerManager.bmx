' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ABLayerManager LayerManagerNoDebug

Type ArtificialIntelligenceLayerManager Extends ABLayerManager
    

    Method jinit_ArtificialIntelligenceLayerManager:ArtificialIntelligenceLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type ArtificialIntelligenceLayerManager_S
    Global jinst:ArtificialIntelligenceLayerManager_S

    Function jc:ArtificialIntelligenceLayerManager_S()
        If jinst = Null Then
            jinst = New ArtificialIntelligenceLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

