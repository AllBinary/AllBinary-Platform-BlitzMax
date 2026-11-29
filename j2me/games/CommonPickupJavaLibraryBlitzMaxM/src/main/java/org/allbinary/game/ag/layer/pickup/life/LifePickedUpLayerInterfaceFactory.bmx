' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.life
' juses PickedUpLayerInterfaceFactory PickupProcessorInterface CountedPickedUpLayerInterfaceFactory PickedUpLayerInterfaceFactoryInterface Exception LifeLayerCircularStaticPool LifeLayerFactory PickedUpLayerTypeFactory IconLayerFactory FeaturedAnimationInterfaceFactoryInterfaceFactory LifeResources AllBinaryLayer

Type LifePickedUpLayerInterfaceFactory Extends PickedUpLayerInterfaceFactory Implements PickupProcessorInterface
    Field pool_LifePickedUpLayerInterfaceFactory:LifeLayerCircularStaticPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LifePickedUpLayerInterfaceFactory()
        Self.pool_LifePickedUpLayerInterfaceFactory = New LifeLayerCircularStaticPool.jinit_LifeLayerCircularStaticPool(New LifeLayerFactory.jinit_LifeLayerFactory(), 1)
    End Method
    

    Method jinit_LifePickedUpLayerInterfaceFactory:LifePickedUpLayerInterfaceFactory()
        Self.jinit_PickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory_S.getInstance().LIFE, IconLayerFactory_S.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(LifeResources_S.getInstance().RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(LifeResources_S.getInstance().RESOURCE).getInstance(0))
        Self.jfields_LifePickedUpLayerInterfaceFactory()
        Return Self
    End Method
    

    Method getTotal:Int()
        Return 1
    End Method
    

    Method process(sourceLayerInterface:AllBinaryLayer)
        Self.pool_LifePickedUpLayerInterfaceFactory.visit(sourceLayerInterface)
    End Method
End Type

Type LifePickedUpLayerInterfaceFactory_S
    Global jinst:LifePickedUpLayerInterfaceFactory_S
    Field pickedUpLayerInterfaceFactoryInterface_t:PickedUpLayerInterfaceFactoryInterface

    Function jc:LifePickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New LifePickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pickedUpLayerInterfaceFactoryInterface_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
    End Method
    

    Function init()
        LifePickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t = New LifePickedUpLayerInterfaceFactory.jinit_LifePickedUpLayerInterfaceFactory()
    End Function
    

    Function getInstance:PickedUpLayerInterfaceFactoryInterface()
        Return LifePickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t
    End Function
End Type

