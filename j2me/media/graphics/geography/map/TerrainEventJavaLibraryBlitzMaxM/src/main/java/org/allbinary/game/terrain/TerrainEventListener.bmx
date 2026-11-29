' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses TerrainEventListenerInterface BasicArrayListD BasicArrayList ForcedLogUtil EventStrings AllBinaryEventObject TerrainEvent

Type TerrainEventListener Extends JObject Implements TerrainEventListenerInterface
    Field list_TerrainEventListener:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TerrainEventListener()
        Self.list_TerrainEventListener = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_TerrainEventListener:TerrainEventListener()
        Self.jfields_TerrainEventListener()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onTerrainEvent(terrainEvent_l:TerrainEvent)
        Self.list_TerrainEventListener.clear()
        Self.list_TerrainEventListener.add(terrainEvent_l)
    End Method
    

    Method getList:BasicArrayList()
        Return Self.list_TerrainEventListener
    End Method
End Type

Type TerrainEventListener_S
    Global jinst:TerrainEventListener_S

    Function jc:TerrainEventListener_S()
        If jinst = Null Then
            jinst = New TerrainEventListener_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

