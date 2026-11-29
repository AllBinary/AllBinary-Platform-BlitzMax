' Generated Code Do Not Modify
' package org.allbinary.game.layer.hud.event
' juses AllBinaryEventObject StringUtil JInteger BasicColorFactory BasicColor JBoolean

Type GameNotificationEvent Extends AllBinaryEventObject
    Field string__GameNotificationEvent_t:String
    Field seconds_GameNotificationEvent:JInteger
    Field basicColor_GameNotificationEvent_t:BasicColor
    Field removeable_GameNotificationEvent:JBoolean

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameNotificationEvent()
        Self.string__GameNotificationEvent_t = StringUtil_S.getInstance().EMPTY_STRING
        Self.basicColor_GameNotificationEvent_t = BasicColorFactory_S.getInstance().BLACK
    End Method
    

    Method jinit_GameNotificationEvent:GameNotificationEvent(anyType:Object, string__l:String, seconds:JInteger, basicColor_l:BasicColor, permanent:JBoolean)
        Self.jinit_AllBinaryEventObject(anyType)
        Self.jfields_GameNotificationEvent()
        Self.setString(string__l)
        Self.seconds_GameNotificationEvent = seconds
        Self.setBasicColorP(basicColor_l)
        Self.removeable_GameNotificationEvent = permanent
        Return Self
    End Method
    

    Method getString:String()
        Return Self.string__GameNotificationEvent_t
    End Method
    

    Method getSeconds:JInteger()
        Return Self.seconds_GameNotificationEvent
    End Method
    

    Method getBasicColorP:BasicColor()
        Return Self.basicColor_GameNotificationEvent_t
    End Method
    

    Method getPermanent:JBoolean()
        Return Self.removeable_GameNotificationEvent
    End Method
    

    Method setString(string__l:String)
        Self.string__GameNotificationEvent_t = string__l
    End Method
    

    Method setBasicColorP(basicColor_l:BasicColor)
        Self.basicColor_GameNotificationEvent_t = basicColor_l
    End Method
End Type

Type GameNotificationEvent_S
    Global jinst:GameNotificationEvent_S

    Function jc:GameNotificationEvent_S()
        If jinst = Null Then
            jinst = New GameNotificationEvent_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

