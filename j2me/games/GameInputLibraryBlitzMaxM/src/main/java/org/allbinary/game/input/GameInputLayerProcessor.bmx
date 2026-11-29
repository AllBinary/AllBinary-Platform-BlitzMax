' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses LayerProcessor GameInputLayerManager GameInputInterface AllBinaryLayerManager AllBinaryLayer Exception

Type GameInputLayerProcessor Extends LayerProcessor
    

    Method jinit_GameInputLayerProcessor:GameInputLayerProcessor()
        Self.jinit_LayerProcessor(New GameInputLayerManager.jinit_GameInputLayerManager())
        Return Self
    End Method
    

    Method processAt(allBinaryLayerManager_l:AllBinaryLayerManager, layerInterface:AllBinaryLayer, index:Int)
        Local gameInputInterface_l:GameInputInterface = GameInputInterface(layerInterface)
        gameInputInterface_l.processInput(allBinaryLayerManager_l)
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

Type GameInputLayerProcessor_S
    Global jinst:GameInputLayerProcessor_S

    Function jc:GameInputLayerProcessor_S()
        If jinst = Null Then
            jinst = New GameInputLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

