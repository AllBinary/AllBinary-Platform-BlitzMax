' Generated Code Do Not Modify
' package org.allbinary.content
' juses ResourceUtil Context NotificationManager CommandUriAction Intent JInteger Notification JSystem PendingIntent TsUtil Command

Type NotificationUtil Extends JObject
    Field notificationManager_NotificationUtil_t:NotificationManager

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NotificationUtil()
        Self.notificationManager_NotificationUtil_t = jcast_NotificationUtil_notificationmanager(ResourceUtil_S.getInstance().getContext().getSystemService(Context_S.jc().NOTIFICATION_SERVICE))
    End Method

    Method jinit_NotificationUtil:NotificationUtil()
        Self.jfields_NotificationUtil()
        Return Self
    End Method
    

    Method notify(command_l:Command, resource:String, message:String)
        Local context_l:Context = ResourceUtil_S.getInstance().getContext()
        Local intent_l:Intent = CommandUriAction_S.getInstance().getIntent(command_l)
        Local integer_l:JInteger = ResourceUtil_S.getInstance().getResourceId(resource)
        Local notification_l:Notification = New Notification.jinit_Notification(integer_l.intValue(), message, JSystem_S.currentTimeMillis())
        Local pendingIntent_l:PendingIntent = PendingIntent_S.getActivity(context_l, 0, intent_l, 0)
        notification_l.setLatestEventInfo(context_l, command_l.getLabel(), message, pendingIntent_l)
        Self.notificationManager_NotificationUtil_t.notify(TsUtil_S.getInstance().hashCode(command_l), notification_l)
    End Method
End Type

Type NotificationUtil_S
    Global jinst:NotificationUtil_S
    Field SINGLETON:NotificationUtil

    Function jc:NotificationUtil_S()
        If jinst = Null Then
            jinst = New NotificationUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New NotificationUtil.jinit_NotificationUtil()
    End Method
    

    Function getInstance:NotificationUtil()
        Return NotificationUtil_S.jc().SINGLETON
    End Function
End Type

Function jcast_NotificationUtil_notificationmanager:NotificationManager(o:Object)
    Return NotificationManager(o)
End Function

