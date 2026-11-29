' Generated Code Do Not Modify
' package org.allbinary.ai
' juses LayerProcessor OptimizedArtificialIntelligenceLayerManager CollidableCompositeLayer AllBinaryLayerManager AllBinaryLayer Exception

Type OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer Extends LayerProcessor
    

    Method jinit_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer()
        Self.jinit_LayerProcessor(New OptimizedArtificialIntelligenceLayerManager.jinit_OptimizedArtificialIntelligenceLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local artificialIntelligenceCompositeInterface:CollidableCompositeLayer = CollidableCompositeLayer(layerInterface)
        artificialIntelligenceCompositeInterface.getArtificialIntelligenceInterface().processAI(allBinaryLayerManager_l)
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        If layerInterface.implmentsArtificialIntelligenceCompositeInterface() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_S
    Global jinst:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_S

    Function jc:OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_S()
        If jinst = Null Then
            jinst = New OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

