' Generated Code Do Not Modify
' package org.allbinary.input.event
' juses BasicEventHandler VirtualKeyboardEvent BooleanFactory VirtualKeyboardEventListenerInterface AllBinaryEventObject EventListenerInterface Exception Thread

Type VirtualKeyboardEventHandler Extends BasicEventHandler
    Field SHOW_EVENT:VirtualKeyboardEvent
    Field HIDE_EVENT:VirtualKeyboardEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_VirtualKeyboardEventHandler()
        Self.SHOW_EVENT = New VirtualKeyboardEvent.jinit_VirtualKeyboardEvent(BooleanFactory_S.getInstance().TRUE_)
        Self.HIDE_EVENT = New VirtualKeyboardEvent.jinit_VirtualKeyboardEvent(BooleanFactory_S.getInstance().FALSE_)
    End Method
    

    Method jinit_VirtualKeyboardEventHandler:VirtualKeyboardEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_VirtualKeyboardEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local virtualKeyboardEventListenerInterface_l:VirtualKeyboardEventListenerInterface = VirtualKeyboardEventListenerInterface(eventListenerInterface_l)
        virtualKeyboardEventListenerInterface_l.onVirtualKeyboardEvent(VirtualKeyboardEvent(eventObject))
    End Method
    

    Method open()
        Try
            Thread_S.sleep(120)
            Self.fireEvent(Self.SHOW_EVENT)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, "open", e)
        End Try
    End Method
    

    Method close()
        Try
            Thread_S.sleep(120)
            Self.fireEvent(Self.HIDE_EVENT)
        Catch e:Exception
            Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION_t, Self, Self.commonStrings_t.CLOSE, e)
        End Try
    End Method
End Type

Type VirtualKeyboardEventHandler_S
    Global jinst:VirtualKeyboardEventHandler_S
    Field gameKeyEventHandler:VirtualKeyboardEventHandler

    Function jc:VirtualKeyboardEventHandler_S()
        If jinst = Null Then
            jinst = New VirtualKeyboardEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New VirtualKeyboardEventHandler.jinit_VirtualKeyboardEventHandler()
    End Method
    

    Function getInstance:VirtualKeyboardEventHandler()
        Return VirtualKeyboardEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

