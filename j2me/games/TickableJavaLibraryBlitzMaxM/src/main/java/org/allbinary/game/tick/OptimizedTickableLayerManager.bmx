' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses ABLayerManager LayerManagerNoDebug

Type OptimizedTickableLayerManager Extends ABLayerManager
    

    Method jinit_OptimizedTickableLayerManager:OptimizedTickableLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type OptimizedTickableLayerManager_S
    Global jinst:OptimizedTickableLayerManager_S

    Function jc:OptimizedTickableLayerManager_S()
        If jinst = Null Then
            jinst = New OptimizedTickableLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

