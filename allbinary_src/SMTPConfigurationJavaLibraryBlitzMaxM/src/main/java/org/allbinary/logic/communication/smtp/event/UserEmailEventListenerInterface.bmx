' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event
' juses EventListener EmailEvent Exception

Interface UserEmailEventListenerInterface Extends EventListener
    Method onEmailSendRequest(userEmailInfoEvent:EmailEvent)
End Interface

Type UserEmailEventListenerInterface_S
    Global jinst:UserEmailEventListenerInterface_S

    Function jc:UserEmailEventListenerInterface_S()
        If jinst = Null Then
            jinst = New UserEmailEventListenerInterface_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

