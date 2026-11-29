' Generated Code Do Not Modify
' package org.allbinary.game.tick
' juses ABLayerManager LayerManagerNoDebug

Type TickableLayerManager Extends ABLayerManager
    

    Method jinit_TickableLayerManager:TickableLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type TickableLayerManager_S
    Global jinst:TickableLayerManager_S

    Function jc:TickableLayerManager_S()
        If jinst = Null Then
            jinst = New TickableLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

