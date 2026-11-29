' Generated Code Do Not Modify
' package org.allbinary.game.ag.ai.scroller
' juses PacePatrolAI TerrainEventListener AngleFactory Angle BasicTerrainInfo TerrainEventHandler TerrainEventCircularStaticPool ABHashtable AllBinaryLayer GameInput Exception BasicArrayList TerrainEvent

Type TerrainPatrolAI Extends PacePatrolAI
    Field terrainEventListener_TerrainPatrolAI_t:TerrainEventListener
    Field DOWN_TerrainPatrolAI:Angle
    Field CLIFF_TerrainPatrolAI:BasicTerrainInfo

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TerrainPatrolAI()
        Self.terrainEventListener_TerrainPatrolAI_t = New TerrainEventListener.jinit_TerrainEventListener()
        Self.DOWN_TerrainPatrolAI = AngleFactory_S.getInstance().DOWN
        Self.CLIFF_TerrainPatrolAI = New BasicTerrainInfo.jinit_BasicTerrainInfo(Self.DOWN_TerrainPatrolAI)
    End Method
    

    Method jinit_TerrainPatrolAI:TerrainPatrolAI(hashtable:ABHashtable, ownerLayerInterface:AllBinaryLayer, gameInput_l:GameInput)
        Self.jinit_PacePatrolAI(hashtable, ownerLayerInterface, gameInput_l)
        Self.jfields_TerrainPatrolAI()
        TerrainEventHandler_S.getInstance(ownerLayerInterface).addListener(Self.terrainEventListener_TerrainPatrolAI_t)
        Self.terrainEventListener_TerrainPatrolAI_t.onTerrainEvent(TerrainEventCircularStaticPool_S.getInstance().getNext(Self.CLIFF_TerrainPatrolAI))
        Return Self
    End Method
    

    Method update()
        Super.update()
        Self.changeDirectionIfCliffReached()
    End Method
    

    Method changeDirectionIfCliffReached()
        Local list:BasicArrayList = Self.terrainEventListener_TerrainPatrolAI_t.getList()
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local terrainEvent_l:TerrainEvent = TerrainEvent(list.removeAt(index))
            Local basicTerrainInfo_l:BasicTerrainInfo = terrainEvent_l.getBasicTerrainInfo()
            Local angle_l:Angle = basicTerrainInfo_l.getAngle()
            If angle_l = Self.DOWN_TerrainPatrolAI Then
                Self.nextDirection()
                If (Not Self.isFollowLimitedByTerrain) Then
                    Self.logUtil_t.putF("Following Limited", Self, "onTerrainEvent")
                    Self.isFollowLimitedByTerrain = True
                End If
            End If
                index :+ 1
            Wend
        End If
    End Method
End Type

Type TerrainPatrolAI_S
    Global jinst:TerrainPatrolAI_S

    Function jc:TerrainPatrolAI_S()
        If jinst = Null Then
            jinst = New TerrainPatrolAI_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

