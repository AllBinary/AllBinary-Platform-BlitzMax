' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LayerProcessor OptimizedGameInputLayerManager AllBinaryGameLayer AllBinaryLayerManager AllBinaryLayer Exception

Type OptimizedGameInputLayerProcessorForCollidableLayer Extends LayerProcessor
    

    Method jinit_OptimizedGameInputLayerProcessorForCollidableLayer:OptimizedGameInputLayerProcessorForCollidableLayer()
        Self.jinit_LayerProcessor(New OptimizedGameInputLayerManager.jinit_OptimizedGameInputLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local gameInputInterface:AllBinaryGameLayer = AllBinaryGameLayer(layerInterface)
        gameInputInterface.processInput(allBinaryLayerManager_l)
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        If layerInterface.implmentsGameInputInterface() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type OptimizedGameInputLayerProcessorForCollidableLayer_S
    Global jinst:OptimizedGameInputLayerProcessorForCollidableLayer_S

    Function jc:OptimizedGameInputLayerProcessorForCollidableLayer_S()
        If jinst = Null Then
            jinst = New OptimizedGameInputLayerProcessorForCollidableLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

