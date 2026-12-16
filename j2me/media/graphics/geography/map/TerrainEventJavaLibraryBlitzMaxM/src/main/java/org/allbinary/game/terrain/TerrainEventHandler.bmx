' Generated Code Do Not Modify
' package org.allbinary.game.terrain
' juses BasicEventHandler StdUtil ABHashtable BasicArrayListD BasicArrayList TerrainEventListener EventListenerInterface TerrainEvent EventStrings Exception AllBinaryEventObject TerrainEventListenerInterface

Type TerrainEventHandler Extends BasicEventHandler
    Field list_TerrainEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TerrainEventHandler()
        Self.list_TerrainEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_TerrainEventHandler:TerrainEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_TerrainEventHandler()
        Return Self
    End Method
    

    Method addListener(terrainEventListener_l:TerrainEventListener)
        If (Not Self.list_TerrainEventHandler_t.contains(terrainEventListener_l)) Then
            Self.list_TerrainEventHandler_t.add(terrainEventListener_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_TerrainEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_TerrainEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_TerrainEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local terrainEventListener_l:TerrainEventListener = TerrainEventListener(Self.list_TerrainEventHandler_t.get(index))
                terrainEventListener_l.onTerrainEvent(TerrainEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local terrainEventListenerInterface_l:TerrainEventListenerInterface = TerrainEventListenerInterface(eventListenerInterface_l)
        terrainEventListenerInterface_l.onTerrainEvent(TerrainEvent(eventObject))
    End Method
End Type

Type TerrainEventHandler_S
    Global jinst:TerrainEventHandler_S
    Field hashtable_t:ABHashtable

    Function jc:TerrainEventHandler_S()
        If jinst = Null Then
            jinst = New TerrainEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashtable_t = StdUtil_S.getInstance().NULL_TABLE
    End Method
    

    Function init()
        TerrainEventHandler_S.jc().hashtable_t = StdUtil_S.getInstance().createHashtable()
    End Function
    

    Function getInstance:TerrainEventHandler(anyType:Object)
        Local eventHandlerCanBeNull:Object = TerrainEventHandler_S.jc().hashtable_t.get(anyType)
        If eventHandlerCanBeNull = Null Then
            eventHandlerCanBeNull = New TerrainEventHandler.jinit_TerrainEventHandler()
            TerrainEventHandler_S.jc().hashtable_t.put(anyType, eventHandlerCanBeNull)
        End If
        Return TerrainEventHandler(eventHandlerCanBeNull)
    End Function
End Type

