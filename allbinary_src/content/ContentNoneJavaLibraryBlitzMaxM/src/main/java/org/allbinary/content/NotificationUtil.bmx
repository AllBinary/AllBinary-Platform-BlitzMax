' Generated Code Do Not Modify
' package org.allbinary.content
' juses Command

Type NotificationUtil Extends JObject

    Method jinit_NotificationUtil:NotificationUtil()
        Return Self
    End Method
    

    Method notify(command_l:Command, resource:String, message:String)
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

