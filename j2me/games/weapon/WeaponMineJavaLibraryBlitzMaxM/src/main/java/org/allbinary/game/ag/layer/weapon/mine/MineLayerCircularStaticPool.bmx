' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.weapon.mine
' juses WeaponLayerCircularPool MineCountedPickedUpLayerInterfaceFactory MineLayerFactory ViewPositionFactoryInterface Exception

Type MineLayerCircularStaticPool Extends JObject

    Method jinit_MineLayerCircularStaticPool:MineLayerCircularStaticPool()
        Return Self
    End Method
End Type

Type MineLayerCircularStaticPool_S
    Global jinst:MineLayerCircularStaticPool_S
    Field WEAPON_LAYER_CIRCULAR_STATIC_POOL:WeaponLayerCircularPool

    Function jc:MineLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New MineLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.WEAPON_LAYER_CIRCULAR_STATIC_POOL = New WeaponLayerCircularPool.jinit_WeaponLayerCircularPool()
    End Method
    

    Function init(viewPositionFactoryInterface_l:ViewPositionFactoryInterface)
        MineCountedPickedUpLayerInterfaceFactory_S.init()
        MineLayerCircularStaticPool_S.jc().WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool(New MineLayerFactory.jinit_MineLayerFactory(viewPositionFactoryInterface_l), 20)
    End Function
    

    Function getInstance:WeaponLayerCircularPool()
        Return MineLayerCircularStaticPool_S.jc().WEAPON_LAYER_CIRCULAR_STATIC_POOL
    End Function
End Type

