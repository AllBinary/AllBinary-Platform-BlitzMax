' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ABLayerManager LayerManagerNoDebug

Type OptimizedGameInputLayerManager Extends ABLayerManager
    

    Method jinit_OptimizedGameInputLayerManager:OptimizedGameInputLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type OptimizedGameInputLayerManager_S
    Global jinst:OptimizedGameInputLayerManager_S

    Function jc:OptimizedGameInputLayerManager_S()
        If jinst = Null Then
            jinst = New OptimizedGameInputLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

