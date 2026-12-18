' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.event
' juses BasicEventHandler NullEventListener EventListenerInterface BasicArrayList GameNotificationListenerInterface GameNotificationEvent AllBinaryEventObject Exception

Type GameNotificationEventHandler Extends BasicEventHandler
    Field enabled:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameNotificationEventHandler()
        Self.enabled = True
    End Method
    

    Method jinit_GameNotificationEventHandler:GameNotificationEventHandler()
        Self.jinit_BasicEventHandler()
        Self.jfields_GameNotificationEventHandler()
        Return Self
    End Method
    

    Method removeAllListeners()
        Local eventListenerInterface_l:EventListenerInterface = NullEventListener_S.jc().NULL_EVENT_LISTENER
        Local list:BasicArrayList = Self.eventListenerInterfaceList
        If list.size() > 0 Then
            eventListenerInterface_l = EventListenerInterface(list.objectArray[0])
        End If
        Super.removeAllListeners()
        If Object(eventListenerInterface_l) <> Object(NullEventListener_S.jc().NULL_EVENT_LISTENER) Then
            Self.addListenerInterface(eventListenerInterface_l)
        End If
    End Method
    

    Method process(eventObject:AllBinaryEventObject, eventListenerInterface_l:EventListenerInterface)
        If (Not Self.enabled) Then
            Return
        End If
        Local gameNotificationListenerInterface_l:GameNotificationListenerInterface = GameNotificationListenerInterface(eventListenerInterface_l)
        gameNotificationListenerInterface_l.onGameNotificationEvent(GameNotificationEvent(eventObject))
    End Method
End Type

Type GameNotificationEventHandler_S
    Global jinst:GameNotificationEventHandler_S
    Field instance:GameNotificationEventHandler

    Function jc:GameNotificationEventHandler_S()
        If jinst = Null Then
            jinst = New GameNotificationEventHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameNotificationEventHandler.jinit_GameNotificationEventHandler()
    End Method
    

    Function getInstance:GameNotificationEventHandler()
        Return GameNotificationEventHandler_S.jc().instance
    End Function
End Type

