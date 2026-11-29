' Generated Code Do Not Modify
' package org.allbinary.layer
' juses BasicLayerProcessorInterface ABLayerManager AllBinaryLayerManager AllBinaryLayer Exception

Interface LayerProcessorInterface Extends BasicLayerProcessorInterface
    Method getLayerManager:ABLayerManager()
    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
End Interface

Type LayerProcessorInterface_S
    Global jinst:LayerProcessorInterface_S

    Function jc:LayerProcessorInterface_S()
        If jinst = Null Then
            jinst = New LayerProcessorInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

