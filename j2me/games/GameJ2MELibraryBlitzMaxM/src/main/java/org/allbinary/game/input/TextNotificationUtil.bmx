' Generated Code Do Not Modify
' package org.allbinary.game.input
' juses PrimaryPlayerQueueFactory ErrorSound Exception SelectSound SmallIntegerSingletonFactory JInteger BooleanFactory JBoolean GameNotificationEventHandler GameNotificationEvent BasicColorFactory

Type TextNotificationUtil Extends JObject
    Field TWO_TextNotificationUtil:JInteger
    Field FALSE__TextNotificationUtil:JBoolean
    Field gameNotificationEventHandler_TextNotificationUtil_t:GameNotificationEventHandler

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TextNotificationUtil()
        Self.TWO_TextNotificationUtil = SmallIntegerSingletonFactory_S.getInstance().getAt(2)
        Self.FALSE__TextNotificationUtil = BooleanFactory_S.getInstance().FALSE_
        Self.gameNotificationEventHandler_TextNotificationUtil_t = GameNotificationEventHandler_S.getInstance()
    End Method

    Method jinit_TextNotificationUtil:TextNotificationUtil()
        Self.jfields_TextNotificationUtil()
        Return Self
    End Method
    

    Method fireError(message:String)
        PrimaryPlayerQueueFactory_S.getInstance().add(ErrorSound_S.getInstance())
        Self.fire(message)
    End Method
    

    Method fireNew(message:String)
        PrimaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
        Self.fire(message)
    End Method
    

    Method fireSuccess(message:String)
        PrimaryPlayerQueueFactory_S.getInstance().add(SelectSound_S.getInstance())
        Self.fire(message)
    End Method
    

    Method fire(message:String)
        Local gameNotificationEvent_l:GameNotificationEvent = New GameNotificationEvent.jinit_GameNotificationEvent(Self, message, Self.TWO_TextNotificationUtil, BasicColorFactory_S.getInstance().RED, Self.FALSE__TextNotificationUtil)
        Self.gameNotificationEventHandler_TextNotificationUtil_t.fireEvent(gameNotificationEvent_l)
    End Method
End Type

Type TextNotificationUtil_S
    Global jinst:TextNotificationUtil_S
    Field instance:TextNotificationUtil

    Function jc:TextNotificationUtil_S()
        If jinst = Null Then
            jinst = New TextNotificationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TextNotificationUtil.jinit_TextNotificationUtil()
    End Method
    

    Function getInstance:TextNotificationUtil()
        Return TextNotificationUtil_S.jc().instance
    End Function
End Type

