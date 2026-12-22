' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.weapon.mine
' juses CountedPickedUpLayerInterfaceFactory MineLayerCircularStaticPool WeaponLayerCircularPool PickedUpLayerInterfaceFactoryInterface Exception PickedUpLayerTypeFactory IconLayerFactory FeaturedAnimationInterfaceFactoryInterfaceFactory MineWeaponResources WeaponProperties SmallIntegerSingletonFactory AllBinaryLayer JInteger ScoreableInterface ABHashtable

Type MineCountedPickedUpLayerInterfaceFactory Extends CountedPickedUpLayerInterfaceFactory
    Field weaponLayerCircularStaticPool_MineCountedPickedUpLayerInterfaceFactory:WeaponLayerCircularPool
    Field weaponProperties_MineCountedPickedUpLayerInterfaceFactory_t:WeaponProperties
    Field smallIntegerSingletonFactory_MineCountedPickedUpLayerInterfaceFactory_t:SmallIntegerSingletonFactory

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MineCountedPickedUpLayerInterfaceFactory()
        Self.weaponLayerCircularStaticPool_MineCountedPickedUpLayerInterfaceFactory = MineLayerCircularStaticPool_S.getInstance()
        Self.weaponProperties_MineCountedPickedUpLayerInterfaceFactory_t = New WeaponProperties.jinit_WeaponProperties(-1:Long, -1:Long, 0, 8000, JR.toShort(Int(10)))
        Self.smallIntegerSingletonFactory_MineCountedPickedUpLayerInterfaceFactory_t = SmallIntegerSingletonFactory_S.getInstance()
    End Method
    

    Method jinit_MineCountedPickedUpLayerInterfaceFactory:MineCountedPickedUpLayerInterfaceFactory()
        Self.jinit_CountedPickedUpLayerInterfaceFactory(PickedUpLayerTypeFactory_S.getInstance().MINE, IconLayerFactory_S.getInstance(FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(MineWeaponResources_S.getInstance().DROP_ICON_RESOURCE).getInstance(0), 10, 10), FeaturedAnimationInterfaceFactoryInterfaceFactory_S.getInstance().get(MineWeaponResources_S.getInstance().DROP_RESOURCE).getInstance(0))
        Self.jfields_MineCountedPickedUpLayerInterfaceFactory()
        Return Self
    End Method
    

    Method getTotal:Int()
        Return 3
    End Method
    

    Method getNextInstance:AllBinaryLayer(hashtable:ABHashtable, x:Int, y:Int, z:Int)
        Local sourceLayerInterface:AllBinaryLayer = AllBinaryLayer(hashtable.get(Self.smallIntegerSingletonFactory_MineCountedPickedUpLayerInterfaceFactory_t.getAt(0)))
        Local angle:JInteger = JInteger(hashtable.get(Self.smallIntegerSingletonFactory_MineCountedPickedUpLayerInterfaceFactory_t.getAt(1)))
        Local scoreableInterface_l:ScoreableInterface = jcast_MineCountedPickedUpLayerInterfaceFactory_scoreableinterface(sourceLayerInterface)
        Return Self.weaponLayerCircularStaticPool_MineCountedPickedUpLayerInterfaceFactory.getInstanceWeaponLayer(sourceLayerInterface, x, y, z, angle.intValue(), 0, Self.weaponProperties_MineCountedPickedUpLayerInterfaceFactory_t, scoreableInterface_l)
    End Method
End Type

Type MineCountedPickedUpLayerInterfaceFactory_S
    Global jinst:MineCountedPickedUpLayerInterfaceFactory_S
    Field pickedUpLayerInterfaceFactoryInterface_t:PickedUpLayerInterfaceFactoryInterface

    Function jc:MineCountedPickedUpLayerInterfaceFactory_S()
        If jinst = Null Then
            jinst = New MineCountedPickedUpLayerInterfaceFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.pickedUpLayerInterfaceFactoryInterface_t = CountedPickedUpLayerInterfaceFactory_S.jc().NULL_COUNTED_PICKUP_LAYER_FACTORY
    End Method
    

    Function init()
        MineCountedPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t = New MineCountedPickedUpLayerInterfaceFactory.jinit_MineCountedPickedUpLayerInterfaceFactory()
    End Function
    

    Function getInstance:PickedUpLayerInterfaceFactoryInterface()
        Return MineCountedPickedUpLayerInterfaceFactory_S.jc().pickedUpLayerInterfaceFactoryInterface_t
    End Function
End Type

Function jcast_MineCountedPickedUpLayerInterfaceFactory_scoreableinterface:ScoreableInterface(o:Object)
    Return ScoreableInterface(o)
End Function

