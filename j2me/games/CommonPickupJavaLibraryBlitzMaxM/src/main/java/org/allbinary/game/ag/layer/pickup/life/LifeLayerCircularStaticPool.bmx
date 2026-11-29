' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.life
' juses AllBinaryLayerCircularPool AllBinaryLayerFactoryInterface Exception LifeLayer LifeInterfaceCompositeInterface Life AllBinaryLayer

Type LifeLayerCircularStaticPool Extends AllBinaryLayerCircularPool
    

    Method jinit_LifeLayerCircularStaticPool:LifeLayerCircularStaticPool(allbinaryLayerFactoryInterface_l:AllBinaryLayerFactoryInterface, total:Int)
        Self.jinit_AllBinaryLayerCircularPool()
        Super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface_l, total)
        Return Self
    End Method
    

    Method visit(sourceLayerInterface:AllBinaryLayer)
        Local lifeLayer_l:LifeLayer = LifeLayer(Self.getNextInstance())
        Local lifeInterfaceCompositeInterface_l:LifeInterfaceCompositeInterface = LifeInterfaceCompositeInterface(sourceLayerInterface)
        Local lifeInterface:Life = lifeInterfaceCompositeInterface_l.getLifeInterface()
        lifeLayer_l.visit(lifeInterface)
    End Method
End Type

Type LifeLayerCircularStaticPool_S
    Global jinst:LifeLayerCircularStaticPool_S

    Function jc:LifeLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New LifeLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

