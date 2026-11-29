' Generated Code Do Not Modify
' package org.allbinary.game.midlet
' juses BasicEventHandler DemoGameMidletEventListener DemoGameMidletEvent AllBinaryEventObject EventListenerInterface Exception

Type DemoGameMidletEventHandler Extends BasicEventHandler
    

    Method jinit_DemoGameMidletEventHandler:DemoGameMidletEventHandler()
        Self.jinit_BasicEventHandler()
        Return Self
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        Local demoGameMidletEventListener_l:DemoGameMidletEventListener = DemoGameMidletEventListener(eventListenerInterface_l)
        demoGameMidletEventListener_l.onDemoGameMidletEvent(DemoGameMidletEvent(eventObject))
    End Method
End Type

Type DemoGameMidletEventHandler_S
    Global jinst:DemoGameMidletEventHandler_S
    Field gameKeyEventHandler:DemoGameMidletEventHandler

    Function jc:DemoGameMidletEventHandler_S()
        If jinst = Null Then
            jinst = New DemoGameMidletEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.gameKeyEventHandler = New DemoGameMidletEventHandler.jinit_DemoGameMidletEventHandler()
    End Method
    

    Function getInstance:DemoGameMidletEventHandler()
        Return DemoGameMidletEventHandler_S.jc().gameKeyEventHandler
    End Function
End Type

