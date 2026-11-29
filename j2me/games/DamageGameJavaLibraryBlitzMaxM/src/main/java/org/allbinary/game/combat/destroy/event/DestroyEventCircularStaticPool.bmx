' Generated Code Do Not Modify
' package org.allbinary.game.combat.destroy.event
' juses AllBinaryEventCircularPool DestroyEventFactory AllBinaryGameCanvas DestroyedEvent AllBinaryLayer Exception

Type DestroyEventCircularStaticPool Extends JObject
    Field EVENT_POOL_DestroyEventCircularStaticPool:AllBinaryEventCircularPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DestroyEventCircularStaticPool()
        Self.EVENT_POOL_DestroyEventCircularStaticPool = New AllBinaryEventCircularPool.jinit_AllBinaryEventCircularPool(20)
    End Method
    

    Method jinit_DestroyEventCircularStaticPool:DestroyEventCircularStaticPool()
        Self.jfields_DestroyEventCircularStaticPool()
        Return Self
    End Method
    

    Method init(combatGameCanvas:AllBinaryGameCanvas)
        Self.EVENT_POOL_DestroyEventCircularStaticPool.initAllBinaryEventCircularPool(New DestroyEventFactory.jinit_DestroyEventFactory(combatGameCanvas))
    End Method
    

    Method getInstanceForLayer:DestroyedEvent(layerInterface:AllBinaryLayer)
        Local destroyedEvent_l:DestroyedEvent = DestroyedEvent(Self.EVENT_POOL_DestroyEventCircularStaticPool.getNextInstance())
        destroyedEvent_l.setLayerInterfaceForCircularStaticPool(layerInterface)
        Return destroyedEvent_l
    End Method
End Type

Type DestroyEventCircularStaticPool_S
    Global jinst:DestroyEventCircularStaticPool_S
    Field instance:DestroyEventCircularStaticPool

    Function jc:DestroyEventCircularStaticPool_S()
        If jinst = Null Then
            jinst = New DestroyEventCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New DestroyEventCircularStaticPool.jinit_DestroyEventCircularStaticPool()
    End Method
    

    Function getInstance:DestroyEventCircularStaticPool()
        Return DestroyEventCircularStaticPool_S.jc().instance
    End Function
End Type

