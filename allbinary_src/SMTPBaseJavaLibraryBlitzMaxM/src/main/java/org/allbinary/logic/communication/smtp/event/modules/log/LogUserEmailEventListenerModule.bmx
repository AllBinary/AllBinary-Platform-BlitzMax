' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.modules.log
' juses UserEmailEventListenerInterface LogUtil LogConfigTypes LogConfigTypeFactory EmailEvent Exception

Type LogUserEmailEventListenerModule Extends JObject Implements UserEmailEventListenerInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_LogUserEmailEventListenerModule()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_LogUserEmailEventListenerModule:LogUserEmailEventListenerModule()
        Self.jfields_LogUserEmailEventListenerModule()
        Return Self
    End Method
    

    Method onEmailSendRequest(userEmailInfoEvent:EmailEvent)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Local message:String = "Logging EmailEvent - Temporary Listener for debugging.~n~n" + userEmailInfoEvent.toString()
            Self.logUtil_t.putF(message, Self, "onEmailSendRequest")
        End If
    End Method
End Type

Type LogUserEmailEventListenerModule_S
    Global jinst:LogUserEmailEventListenerModule_S

    Function jc:LogUserEmailEventListenerModule_S()
        If jinst = Null Then
            jinst = New LogUserEmailEventListenerModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

