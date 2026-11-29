' Generated Code Do Not Modify
' package org.allbinary.game.ag.layer.hud.basic.notification
' juses GameNotificationEvent NullUtil StringUtil JInteger BasicColorFactory BooleanFactory BasicArrayListD BasicArrayList BasicColor

Type GameNotification Extends JObject
    Field stringList:BasicArrayList
    Field timeList:BasicArrayList
    Field colorList:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameNotification()
        Self.stringList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.timeList = New BasicArrayListD.jinit_BasicArrayListD()
        Self.colorList = New BasicArrayListD.jinit_BasicArrayListD()
    End Method

    Method jinit_GameNotification:GameNotification()
        Self.jfields_GameNotification()
        Return Self
    End Method
    

    Method add(string__l:String, seconds:JInteger, basicColor_l:BasicColor)
        If (Not Self.stringList.contains(string__l)) Then
            Self.stringList.add(string__l)
            Self.timeList.add(seconds)
            Self.colorList.add(basicColor_l)
        End If
    End Method
    

    Method clear()
        Self.stringList.clear()
        Self.timeList.clear()
        Self.colorList.clear()
    End Method
    

    Method getSize:Int()
        Return Self.stringList.size()
    End Method
End Type

Type GameNotification_S
    Global jinst:GameNotification_S
    Field NULL_GAME_NOTIFICATION_EVENT:GameNotificationEvent

    Function jc:GameNotification_S()
        If jinst = Null Then
            jinst = New GameNotification_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_GAME_NOTIFICATION_EVENT = New GameNotificationEvent.jinit_GameNotificationEvent(NullUtil_S.getInstance().NULL_OBJECT, StringUtil_S.getInstance().EMPTY_STRING, New JInteger.jinit_JInteger(0), BasicColorFactory_S.getInstance().RED, BooleanFactory_S.getInstance().FALSE_)
    End Method
End Type

