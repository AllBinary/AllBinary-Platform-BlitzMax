' Generated Code Do Not Modify
' package org.allbinary.media.graphics.geography.map.event
' juses BasicEventHandler BasicArrayListD BasicArrayList MiniMapLayer EventListenerInterface GeographicMapCellPositionEvent EventStrings Exception AllBinaryEventObject GeographicMapCellPositionEventListenerInterface

Type GeographicMapCellPositionEventHandler Extends BasicEventHandler
    Field list_GeographicMapCellPositionEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GeographicMapCellPositionEventHandler()
        Self.list_GeographicMapCellPositionEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_GeographicMapCellPositionEventHandler:GeographicMapCellPositionEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_GeographicMapCellPositionEventHandler()
        Return Self
    End Method
    

    Method addListener(miniMapLayer_l:MiniMapLayer)
        If (Not Self.list_GeographicMapCellPositionEventHandler_t.contains(miniMapLayer_l)) Then
            Self.list_GeographicMapCellPositionEventHandler_t.add(miniMapLayer_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_GeographicMapCellPositionEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_GeographicMapCellPositionEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_GeographicMapCellPositionEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local miniMapLayer_l:MiniMapLayer = MiniMapLayer(Self.list_GeographicMapCellPositionEventHandler_t.get(index))
                miniMapLayer_l.onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method fireRemoveEvent(eventObject:AllBinaryEventObject)
        Local list:BasicArrayList = Self.eventListenerInterfaceList
        If 1 Then
            Local index:Int = Self.list_GeographicMapCellPositionEventHandler_t.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Try
                Local miniMapLayer_l:MiniMapLayer = MiniMapLayer(Self.list_GeographicMapCellPositionEventHandler_t.get(index))
                miniMapLayer_l.onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Local eventListenerInterface_l:EventListenerInterface
        Local geographicMapCellPositionEventListenerInterface_l:GeographicMapCellPositionEventListenerInterface
        Local size:Int = list.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Try
                eventListenerInterface_l = EventListenerInterface(list.get(index))
                geographicMapCellPositionEventListenerInterface_l = (GeographicMapCellPositionEventListenerInterface(eventListenerInterface_l))
                geographicMapCellPositionEventListenerInterface_l.onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
                index :+ 1
            Wend
        End If
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local geographicMapCellPositionEventListenerInterface_l:GeographicMapCellPositionEventListenerInterface = (GeographicMapCellPositionEventListenerInterface(eventListenerInterface_l))
        geographicMapCellPositionEventListenerInterface_l.onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent(eventObject))
    End Method
End Type

Type GeographicMapCellPositionEventHandler_S
    Global jinst:GeographicMapCellPositionEventHandler_S
    Field instance:GeographicMapCellPositionEventHandler

    Function jc:GeographicMapCellPositionEventHandler_S()
        If jinst = Null Then
            jinst = New GeographicMapCellPositionEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GeographicMapCellPositionEventHandler.jinit_GeographicMapCellPositionEventHandler()
    End Method
    

    Function getInstance:GeographicMapCellPositionEventHandler()
        Return GeographicMapCellPositionEventHandler_S.jc().instance
    End Function
End Type

