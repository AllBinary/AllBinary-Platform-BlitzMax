' Generated Code Do Not Modify
' package org.allbinary.game.multiplayer.layer
' juses CollidableDestroyableDamageableLayer MultiPlayerGameLayerInterface RemoteInfo Group Rectangle ViewPositionBase MultiplayerBehavior

Type MultiPlayerGameLayer Extends CollidableDestroyableDamageableLayer Implements MultiPlayerGameLayerInterface
    

    Method jinit_MultiPlayerGameLayer:MultiPlayerGameLayer(remoteInfo_l:RemoteInfo, groupInterface:Group[], name:String, layerInfo:Rectangle, viewPosition:ViewPositionBase)
        Self.jinit_CollidableDestroyableDamageableLayer(groupInterface, name, layerInfo, viewPosition)
        Return Self
    End Method
    

    Method getMultiplayerBehavior:MultiplayerBehavior()
        Return MultiplayerBehavior_S.jc().NULL_MULTIPLAYER_BEHAVIOR
    End Method
    

    Method setPingInfo(show:Int)
    End Method
    

    Method setFiring(firing:Int)
    End Method
    

    Method getFiring:Int()
        Return 0
    End Method
End Type

Type MultiPlayerGameLayer_S
    Global jinst:MultiPlayerGameLayer_S

    Function jc:MultiPlayerGameLayer_S()
        If jinst = Null Then
            jinst = New MultiPlayerGameLayer_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

