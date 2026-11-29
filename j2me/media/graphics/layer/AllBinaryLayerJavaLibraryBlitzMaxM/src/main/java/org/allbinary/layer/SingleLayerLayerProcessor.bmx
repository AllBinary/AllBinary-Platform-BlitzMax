' Generated Code Do Not Modify
' package org.allbinary.layer
' juses LayerProcessor SingleLayerLayerManager ABLayerManager AllBinaryLayer AllBinaryLayerManager Exception

Type SingleLayerLayerProcessor Extends LayerProcessor
    

    Method jinit_SingleLayerLayerProcessor:SingleLayerLayerProcessor()
        Self.jinit_LayerProcessor(New SingleLayerLayerManager.jinit_SingleLayerLayerManager())
        Return Self
    End Method
    

    Method process(allBinaryLayerManager_l:AllBinaryLayerManager)
        Local layerManager_l:ABLayerManager = Self.getLayerManager()
        Self.processAt(allBinaryLayerManager_l, AllBinaryLayer(layerManager_l.getLayerAt(0)), 0)
    End Method
End Type

Type SingleLayerLayerProcessor_S
    Global jinst:SingleLayerLayerProcessor_S

    Function jc:SingleLayerLayerProcessor_S()
        If jinst = Null Then
            jinst = New SingleLayerLayerProcessor_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

