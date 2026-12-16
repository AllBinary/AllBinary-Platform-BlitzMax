' Generated Code Do Not Modify
' package org.allbinary.game.layer.pickup
' juses AllBinaryLayerCircularPool PickupLayer PickedUpLayerInterface PickedUpLayerInterfaceFactoryInterface Exception

Type PickupLayerCircularStaticPool Extends AllBinaryLayerCircularPool
    

    Method jinit_PickupLayerCircularStaticPool:PickupLayerCircularStaticPool()
        Self.jinit_AllBinaryLayerCircularPool()
        Return Self
    End Method
    

    Method getInstanceXYZ:PickedUpLayerInterface(pickedUpLayerInterfaceFactoryInterface_l:PickedUpLayerInterfaceFactoryInterface, x:Int, y:Int, z:Int)
        Local pickupLayer_l:PickupLayer = PickupLayer(Self.getNextInstance())
        pickupLayer_l.initXYZ(x, y, z)
        pickupLayer_l.init(pickedUpLayerInterfaceFactoryInterface_l, pickedUpLayerInterfaceFactoryInterface_l.getAnimationInterface())
        Return pickupLayer_l
    End Method
End Type

Type PickupLayerCircularStaticPool_S
    Global jinst:PickupLayerCircularStaticPool_S
    Field SINGLETON:PickupLayerCircularStaticPool

    Function jc:PickupLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New PickupLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New PickupLayerCircularStaticPool.jinit_PickupLayerCircularStaticPool()
    End Method
    

    Function getInstance_a0:PickupLayerCircularStaticPool()
        Return PickupLayerCircularStaticPool_S.jc().SINGLETON
    End Function
End Type

