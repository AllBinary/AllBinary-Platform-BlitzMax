' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses AllBinaryEventCircularPool TerrainEventFactory TerrainEvent BasicTerrainInfo Exception

Type TerrainEventCircularStaticPool Extends JObject
    Field EVENT_POOL_TerrainEventCircularStaticPool:AllBinaryEventCircularPool

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TerrainEventCircularStaticPool()
        Self.EVENT_POOL_TerrainEventCircularStaticPool = New AllBinaryEventCircularPool.jinit_AllBinaryEventCircularPool(20)
    End Method

    Method jinit_TerrainEventCircularStaticPool:TerrainEventCircularStaticPool()
        Self.jfields_TerrainEventCircularStaticPool()
        Return Self
    End Method
    

    Method init()
        Self.EVENT_POOL_TerrainEventCircularStaticPool.initAllBinaryEventCircularPool(New TerrainEventFactory.jinit_TerrainEventFactory())
    End Method
    

    Method getNext:TerrainEvent(basicTerrainInfo_l:BasicTerrainInfo)
        Local trackingEvent:TerrainEvent = TerrainEvent(Self.EVENT_POOL_TerrainEventCircularStaticPool.getNextInstance())
        trackingEvent.setBasicTerrainInfoForCircularStaticPool(basicTerrainInfo_l)
        Return trackingEvent
    End Method
End Type

Type TerrainEventCircularStaticPool_S
    Global jinst:TerrainEventCircularStaticPool_S
    Field instance:TerrainEventCircularStaticPool

    Function jc:TerrainEventCircularStaticPool_S()
        If jinst = Null Then
            jinst = New TerrainEventCircularStaticPool_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TerrainEventCircularStaticPool.jinit_TerrainEventCircularStaticPool()
    End Method
    

    Function getInstance:TerrainEventCircularStaticPool()
        Return TerrainEventCircularStaticPool_S.jc().instance
    End Function
End Type

