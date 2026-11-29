' Generated Code Do Not Modify
' package org.allbinary.layer
' juses ABLayerManager LayerManagerNoDebug

Type SingleLayerLayerManager Extends ABLayerManager
    

    Method jinit_SingleLayerLayerManager:SingleLayerLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type SingleLayerLayerManager_S
    Global jinst:SingleLayerLayerManager_S

    Function jc:SingleLayerLayerManager_S()
        If jinst = Null Then
            jinst = New SingleLayerLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

