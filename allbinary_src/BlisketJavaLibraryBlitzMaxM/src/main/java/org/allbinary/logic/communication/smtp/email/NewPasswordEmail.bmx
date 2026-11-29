' Generated Code Do Not Modify
' package org.allbinary.logic.communication.smtp.email
' juses LogUtil CommonStrings AbeClientInformationInterface UserInterface Exception LogConfigTypes LogConfigTypeFactory AdminEmailInfo BasicEmailInfo EmailInfo AdminUserEmailEventHandlerSingletons UserEmailEventNameData UserEmailEventHandler UserEmailEventHandlerSingletons

Type NewPasswordEmail Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field abeClientInformation_NewPasswordEmail:AbeClientInformationInterface
    Field userInterface_NewPasswordEmail_t:UserInterface
    Field newPassword_NewPasswordEmail:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NewPasswordEmail()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_NewPasswordEmail:NewPasswordEmail(abeClientInformation:AbeClientInformationInterface, userInterface_l:UserInterface, newPassword:String)
        Self.jfields_NewPasswordEmail()
        Self.abeClientInformation_NewPasswordEmail = abeClientInformation
        Self.userInterface_NewPasswordEmail_t = userInterface_l
        Self.newPassword_NewPasswordEmail = newPassword
        Return Self
    End Method
    

    Method process()
        Self.notifyStoreAdmin()
        Self.notifyUser()
    End Method
    

    Method notifyStoreAdmin()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("notifyStoreAdmin", Self, "notifyStoreAdmin")
            End If
            Local emailSubject:String = "New Password For User: " + Self.userInterface_NewPasswordEmail_t.getUserName()
            Local emailBody:String = "New Password: " + Self.newPassword_NewPasswordEmail
            Local basicEmailInfo_l:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(emailSubject, emailBody))
            Local emailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(basicEmailInfo_l)
            Local adminUserEmailEventHandler:UserEmailEventHandler = AdminUserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_NewPasswordEmail, UserEmailEventNameData_S.jc().NEWPASSWORD)
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData_S.jc().NEWPASSWORD, emailInfo_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "emailAdmin", e)
            End If
        End Try
    End Method
    

    Method notifyUser()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGING) Then
                Self.logUtil_t.putF("Email User", Self, "notifyUser()")
            End If
            Local subject:String = "New Password"
            Local body:String = "New Password: " + Self.newPassword_NewPasswordEmail
            Local basicEmailInfo_l:BasicEmailInfo = BasicEmailInfo(New AdminEmailInfo.jinit_AdminEmailInfo(subject, body))
            Local emailInfo_l:EmailInfo = New EmailInfo.jinit_EmailInfo(basicEmailInfo_l)
            Local userEmailEventHandler_l:UserEmailEventHandler = UserEmailEventHandlerSingletons_S.getInstance().getInstance(Self.abeClientInformation_NewPasswordEmail, UserEmailEventNameData_S.jc().NEWPASSWORD, Self.userInterface_NewPasswordEmail_t)
            userEmailEventHandler_l.receiveEmailInfo(UserEmailEventNameData_S.jc().NEWPASSWORD, emailInfo_l)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().EMAILLOGGINGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "notifyUser", e)
            End If
            Throw e
        End Try
    End Method
End Type

Type NewPasswordEmail_S
    Global jinst:NewPasswordEmail_S

    Function jc:NewPasswordEmail_S()
        If jinst = Null Then
            jinst = New NewPasswordEmail_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

