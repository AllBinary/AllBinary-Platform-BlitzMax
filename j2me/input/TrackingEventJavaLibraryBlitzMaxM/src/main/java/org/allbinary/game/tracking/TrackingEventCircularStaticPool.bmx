' Generated Code Do Not Modify
' package org.allbinary.game.tracking
' juses AllBinaryEventCircularPool TrackingEventFactory TrackingEvent AllBinaryLayer Exception

Type TrackingEventCircularStaticPool Extends JObject
    Field EVENT_POOL_TrackingEventCircularStaticPool:AllBinaryEventCircularPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrackingEventCircularStaticPool()
        Self.EVENT_POOL_TrackingEventCircularStaticPool = New AllBinaryEventCircularPool.jinit_AllBinaryEventCircularPool(20)
    End Method

    Method jinit_TrackingEventCircularStaticPool:TrackingEventCircularStaticPool()
        Self.jfields_TrackingEventCircularStaticPool()
        Return Self
    End Method
    

    Method init()
        Self.EVENT_POOL_TrackingEventCircularStaticPool.initAllBinaryEventCircularPool(New TrackingEventFactory.jinit_TrackingEventFactory())
    End Method
    

    Method getNextInstance:TrackingEvent(layerInterface:AllBinaryLayer)
        Local trackingEvent_l:TrackingEvent = TrackingEvent(Self.EVENT_POOL_TrackingEventCircularStaticPool.getNextInstance())
        trackingEvent_l.setLayerInterfaceForCircularStaticPool(layerInterface)
        Return trackingEvent_l
    End Method
End Type

Type TrackingEventCircularStaticPool_S
    Global jinst:TrackingEventCircularStaticPool_S
    Field instance:TrackingEventCircularStaticPool

    Function jc:TrackingEventCircularStaticPool_S()
        If jinst = Null Then
            jinst = New TrackingEventCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TrackingEventCircularStaticPool.jinit_TrackingEventCircularStaticPool()
    End Method
    

    Function getInstance:TrackingEventCircularStaticPool()
        Return TrackingEventCircularStaticPool_S.jc().instance
    End Function
End Type

