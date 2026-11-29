' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerType AllBinaryLayer Animation

Interface PickedUpLayerInterfaceFactoryInterface
    Method getPickedUpLayerType:PickedUpLayerType()
    Method getIconLayer:AllBinaryLayer()
    Method getAnimationInterface:Animation()
End Interface

Type PickedUpLayerInterfaceFactoryInterface_S
    Global jinst:PickedUpLayerInterfaceFactoryInterface_S

    Function jc:PickedUpLayerInterfaceFactoryInterface_S()
        If jinst = Null Then
            jinst = New PickedUpLayerInterfaceFactoryInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

