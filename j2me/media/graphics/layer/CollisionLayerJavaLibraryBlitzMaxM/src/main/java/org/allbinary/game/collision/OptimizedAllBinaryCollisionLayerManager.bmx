' Generated Code Do Not Modify
' package org.allbinary.game.collision
' juses ABLayerManager LayerManagerNoDebug

Type OptimizedAllBinaryCollisionLayerManager Extends ABLayerManager
    

    Method jinit_OptimizedAllBinaryCollisionLayerManager:OptimizedAllBinaryCollisionLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type OptimizedAllBinaryCollisionLayerManager_S
    Global jinst:OptimizedAllBinaryCollisionLayerManager_S

    Function jc:OptimizedAllBinaryCollisionLayerManager_S()
        If jinst = Null Then
            jinst = New OptimizedAllBinaryCollisionLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

