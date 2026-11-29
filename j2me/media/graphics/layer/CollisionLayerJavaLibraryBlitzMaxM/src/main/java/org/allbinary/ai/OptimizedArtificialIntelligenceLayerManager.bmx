' Generated Code Do Not Modify
' package org.allbinary.ai
' juses ABLayerManager LayerManagerNoDebug

Type OptimizedArtificialIntelligenceLayerManager Extends ABLayerManager
    

    Method jinit_OptimizedArtificialIntelligenceLayerManager:OptimizedArtificialIntelligenceLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type OptimizedArtificialIntelligenceLayerManager_S
    Global jinst:OptimizedArtificialIntelligenceLayerManager_S

    Function jc:OptimizedArtificialIntelligenceLayerManager_S()
        If jinst = Null Then
            jinst = New OptimizedArtificialIntelligenceLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

