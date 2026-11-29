' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.notification
' juses GameNotificationHud

Interface GameNotificationHudCompositeInterface
    Method getGameNotificationHud:GameNotificationHud()
End Interface

Type GameNotificationHudCompositeInterface_S
    Global jinst:GameNotificationHudCompositeInterface_S

    Function jc:GameNotificationHudCompositeInterface_S()
        If jinst = Null Then
            jinst = New GameNotificationHudCompositeInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

