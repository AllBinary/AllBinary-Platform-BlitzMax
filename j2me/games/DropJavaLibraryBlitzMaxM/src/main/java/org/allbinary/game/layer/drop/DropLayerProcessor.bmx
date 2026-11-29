' Generated Code Do Not Modify
' package org.allbinary.game.layer.drop
' juses BasicLayerProcessor BasicArrayList AllBinaryLayer DropLayerInterface AllBinaryLayerManager Exception

Type DropLayerProcessor Extends BasicLayerProcessor
    

    Method jinit_DropLayerProcessor:DropLayerProcessor()
        Self.jinit_BasicLayerProcessor()
        Return Self
    End Method
    

    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local list:BasicArrayList = Self.getList()
        Local size:Int = list.size()
        Local layerInterface:AllBinaryLayer
        Local dropLayerInterface_l:DropLayerInterface
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            layerInterface = AllBinaryLayer(list.objectArray[index])
            dropLayerInterface_l = DropLayerInterface(layerInterface)
            layerInterface = AllBinaryLayer(dropLayerInterface_l.getDroppedLayer())
            allBinaryLayerManager_l.append(layerInterface)
                index :+ 1
            Wend
        End If
        list.clear()
    End Method
End Type

Type DropLayerProcessor_S
    Global jinst:DropLayerProcessor_S
    Field LAYER_PROCESSOR:BasicLayerProcessor

    Function jc:DropLayerProcessor_S()
        If jinst = Null Then
            jinst = New DropLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.LAYER_PROCESSOR = New DropLayerProcessor.jinit_DropLayerProcessor()
    End Method
    

    Function getInstance:BasicLayerProcessor()
        Return DropLayerProcessor_S.jc().LAYER_PROCESSOR
    End Function
End Type

