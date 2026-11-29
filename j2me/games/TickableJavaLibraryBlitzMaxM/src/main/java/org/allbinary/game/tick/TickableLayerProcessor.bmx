' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses LayerProcessor TickableLayerManager TickableInterface AllBinaryLayerManager AllBinaryLayer Exception

Type TickableLayerProcessor Extends LayerProcessor
    

    Method jinit_TickableLayerProcessor:TickableLayerProcessor()
        Self.jinit_LayerProcessor(New TickableLayerManager.jinit_TickableLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local tickableInterface_l:TickableInterface = TickableInterface(layerInterface)
        tickableInterface_l.processTick(allBinaryLayerManager_l)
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

Type TickableLayerProcessor_S
    Global jinst:TickableLayerProcessor_S

    Function jc:TickableLayerProcessor_S()
        If jinst = Null Then
            jinst = New TickableLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

