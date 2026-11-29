' Generated Code Do Not Modify
' package org.allbinary.content
' juses NullParcelable Parcelable Context Command JInteger PendingIntent

Type NotificationBuilder Extends JObject

    Method jinit_NotificationBuilder:NotificationBuilder()
        Return Self
    End Method
    

    Method build:Parcelable(context_l:Context, command_l:Command, message:String, integer_l:JInteger, pendingIntent_l:PendingIntent)
        Return NullParcelable_S.jc().NULL_PARCELABLE
    End Method
End Type

Type NotificationBuilder_S
    Global jinst:NotificationBuilder_S
    Field NULL_NOTIFICATION_BUILDER:NotificationBuilder

    Function jc:NotificationBuilder_S()
        If jinst = Null Then
            jinst = New NotificationBuilder_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_NOTIFICATION_BUILDER = New NotificationBuilder.jinit_NotificationBuilder()
    End Method
End Type

