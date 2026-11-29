' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.notification
' juses BasicHud GameNotificationListenerInterface BasicHudFactory BasicColorFactory BasicColor ForcedLogUtil EventStrings AllBinaryEventObject GameNotification GameNotificationEvent Exception JInteger JBoolean Graphics

Type GameNotificationHud Extends BasicHud Implements GameNotificationListenerInterface
    Field METHOD_NAME_GameNotificationHud:String
    Field lastGameNotificationEvent_GameNotificationHud:GameNotificationEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameNotificationHud()
        Self.METHOD_NAME_GameNotificationHud = "onGameNotificationEvent"
        Self.lastGameNotificationEvent_GameNotificationHud = GameNotification_S.jc().NULL_GAME_NOTIFICATION_EVENT
    End Method
    

    Method jinit_GameNotificationHud:GameNotificationHud(location:Int, direction:Int, bufferZone:Int, basicColor_l:BasicColor)
        Self.jinit_BasicHud(location, direction, bufferZone, basicColor_l)
        Self.jfields_GameNotificationHud()
        Return Self
    End Method
    

    Method onEvent(eventObject:AllBinaryEventObject)
        ForcedLogUtil_S.log(EventStrings_S.getInstance().PERFORMANCE_MESSAGE, Self)
    End Method
    

    Method onGameNotificationEvent(gameNotificationEvent_l:GameNotificationEvent)
        If Self.lastGameNotificationEvent_GameNotificationHud <> gameNotificationEvent_l Then
            Self.lastGameNotificationEvent_GameNotificationHud = gameNotificationEvent_l
            Self.logUtil_t.putF(gameNotificationEvent_l.getString(), Self, Self.METHOD_NAME_GameNotificationHud)
        End If
        Self.add(gameNotificationEvent_l.getString(), gameNotificationEvent_l.getSeconds(), gameNotificationEvent_l.getBasicColorP(), gameNotificationEvent_l.getPermanent())
    End Method
    

    Method add(string__l:String, seconds:JInteger, basicColor_l:BasicColor, permanent:JBoolean)
    End Method
    

    Method processTick()
    End Method
    

    Method paint(graphics_l:Graphics)
    End Method
    

    Method clear()
    End Method
End Type

Type GameNotificationHud_S
    Global jinst:GameNotificationHud_S
    Field NULL_GAME_NOTIFICATION:GameNotificationHud

    Function jc:GameNotificationHud_S()
        If jinst = Null Then
            jinst = New GameNotificationHud_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GAME_NOTIFICATION = New GameNotificationHud.jinit_GameNotificationHud(BasicHudFactory_S.getInstance().TOPCENTER, BasicHudFactory_S.getInstance().HORIZONTAL, 0, BasicColorFactory_S.getInstance().RED)
    End Method
End Type

