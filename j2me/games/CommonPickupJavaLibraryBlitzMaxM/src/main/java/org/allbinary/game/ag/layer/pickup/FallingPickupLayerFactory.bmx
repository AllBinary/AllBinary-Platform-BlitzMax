' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup
' juses AllBinaryLayerFactoryInterface FallingPickupLayer RemoteInfo AllBinaryLayer Exception

Type FallingPickupLayerFactory Extends JObject Implements AllBinaryLayerFactoryInterface

    Method jinit_FallingPickupLayerFactory:FallingPickupLayerFactory()
        Return Self
    End Method
    

    Method getInstance:AllBinaryLayer()
        Return New FallingPickupLayer.jinit_FallingPickupLayer(RemoteInfo_S.jc().REMOTE_INFO)
    End Method
End Type

Type FallingPickupLayerFactory_S
    Global jinst:FallingPickupLayerFactory_S

    Function jc:FallingPickupLayerFactory_S()
        If jinst = Null Then
            jinst = New FallingPickupLayerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

