' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LayerProcessorInterface CommonStrings ABLayerManager Exception AllBinaryLayerManager AllBinaryLayer

Type LayerProcessor Extends JObject Implements LayerProcessorInterface
    Field commonStrings_t:CommonStrings
    Field layerManager_LayerProcessor_t:ABLayerManager

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerProcessor()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_LayerProcessor:LayerProcessor(layerManager_l:ABLayerManager)
        Self.jfields_LayerProcessor()
        Self.layerManager_LayerProcessor_t = layerManager_l
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method isProcessorLayer:Int(layerInterface:AllBinaryLayer)
        Throw New Exception.jinit_Exception(Self.commonStrings_t.NOT_IMPLEMENTED)
    End Method
    

    Method getLayerManager:ABLayerManager()
        Return Self.layerManager_LayerProcessor_t
    End Method
    

    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local layerManager_l:ABLayerManager = Self.getLayerManager()
        Local size:Int = layerManager_l.getSize()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Self.processAt(allBinaryLayerManager_l, AllBinaryLayer(layerManager_l.getLayerAt(index)), index)
                index :+ 1
            Wend
        End If
    End Method
End Type

Type LayerProcessor_S
    Global jinst:LayerProcessor_S

    Function jc:LayerProcessor_S()
        If jinst = Null Then
            jinst = New LayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

