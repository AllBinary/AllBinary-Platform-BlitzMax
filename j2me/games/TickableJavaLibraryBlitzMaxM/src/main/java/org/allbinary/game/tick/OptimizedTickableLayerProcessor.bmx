' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses LayerProcessor OptimizedTickableLayerManager AllBinaryGameLayer AllBinaryLayerManager AllBinaryLayer Exception

Type OptimizedTickableLayerProcessor Extends LayerProcessor
    

    Method jinit_OptimizedTickableLayerProcessor:OptimizedTickableLayerProcessor()
        Self.jinit_LayerProcessor(New OptimizedTickableLayerManager.jinit_OptimizedTickableLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local tickableInterface:AllBinaryGameLayer = AllBinaryGameLayer(layerInterface)
        tickableInterface.processTick(allBinaryLayerManager_l)
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        If layerInterface.implmentsTickableInterface() Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
End Type

Type OptimizedTickableLayerProcessor_S
    Global jinst:OptimizedTickableLayerProcessor_S

    Function jc:OptimizedTickableLayerProcessor_S()
        If jinst = Null Then
            jinst = New OptimizedTickableLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

