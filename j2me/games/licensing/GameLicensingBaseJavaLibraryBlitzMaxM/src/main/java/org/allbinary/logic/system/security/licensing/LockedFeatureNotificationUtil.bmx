' Generated Code Do Not Modify
' package org.allbinary.logic.system.security.licensing
' juses GameNotificationEvent LicenseStrings SmallIntegerSingletonFactory BasicColorFactory BooleanFactory PrimaryPlayerQueueFactory ErrorSound GameNotificationEventHandler Exception BasicColor

Type LockedFeatureNotificationUtil Extends JObject
    Field gameNotificationEvent_LockedFeatureNotificationUtil_t:GameNotificationEvent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LockedFeatureNotificationUtil()
        Self.gameNotificationEvent_LockedFeatureNotificationUtil_t = New GameNotificationEvent.jinit_GameNotificationEvent(Self, LicenseStrings_S.getInstance().LOCKED, SmallIntegerSingletonFactory_S.getInstance().getAt(3), BasicColorFactory_S.getInstance().RED, BooleanFactory_S.getInstance().FALSE_)
    End Method

    Method jinit_LockedFeatureNotificationUtil:LockedFeatureNotificationUtil()
        Self.jfields_LockedFeatureNotificationUtil()
        Return Self
    End Method
    

    Method fire()
        PrimaryPlayerQueueFactory_S.getInstance().add(ErrorSound_S.getInstance())
        GameNotificationEventHandler_S.getInstance().fireEvent(Self.gameNotificationEvent_LockedFeatureNotificationUtil_t)
    End Method
    

    Method fireWithColor(basicColor_l:BasicColor)
        PrimaryPlayerQueueFactory_S.getInstance().add(ErrorSound_S.getInstance())
        Self.gameNotificationEvent_LockedFeatureNotificationUtil_t.setBasicColorP(basicColor_l)
        GameNotificationEventHandler_S.getInstance().fireEvent(Self.gameNotificationEvent_LockedFeatureNotificationUtil_t)
    End Method
End Type

Type LockedFeatureNotificationUtil_S
    Global jinst:LockedFeatureNotificationUtil_S
    Field instance:LockedFeatureNotificationUtil

    Function jc:LockedFeatureNotificationUtil_S()
        If jinst = Null Then
            jinst = New LockedFeatureNotificationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New LockedFeatureNotificationUtil.jinit_LockedFeatureNotificationUtil()
    End Method
    

    Function getInstance:LockedFeatureNotificationUtil()
        Return LockedFeatureNotificationUtil_S.jc().instance
    End Function
End Type

