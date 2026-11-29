' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses LayerInterface PickedUpLayerInterfaceFactoryInterface

Interface PickedUpLayerInterface Extends LayerInterface
    Method getPickedUpLayerInterfaceFactoryInterface:PickedUpLayerInterfaceFactoryInterface()
    Method setPickedUp()
End Interface

Type PickedUpLayerInterface_S
    Global jinst:PickedUpLayerInterface_S

    Function jc:PickedUpLayerInterface_S()
        If jinst = Null Then
            jinst = New PickedUpLayerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

