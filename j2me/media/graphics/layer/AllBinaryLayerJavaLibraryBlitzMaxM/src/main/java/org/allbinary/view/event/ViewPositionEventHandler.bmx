' Generated Code Do Not Modify
' package org.allbinary.view.event
' juses BasicEventHandler BasicArrayListD BasicArrayList AllBinaryLayer EventListenerInterface ViewPositionEvent EventStrings Exception AllBinaryEventObject ViewPositionEventListenerInterface

Type ViewPositionEventHandler Extends BasicEventHandler
    Field list_ViewPositionEventHandler_t:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ViewPositionEventHandler()
        Self.list_ViewPositionEventHandler_t = New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method jinit_ViewPositionEventHandler:ViewPositionEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_ViewPositionEventHandler()
        Return Self
    End Method
    

    Method addListener(layerInterface:AllBinaryLayer)
        If (Not Self.list_ViewPositionEventHandler_t.contains(layerInterface)) Then
            Self.list_ViewPositionEventHandler_t.add(layerInterface)
        End If
    End Method
    

    Method removeAllListeners()
        Self.list_ViewPositionEventHandler_t.clear()
        Super.removeAllListeners()
    End Method
    

    Method removeListener(eventListenerInterface_l:EventListenerInterface)
        Self.list_ViewPositionEventHandler_t.remove(eventListenerInterface_l)
        Super.removeListener(eventListenerInterface_l)
    End Method
    

    Method fireEvent(eventObject:AllBinaryEventObject)
        If 1 Then
            Local index:Int = Self.list_ViewPositionEventHandler_t.size()
            #jl1
            While JR.preAddI(index, -1) >= 0
            Try
                Local layerInterface:AllBinaryLayer = AllBinaryLayer(Self.list_ViewPositionEventHandler_t.objectArray[index])
                layerInterface.onChangeEvent(jcast_ViewPositionEventHandler_viewpositionevent(eventObject))
            Catch e:Exception
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, EventStrings_S.getInstance().FIRE_EVENT, e)
            End Try
            Wend
        End If
        Super.fireEvent(eventObject)
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local viewPositionEventListenerInterface_l:ViewPositionEventListenerInterface = (ViewPositionEventListenerInterface(eventListenerInterface_l))
        viewPositionEventListenerInterface_l.onChangeEvent(jcast_ViewPositionEventHandler_viewpositionevent(eventObject))
    End Method
End Type

Type ViewPositionEventHandler_S
    Global jinst:ViewPositionEventHandler_S
    Field SINGLETON:ViewPositionEventHandler

    Function jc:ViewPositionEventHandler_S()
        If jinst = Null Then
            jinst = New ViewPositionEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New ViewPositionEventHandler.jinit_ViewPositionEventHandler()
    End Method
    

    Function getInstance:ViewPositionEventHandler()
        Return ViewPositionEventHandler_S.jc().SINGLETON
    End Function
End Type

Function jcast_ViewPositionEventHandler_viewpositionevent:ViewPositionEvent(o:Object)
    Return ViewPositionEvent(o)
End Function

