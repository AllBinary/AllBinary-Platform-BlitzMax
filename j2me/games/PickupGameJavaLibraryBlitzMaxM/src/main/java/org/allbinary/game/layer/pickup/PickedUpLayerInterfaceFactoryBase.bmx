' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerInterfaceFactoryInterface RuntimeException AllBinaryLayer Animation PickedUpLayerType

Type PickedUpLayerInterfaceFactoryBase Extends JObject Implements PickedUpLayerInterfaceFactoryInterface

    Method jinit_PickedUpLayerInterfaceFactoryBase:PickedUpLayerInterfaceFactoryBase()
        Return Self
    End Method
    

    Method getIconLayer:AllBinaryLayer()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getAnimationInterface:Animation()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method getPickedUpLayerType:PickedUpLayerType()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
End Type

Type PickedUpLayerInterfaceFactoryBase_S
    Global jinst:PickedUpLayerInterfaceFactoryBase_S
    Field NULL_PICKED_UP_LAYER_FACTORY_BASE:PickedUpLayerInterfaceFactoryBase

    Function jc:PickedUpLayerInterfaceFactoryBase_S()
        If jinst = Null Then
            jinst = New PickedUpLayerInterfaceFactoryBase_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PICKED_UP_LAYER_FACTORY_BASE = New PickedUpLayerInterfaceFactoryBase.jinit_PickedUpLayerInterfaceFactoryBase()
    End Method
End Type

