' Generated Code Do Not Modify
' package org.allbinary.game.collision.layer
' juses ABLayerManager LayerManagerNoDebug

Type CollidableInterfaceLayerManager Extends ABLayerManager
    

    Method jinit_CollidableInterfaceLayerManager:CollidableInterfaceLayerManager()
        Self.jinit_ABLayerManager(LayerManagerNoDebug_S.getInstance())
        Return Self
    End Method
End Type

Type CollidableInterfaceLayerManager_S
    Global jinst:CollidableInterfaceLayerManager_S

    Function jc:CollidableInterfaceLayerManager_S()
        If jinst = Null Then
            jinst = New CollidableInterfaceLayerManager_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

