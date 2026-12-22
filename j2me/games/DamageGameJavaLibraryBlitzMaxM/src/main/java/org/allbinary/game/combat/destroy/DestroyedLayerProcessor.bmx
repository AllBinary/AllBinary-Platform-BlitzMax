' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy
' juses BasicLayerProcessor BasicArrayList DestroyedEventHandler DestroyEventCircularStaticPool DestroyedEvent AllBinaryLayer CommonStrings AllBinaryLayerManager Exception

Type DestroyedLayerProcessor Extends BasicLayerProcessor
    

    Method jinit_DestroyedLayerProcessor:DestroyedLayerProcessor()
        Self.jinit_BasicLayerProcessor()
        Return Self
    End Method
    

    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local list:BasicArrayList = Self.getList()
        Local size:Int = list.size()
        Local destroyedEventHandler_l:DestroyedEventHandler = DestroyedEventHandler_S.getInstance()
        Local destroyEventCircularStaticPool_l:DestroyEventCircularStaticPool = DestroyEventCircularStaticPool_S.getInstance()
        Local destroyedEvent_l:DestroyedEvent
        Local layerInterface:AllBinaryLayer
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local layerInterfaceCanBeNull:Object = list.objectArray[index]
            If layerInterfaceCanBeNull <> Null Then
                layerInterface = AllBinaryLayer(layerInterfaceCanBeNull)
                allBinaryLayerManager_l.remove(layerInterface)
                destroyedEvent_l = destroyEventCircularStaticPool_l.getInstanceForLayer(layerInterface)
                destroyedEventHandler_l.fireEvent(destroyedEvent_l)
                layerInterface.release_()
            Else
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            End If
                index :+ 1
            Wend
        End If
        list.clear()
    End Method
End Type

Type DestroyedLayerProcessor_S
    Global jinst:DestroyedLayerProcessor_S
    Field DESTROYED_LAYER_PROCESSOR:BasicLayerProcessor

    Function jc:DestroyedLayerProcessor_S()
        If jinst = Null Then
            jinst = New DestroyedLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.DESTROYED_LAYER_PROCESSOR = BasicLayerProcessor_S.jc().NULL_LAYER_PROCESSOR
    End Method
    

    Function init()
        DestroyedLayerProcessor_S.jc().DESTROYED_LAYER_PROCESSOR = New DestroyedLayerProcessor.jinit_DestroyedLayerProcessor()
    End Function
    

    Function getInstance:BasicLayerProcessor()
        Return DestroyedLayerProcessor_S.jc().DESTROYED_LAYER_PROCESSOR
    End Function
End Type

