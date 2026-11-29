' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.configuration.user.event
' juses

Interface UserEmailEventConfigurationInterface
    Method getName:String()
    Method setName(name:String)
    Method getEventListenerClassPath:String()
    Method setEventListenerClassPath(eventListenerClassPath:String)
    Method log:String()
End Interface

Type UserEmailEventConfigurationInterface_S
    Global jinst:UserEmailEventConfigurationInterface_S

    Function jc:UserEmailEventConfigurationInterface_S()
        If jinst = Null Then
            jinst = New UserEmailEventConfigurationInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

