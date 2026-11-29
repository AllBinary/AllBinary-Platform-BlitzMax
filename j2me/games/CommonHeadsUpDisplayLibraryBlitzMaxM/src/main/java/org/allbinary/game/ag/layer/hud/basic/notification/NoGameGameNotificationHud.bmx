' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.notification
' juses GameNotificationHud BasicHudFactory BasicColorFactory

Type NoGameGameNotificationHud Extends GameNotificationHud
    

    Method jinit_NoGameGameNotificationHud:NoGameGameNotificationHud()
        Self.jinit_GameNotificationHud(BasicHudFactory_S.getInstance().TOPCENTER, BasicHudFactory_S.getInstance().HORIZONTAL, 2, BasicColorFactory_S.getInstance().RED)
        Self.updateMaxWidth = 40
        Self.updateMaxHeight = 14
        Return Self
    End Method
End Type

Type NoGameGameNotificationHud_S
    Global jinst:NoGameGameNotificationHud_S

    Function jc:NoGameGameNotificationHud_S()
        If jinst = Null Then
            jinst = New NoGameGameNotificationHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

