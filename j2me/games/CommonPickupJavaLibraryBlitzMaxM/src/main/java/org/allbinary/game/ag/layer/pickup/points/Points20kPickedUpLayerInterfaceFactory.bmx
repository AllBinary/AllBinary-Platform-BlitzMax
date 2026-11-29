' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.points
' juses PickedUpLayerInterfaceFactory PickupProcessorInterface CountedPickedUpLayerInterfaceFactory PickedUpLayerInterfaceFactoryInterface Exception PointsLayerCircularStaticPool PointsLayerFactory GameConfigurationUtil PickedUpLayerTypeFactory IconLayerFactory FeaturedAnimationInterfaceFactoryInterfaceFactory PointsResources AllBinaryLayer

Type Points20kPickedUpLayerInterfaceFactory Extends PickedUpLayerInterfaceFactory Implements PickupProcessorInterface
    Field pool_Points20kPickedUpLayerInterfaceFactory:PointsLayerCircularStaticPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Points20kPickedUpLayerInterfaceFactory()
        Self.pool_Points20kPickedUpLayerInterfaceFactory = New PointsLayerCircularStaticPool.jinit_PointsLayerCircularStaticPool(New PointsLayerFactory.jinit_PointsLayerFactory(GameConfigurationUtil_S.getInstance().getCompetitionValue() * 20000), 1)
    End Method
    

    Method jinit_Points20kPickedUpLayerInterfaceFactory:Points20kPickedUpLayerInterfaceFactory()
        Self.jinit_PickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory_S.getInstance().POINTS, IconLayerFactory_S.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(PointsResources_S.getInstance().RESOURCE_2).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(PointsResources_S.getInstance().RESOURCE_2).getInstance(0))
        Self.jfields_Points20kPickedUpLayerInterfaceFactory()
        Return Self
    End Method
    

    Method getTotal:Int()
        Return 1
    End Method
    

    Method process(sourceLayerInterface:AllBinaryLayer)
        Self.pool_Points20kPickedUpLayerInterfaceFactory.visit(sourceLayerInterface)
    End Method
End Type

Type Points20kPickedUpLayerInterfaceFactory_S
    Global jinst:Points20kPickedUpLayerInterfaceFactory_S
    Field pickedUpLayerInterfaceFactoryInterface_t:PickedUpLayerInterfaceFactoryInterface

    Function jc:Points20kPickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New Points20kPickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pickedUpLayerInterfaceFactoryInterface_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
    End Method
    

    Function init()
        Points20kPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t = New Points20kPickedUpLayerInterfaceFactory.jinit_Points20kPickedUpLayerInterfaceFactory()
    End Function
    

    Function getInstance:PickedUpLayerInterfaceFactoryInterface()
        Return Points20kPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t
    End Function
End Type

