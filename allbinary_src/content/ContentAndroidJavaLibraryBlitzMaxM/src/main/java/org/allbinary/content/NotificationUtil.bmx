' Generated Code Do Not Modify
' package org.allbinary.content
' juses LogUtil ResourceUtil Context NotificationManager NotificationBuilder AndroidInfoFactory NotificationBuilderAPI23 CommandUriAction Intent JInteger PendingIntent CommonStrings Command

Type NotificationUtil Extends JObject
    Field logUtil_t:LogUtil
    Field notificationManager_NotificationUtil_t:NotificationManager
    Field notificationBuilder_NotificationUtil_t:NotificationBuilder

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NotificationUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.notificationManager_NotificationUtil_t = jcast_NotificationUtil_notificationmanager(ResourceUtil_S.getInstance().getContext().getSystemService(Context_S.jc().NOTIFICATION_SERVICE))
    End Method
    

    Method jinit_NotificationUtil:NotificationUtil()
        Self.jfields_NotificationUtil()
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        If SDK_VERSION > 22 Then
            Self.notificationBuilder_NotificationUtil_t = New NotificationBuilderAPI23.jinit_NotificationBuilderAPI23()
        Else
            Self.notificationBuilder_NotificationUtil_t = NotificationBuilder_S.jc().NULL_NOTIFICATION_BUILDER
        End If
        Return Self
    End Method
    

    Method notify(command_l:Command, resource:String, message:String)
        Local context_l:Context = ResourceUtil_S.getInstance().getContext()
        Local intent_l:Intent = CommandUriAction_S.getInstance().getIntent(command_l)
        Local integer_l:JInteger = ResourceUtil_S.getInstance().getResourceId(resource)
        Local FLAG_IMMUTABLE:Int = 1 Shl 26
        Local SDK_VERSION:Int = AndroidInfoFactory_S.getInstance().getVersion()
        Local pendingIntent_l:PendingIntent = PendingIntent_S.getActivity(context_l, 0, intent_l, JR.iifI(SDK_VERSION > 22, FLAG_IMMUTABLE, 0))
        If Self.notificationBuilder_NotificationUtil_t = Null Then
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            Self.logUtil_t.putF(commonStrings_l.EXCEPTION, Self, commonStrings_l.NOT_IMPLEMENTED)
            Return
        End If
        Self.notificationBuilder_NotificationUtil_t.build(context_l, command_l, message, integer_l, pendingIntent_l)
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

