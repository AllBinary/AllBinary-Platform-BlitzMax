' Generated Code Do Not Modify
' package org.allbinary.layer
' juses ABLayerManager LayerManagerEventHandler LayerManagerEvent LayerProcessor LayerManagerNoDebug AllBinaryLayer Exception

Type AllBinaryLayerManager Extends ABLayerManager
    Field layerManagerEventHandler_AllBinaryLayerManager_t:LayerManagerEventHandler
    Field createLayerManagerEvent_AllBinaryLayerManager:LayerManagerEvent
    Field deleteLayerManagerEvent_AllBinaryLayerManager:LayerManagerEvent
    Field basicLayerProcessorArray_AllBinaryLayerManager:LayerProcessor[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AllBinaryLayerManager()
        Self.layerManagerEventHandler_AllBinaryLayerManager_t = LayerManagerEventHandler_S.getInstance()
        Self.createLayerManagerEvent_AllBinaryLayerManager = New LayerManagerEvent.jinit_LayerManagerEvent(Self, Self.layerManagerEventHandler_AllBinaryLayerManager_t.CREATE)
        Self.deleteLayerManagerEvent_AllBinaryLayerManager = New LayerManagerEvent.jinit_LayerManagerEvent(Self, Self.layerManagerEventHandler_AllBinaryLayerManager_t.DELETE_)
        Self.basicLayerProcessorArray_AllBinaryLayerManager = New LayerProcessor[0]
    End Method
    

    Method jinit_AllBinaryLayerManager:AllBinaryLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Self.jfields_AllBinaryLayerManager()
        Return Self
    End Method
    

    Method getLayerProcessorArray:LayerProcessor[]()
        Return Self.basicLayerProcessorArray_AllBinaryLayerManager
    End Method
    

    Method setLayerProcessorArray(layerProcessorArray:LayerProcessor[])
        Self.basicLayerProcessorArray_AllBinaryLayerManager = layerProcessorArray
    End Method
    

    Method log()
        Local size:Int = Self.basicLayerProcessorArray_AllBinaryLayerManager.Length
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local layerProcessorInterface:LayerProcessor = Self.basicLayerProcessorArray_AllBinaryLayerManager[index]
                index :+ 1
            Wend
        End If
    End Method
    

    Method append(layerInterface:AllBinaryLayer)
        If (Not Self.contains(layerInterface)) Then
            Self.appendProcessors(layerInterface)
            Super.append(layerInterface)
        End If
    End Method
    

    Method appendAt(layerInterface:AllBinaryLayer, index:Int)
        If (Not Self.contains(layerInterface)) Then
            Self.appendProcessors(layerInterface)
            Super.appendAt(layerInterface, index)
        End If
    End Method
    

    Method appendProcessors(layerInterface:AllBinaryLayer)
        Self.createLayerManagerEvent_AllBinaryLayerManager.setLayerInterface(layerInterface)
        Self.layerManagerEventHandler_AllBinaryLayerManager_t.fireEvent(Self.createLayerManagerEvent_AllBinaryLayerManager)
        Local layerProcessorInterface:LayerProcessor
        If 1 Then
            Local index:Int = Self.basicLayerProcessorArray_AllBinaryLayerManager.Length
            #jl2
            While JR.preAddI(index, -1) >= 0
            layerProcessorInterface = Self.basicLayerProcessorArray_AllBinaryLayerManager[index]
            If layerProcessorInterface.isProcessorLayer(layerInterface) Then
                layerProcessorInterface.getLayerManager().append(layerInterface)
            End If
            Wend
        End If
    End Method
    

    Method remove(layerInterface:AllBinaryLayer)
        Self.deleteLayerManagerEvent_AllBinaryLayerManager.setLayerInterface(layerInterface)
        Self.layerManagerEventHandler_AllBinaryLayerManager_t.fireDeleteEvent(Self.deleteLayerManagerEvent_AllBinaryLayerManager)
        Local layerProcessorInterface:LayerProcessor
        If 1 Then
            Local index:Int = Self.basicLayerProcessorArray_AllBinaryLayerManager.Length
            #jl3
            While JR.preAddI(index, -1) >= 0
            layerProcessorInterface = Self.basicLayerProcessorArray_AllBinaryLayerManager[index]
            layerProcessorInterface.getLayerManager().remove(layerInterface)
            Wend
        End If
        Super.remove(layerInterface)
    End Method
    

    Method process()
        Local layerProcessorInterface:LayerProcessor
        Local size:Int = Self.basicLayerProcessorArray_AllBinaryLayerManager.Length
        If 1 Then
            Local index:Int = 0
            #jl4
            While index < size
            layerProcessorInterface = Self.basicLayerProcessorArray_AllBinaryLayerManager[index]
            layerProcessorInterface.process(Self)
                index :+ 1
            Wend
        End If
    End Method
    

    Method cleanup()
        Local layerProcessorInterface:LayerProcessor
        Local size:Int = Self.basicLayerProcessorArray_AllBinaryLayerManager.Length
        If 1 Then
            Local index:Int = 0
            #jl5
            While index < size
            layerProcessorInterface = Self.basicLayerProcessorArray_AllBinaryLayerManager[index]
            layerProcessorInterface.getLayerManager().cleanup()
                index :+ 1
            Wend
        End If
        Super.cleanup()
    End Method
End Type

Type AllBinaryLayerManager_S
    Global jinst:AllBinaryLayerManager_S

    Function jc:AllBinaryLayerManager_S()
        If jinst = Null Then
            jinst = New AllBinaryLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

