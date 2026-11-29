' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.pickup.health
' juses AllBinaryLayerCircularPool AllBinaryLayerFactoryInterface Exception HealLayer HealthInterfaceCompositeInterface HealthInterface AllBinaryLayer

Type HealLayerCircularStaticPool Extends AllBinaryLayerCircularPool
    

    Method jinit_HealLayerCircularStaticPool:HealLayerCircularStaticPool(allbinaryLayerFactoryInterface_l:AllBinaryLayerFactoryInterface, total:Int)
        Self.jinit_AllBinaryLayerCircularPool()
        Super.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface_l, total)
        Return Self
    End Method
    

    Method visit(sourceLayerInterface:AllBinaryLayer)
        Local healLayer_l:HealLayer = HealLayer(Self.getNextInstance())
        Local healthInterfaceCompositeInterface_l:HealthInterfaceCompositeInterface = HealthInterfaceCompositeInterface(sourceLayerInterface)
        Local healthInterface_l:HealthInterface = healthInterfaceCompositeInterface_l.getHealthInterface()
        healLayer_l.visit(healthInterface_l)
    End Method
End Type

Type HealLayerCircularStaticPool_S
    Global jinst:HealLayerCircularStaticPool_S

    Function jc:HealLayerCircularStaticPool_S()
        If jinst = Null Then
            jinst = New HealLayerCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

