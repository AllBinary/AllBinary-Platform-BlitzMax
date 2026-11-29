' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses PickedUpLayerInterfaceFactoryBase PickedUpLayerType IconLayer Animation AllBinaryLayer

Type PickedUpLayerInterfaceFactory Extends PickedUpLayerInterfaceFactoryBase
    Field pickedUpLayerType_PickedUpLayerInterfaceFactory_t:PickedUpLayerType
    Field iconLayer_PickedUpLayerInterfaceFactory_t:IconLayer
    Field animationInterface_PickedUpLayerInterfaceFactory:Animation
    

    Method jinit_PickedUpLayerInterfaceFactory:PickedUpLayerInterfaceFactory(pickeUpLayerType:PickedUpLayerType, iconLayer_l:IconLayer, animationInterface:Animation)
        Self.jinit_PickedUpLayerInterfaceFactoryBase()
        Self.pickedUpLayerType_PickedUpLayerInterfaceFactory_t = pickeUpLayerType
        Self.animationInterface_PickedUpLayerInterfaceFactory = animationInterface
        Self.iconLayer_PickedUpLayerInterfaceFactory_t = iconLayer_l
        Return Self
    End Method
    

    Method getIconLayer:AllBinaryLayer()
        Return Self.iconLayer_PickedUpLayerInterfaceFactory_t
    End Method
    

    Method getAnimationInterface:Animation()
        Return Self.animationInterface_PickedUpLayerInterfaceFactory
    End Method
    

    Method getPickedUpLayerType:PickedUpLayerType()
        Return Self.pickedUpLayerType_PickedUpLayerInterfaceFactory_t
    End Method
End Type

Type PickedUpLayerInterfaceFactory_S
    Global jinst:PickedUpLayerInterfaceFactory_S

    Function jc:PickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New PickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

