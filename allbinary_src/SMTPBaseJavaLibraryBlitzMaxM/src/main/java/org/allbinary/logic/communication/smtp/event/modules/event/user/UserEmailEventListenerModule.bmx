' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.event.modules.event.user
' juses UserEmailEventListenerInterface LogUtil UserInterface BasicEmail EmailQueueFactory EmailInterface EmailEvent Exception LogConfigTypes LogConfigTypeFactory

Type UserEmailEventListenerModule Extends JObject Implements UserEmailEventListenerInterface
    Field logUtil_t:LogUtil
    Field userInterface_UserEmailEventListenerModule_t:UserInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserEmailEventListenerModule()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UserEmailEventListenerModule:UserEmailEventListenerModule(userInterface_l:UserInterface)
        Self.jfields_UserEmailEventListenerModule()
        Self.userInterface_UserEmailEventListenerModule_t = userInterface_l
        Return Self
    End Method
    

    Method onEmailSendFailure(emailEvent_l:EmailEvent)
        Local to_:String = Self.userInterface_UserEmailEventListenerModule_t.getSecondaryEmail()
        Local email:BasicEmail = New BasicEmail.jinit_BasicEmail(emailEvent_l.getEmailInfo(), to_)
        EmailQueueFactory_S.getInstance().offer(EmailInterface(email.getEmail()))
    End Method
    

    Method onEmailSendRequest(emailEvent_l:EmailEvent)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
            Self.logUtil_t.putF("Add Email To Que For Sending: " + emailEvent_l.toString(), Self, "onEmailSendRequest")
        End If
        Local to_:String = Self.userInterface_UserEmailEventListenerModule_t.getMainEmail()
        Local email:BasicEmail = New BasicEmail.jinit_BasicEmail(emailEvent_l.getEmailInfo(), to_)
        EmailQueueFactory_S.getInstance().offer(EmailInterface(email.getEmail()))
    End Method
End Type

Type UserEmailEventListenerModule_S
    Global jinst:UserEmailEventListenerModule_S

    Function jc:UserEmailEventListenerModule_S()
        If jinst = Null Then
            jinst = New UserEmailEventListenerModule_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

