' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.event
' juses EventListenerInterface GameNotificationEvent Exception

Interface GameNotificationListenerInterface Extends EventListenerInterface
    Method onGameNotificationEvent(gameNotificationEvent_l:GameNotificationEvent)
End Interface

Type GameNotificationListenerInterface_S
    Global jinst:GameNotificationListenerInterface_S

    Function jc:GameNotificationListenerInterface_S()
        If jinst = Null Then
            jinst = New GameNotificationListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

