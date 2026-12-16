' Generated Code Do Not Modify
' package org.allbinary.layer.event
' juses BasicEventHandler BasicArrayListD BasicArrayList LayerManagerEventListener EventListenerInterface LayerManagerEvent EventStrings Exception AllBinaryEventObject LayerManagerEventListenerInterface

Type LayerManagerEventHandler Extends BasicEventHandler
    Field list_LayerManagerEventHandler_t:BasicArrayList
    Field CREATE:String
    Field DELETE_:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LayerManagerEventHandler()
        Self.list_LayerManagerEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
        Self.CREATE = "Create"
        Self.DELETE_ = "Delete"
    End Method
    

    Method jinit_LayerManagerEventHandler:LayerManagerEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_LayerManagerEventHandler()
        Return Self
    End Method
    

    Method addListener(layerManagerEventListener_l:LayerManagerEventListener)
        If (Not Self.list_LayerManagerEventHandler_t.contains(layerManagerEventListener_l)) Then
            Self.list_LayerManagerEventHandler_t.add(layerManagerEventListener_l)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_LayerManagerEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_LayerManagerEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_LayerManagerEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local layerManagerEventListener_l:LayerManagerEventListener = LayerManagerEventListener(Self.list_LayerManagerEventHandler_t.objectArray[index])
                layerManagerEventListener_l.onCreateLayerManagerEvent(LayerManagerEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method fireDeleteEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_LayerManagerEventHandler_t.size()
            #jl2
            While JR.preAddI(index, -1) >= 0
            Try
                Local layerManagerEventListener_l:LayerManagerEventListener = LayerManagerEventListener(Self.list_LayerManagerEventHandler_t.objectArray[index])
                layerManagerEventListener_l.onDeleteLayerManagerEvent(LayerManagerEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Local eventListenerInterfaceList:BasicArrayList = Self.eventListenerInterfaceList
        Local eventListenerInterface_l:EventListenerInterface
        Local layerManagerEventListenerInterface_l:LayerManagerEventListenerInterface
        Local listenerIndex:Int = 0
        #jl3
        While listenerIndex < eventListenerInterfaceList.size()
            Try
                eventListenerInterface_l = EventListenerInterface(eventListenerInterfaceList.objectArray[listenerIndex])
                layerManagerEventListenerInterface_l = (LayerManagerEventListenerInterface(eventListenerInterface_l))
                layerManagerEventListenerInterface_l.onDeleteLayerManagerEvent(LayerManagerEvent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            listenerIndex :+ 1
        Wend
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local layerManagerEventListenerInterface_l:LayerManagerEventListenerInterface = (LayerManagerEventListenerInterface(eventListenerInterface_l))
        layerManagerEventListenerInterface_l.onCreateLayerManagerEvent(LayerManagerEvent(eventObject))
    End Method
End Type

Type LayerManagerEventHandler_S
    Global jinst:LayerManagerEventHandler_S
    Field instance:LayerManagerEventHandler

    Function jc:LayerManagerEventHandler_S()
        If jinst = Null Then
            jinst = New LayerManagerEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LayerManagerEventHandler.jinit_LayerManagerEventHandler()
    End Method
    

    Function getInstance:LayerManagerEventHandler()
        Return LayerManagerEventHandler_S.jc().instance
    End Function
End Type

