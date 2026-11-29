' Generated Code Do Not Modify
' package org.allbinary.content
' juses NotificationBuilder Notification_Builder JSystem Notification Parcelable Context Command JInteger PendingIntent

Type NotificationBuilderAPI23 Extends NotificationBuilder

    Method jinit_NotificationBuilderAPI23:NotificationBuilderAPI23()
        Self.jinit_NotificationBuilder()
        Return Self
    End Method
    

    Method build:Parcelable(context_l:Context, command_l:Command, message:String, integer_l:JInteger, pendingIntent_l:PendingIntent)
        Local notification_l:Notification = New Notification_Builder.jinit_Notification_Builder(context_l).setSmallIcon(integer_l.intValue()).setTicker(message).setWhen(JSystem_S.currentTimeMillis()).setContentTitle(command_l.getLabel()).setContentText(message).setContentIntent(pendingIntent_l).build()
        Return notification_l
    End Method
End Type

Type NotificationBuilderAPI23_S
    Global jinst:NotificationBuilderAPI23_S

    Function jc:NotificationBuilderAPI23_S()
        If jinst = Null Then
            jinst = New NotificationBuilderAPI23_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

