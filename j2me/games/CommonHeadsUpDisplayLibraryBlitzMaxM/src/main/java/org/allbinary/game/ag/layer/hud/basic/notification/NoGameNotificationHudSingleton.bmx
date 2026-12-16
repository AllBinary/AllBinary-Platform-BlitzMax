' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.notification
' juses LogUtil GameNotificationHud BasicHudFactory NoGameGameNotificationHud CommonStrings Exception

Type NoGameNotificationHudSingleton Extends JObject
    Field logUtil_t:LogUtil
    Field gameNotificationHud_NoGameNotificationHudSingleton_t:GameNotificationHud

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoGameNotificationHudSingleton()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.gameNotificationHud_NoGameNotificationHudSingleton_t = GameNotificationHud_S.jc().NULL_GAME_NOTIFICATION
    End Method
    

    Method jinit_NoGameNotificationHudSingleton:NoGameNotificationHudSingleton()
        Self.jfields_NoGameNotificationHudSingleton()
        Try
            Local basicHudFactory_l:BasicHudFactory = BasicHudFactory_S.getInstance()
            Self.gameNotificationHud_NoGameNotificationHudSingleton_t = New NoGameGameNotificationHud.jinit_NoGameGameNotificationHud()
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.put(commonStrings_l.EXCEPTION_t, Self, commonStrings_l.CONSTRUCTOR_t, e)
        End Try
        Return Self
    End Method
    

    Method getGameNotificationHud:GameNotificationHud()
        Return Self.gameNotificationHud_NoGameNotificationHudSingleton_t
    End Method
End Type

Type NoGameNotificationHudSingleton_S
    Global jinst:NoGameNotificationHudSingleton_S
    Field instance:NoGameNotificationHudSingleton

    Function jc:NoGameNotificationHudSingleton_S()
        If jinst = Null Then
            jinst = New NoGameNotificationHudSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New NoGameNotificationHudSingleton.jinit_NoGameNotificationHudSingleton()
    End Method
    

    Function getInstance:NoGameNotificationHudSingleton()
        Return NoGameNotificationHudSingleton_S.jc().instance
    End Function
End Type

