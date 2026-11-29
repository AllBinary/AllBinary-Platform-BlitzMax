' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses ABLayerManager LayerManagerNoDebug

Type GameInputLayerManager Extends ABLayerManager
    

    Method jinit_GameInputLayerManager:GameInputLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type GameInputLayerManager_S
    Global jinst:GameInputLayerManager_S

    Function jc:GameInputLayerManager_S()
        If jinst = Null Then
            jinst = New GameInputLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

