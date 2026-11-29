' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.health
' juses PickedUpLayerInterfaceFactory PickupProcessorInterface CountedPickedUpLayerInterfaceFactory PickedUpLayerInterfaceFactoryInterface Exception HealLayerCircularStaticPool HealLayerFactory PickedUpLayerTypeFactory IconLayerFactory FeaturedAnimationInterfaceFactoryInterfaceFactory HealthResources AllBinaryLayer

Type HealPickedUpLayerInterfaceFactory Extends PickedUpLayerInterfaceFactory Implements PickupProcessorInterface
    Field pool_HealPickedUpLayerInterfaceFactory:HealLayerCircularStaticPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HealPickedUpLayerInterfaceFactory()
        Self.pool_HealPickedUpLayerInterfaceFactory = New HealLayerCircularStaticPool.jinit_HealLayerCircularStaticPool(New HealLayerFactory.jinit_HealLayerFactory(), 1)
    End Method
    

    Method jinit_HealPickedUpLayerInterfaceFactory:HealPickedUpLayerInterfaceFactory()
        Self.jinit_PickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory_S.getInstance().HEAL, IconLayerFactory_S.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(HealthResources_S.getInstance().RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(HealthResources_S.getInstance().RESOURCE).getInstance(0))
        Self.jfields_HealPickedUpLayerInterfaceFactory()
        Return Self
    End Method
    

    Method getTotal:Int()
        Return 1
    End Method
    

    Method process(sourceLayerInterface:AllBinaryLayer)
        Self.pool_HealPickedUpLayerInterfaceFactory.visit(sourceLayerInterface)
    End Method
End Type

Type HealPickedUpLayerInterfaceFactory_S
    Global jinst:HealPickedUpLayerInterfaceFactory_S
    Field pickedUpLayerInterfaceFactoryInterface_t:PickedUpLayerInterfaceFactoryInterface

    Function jc:HealPickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New HealPickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pickedUpLayerInterfaceFactoryInterface_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
    End Method
    

    Function init()
        HealPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t = New HealPickedUpLayerInterfaceFactory.jinit_HealPickedUpLayerInterfaceFactory()
    End Function
    

    Function getInstance:PickedUpLayerInterfaceFactoryInterface()
        Return HealPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t
    End Function
End Type

