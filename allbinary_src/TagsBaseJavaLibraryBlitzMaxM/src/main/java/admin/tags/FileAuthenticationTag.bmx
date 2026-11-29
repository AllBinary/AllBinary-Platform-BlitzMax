' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil JInteger BasicWeblisketSession HttpServletRequest BasicUserRole BasicArrayList WeblisketSessionData InstallerInfo LicensingException LogConfigTypes LogConfigTypeFactory Exception TagSupport Calendar StringMaker JBoolean BasicUserRoleFactory BooleanUtil StringUtil GLOBALS2 BooleanFactory AbResponseHandler JspTagException

Type FileAuthenticationTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field attemptsInteger_FileAuthenticationTag:JInteger
    Field weblisketSession_FileAuthenticationTag:BasicWeblisketSession
    Field request_FileAuthenticationTag:HttpServletRequest
    Field command_FileAuthenticationTag:String
    Field userName_FileAuthenticationTag:String
    Field password_FileAuthenticationTag:String
    Field newPassword_FileAuthenticationTag:String
    Field authenticated_FileAuthenticationTag:String
    Field sessionUserName_FileAuthenticationTag:String
    Field role_FileAuthenticationTag:BasicUserRole
    Field timeout_FileAuthenticationTag:String
    Field roles_FileAuthenticationTag:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileAuthenticationTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_FileAuthenticationTag:FileAuthenticationTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_FileAuthenticationTag()
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_FileAuthenticationTag = command
    End Method
    

    Method setUserName(userName:String)
        Self.userName_FileAuthenticationTag = userName
    End Method
    

    Method setPassword(value:String)
        Self.password_FileAuthenticationTag = value
    End Method
    

    Method setNewPassword(value:String)
        Self.newPassword_FileAuthenticationTag = value
    End Method
    

    Method setRoles(values:BasicArrayList)
        Self.roles_FileAuthenticationTag = values
    End Method
    

    Method makeSessionValid(storedRole:BasicUserRole, userName:String)
        Self.weblisketSession_FileAuthenticationTag.setAuthenticated()
        Self.weblisketSession_FileAuthenticationTag.setRole(storedRole)
        Self.weblisketSession_FileAuthenticationTag.setUserName(userName)
        Self.request_FileAuthenticationTag.removeAttribute(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
        Self.request_FileAuthenticationTag.removeAttribute(WeblisketSessionData_S.jc().REMOVABLEPASSWORD)
    End Method
    

    Method getFormData()
        Self.authenticated_FileAuthenticationTag = Self.weblisketSession_FileAuthenticationTag.getAuthentication()
        Self.sessionUserName_FileAuthenticationTag = Self.weblisketSession_FileAuthenticationTag.getUserName()
        Self.role_FileAuthenticationTag = Self.weblisketSession_FileAuthenticationTag.getRole()
        Self.attemptsInteger_FileAuthenticationTag = Self.weblisketSession_FileAuthenticationTag.getAttempts()
        Self.timeout_FileAuthenticationTag = Self.weblisketSession_FileAuthenticationTag.getTimeout()
    End Method
    

    Method nextAttempt()
        If (Self.attemptsInteger_FileAuthenticationTag <> Null) And (Self.attemptsInteger_FileAuthenticationTag.intValue() > 0) Then
            Self.weblisketSession_FileAuthenticationTag.setAttempts(New JInteger.jinit_JInteger(Self.attemptsInteger_FileAuthenticationTag.intValue() + 1))
        Else
            Self.weblisketSession_FileAuthenticationTag.setAttempts(New JInteger.jinit_JInteger(1))
        End If
    End Method
    

    Method changePassword:Int()
        Try
            Local userName:String = Self.request_FileAuthenticationTag.getParameter(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
            Local password:String = Self.request_FileAuthenticationTag.getParameter(WeblisketSessionData_S.jc().REMOVABLEPASSWORD)
            Local newPassword:String = Self.request_FileAuthenticationTag.getParameter(WeblisketSessionData_S.jc().REMOVABLENEWPASSWORD)
            Local newReenteredPassword:String = Self.request_FileAuthenticationTag.getParameter(WeblisketSessionData_S.jc().REMOVABLEREENTERNEWPASSWORD)
            If (newPassword).Compare(newReenteredPassword) <> 0 Then
                Return False
            End If
            Local installerInfo_l:InstallerInfo = New InstallerInfo.jinit_InstallerInfo()
            If installerInfo_l.isValid(userName, password) Then
                installerInfo_l.setPassword(newPassword)
                installerInfo_l.write()
                Self.weblisketSession_FileAuthenticationTag.setUserName(userName)
                Self.weblisketSession_FileAuthenticationTag.setPassword(newPassword)
                Return True
            End If
            Return False
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "invalidateSession()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method invalidateSession:Int()
        Try
            Self.weblisketSession_FileAuthenticationTag.clear()
            Return New JInteger.jinit_JInteger(TagSupport_S.jc().EVAL_BODY_INCLUDE).intValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "invalidateSession()", e)
            End If
            Return TagSupport_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
    

    Method isSessionOld:Int()
        Try
            If Self.role_FileAuthenticationTag <> Null Then
                Local timeCreated:Long = Self.weblisketSession_FileAuthenticationTag.getCreationTime()
                Local sessionTimout:Long = Self.role_FileAuthenticationTag.getSessionTimeout()
                Local calendar_l:Calendar = Calendar_S.getInstance()
                Local timeFirst:Long = calendar_l.getTimeInMillis() - sessionTimout
                If timeFirst > timeCreated Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Session Is Old - Timeout: ")
                        stringBuffer.appendlong(sessionTimout)
                        stringBuffer.append(" Eval: ")
                        stringBuffer.appendlong(timeFirst)
                        stringBuffer.append(" > ")
                        stringBuffer.appendlong(timeCreated)
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, "isSessionOld()")
                    End If
                    Return JBoolean_S.jc().TRUE_.booleanValue()
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                    Self.logUtil_t.putF("Role Is Not In Session", Self, "isSessionOld()")
                End If
            End If
            Return Self.isRarelyUsedSession().booleanValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isSessionOld()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method isRarelyUsedSession:JBoolean()
        If Self.role_FileAuthenticationTag <> Null Then
            Local timeCreated:Long = Self.weblisketSession_FileAuthenticationTag.getCreationTime()
            Local lastAccess:Long = Self.weblisketSession_FileAuthenticationTag.getLastAccessedTime()
            Local timePassed:Long = Self.role_FileAuthenticationTag.getSessionInactivityTimeout()
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local timeFirst:Long = calendar_l.getTimeInMillis() - lastAccess
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Session Is Rarely Used - Timeout: ")
                stringBuffer.appendlong(lastAccess)
                stringBuffer.append(" Eval: ")
                stringBuffer.appendlong(timeFirst)
                stringBuffer.append(" > ")
                stringBuffer.appendlong(timePassed)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "isRarelyUsedSession()")
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                Self.logUtil_t.putF("Role Is Not In Session", Self, "isRarelyUsedSession()")
            End If
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method isRoleValid:Int()
        Try
            Self.makeSessionValid(BasicUserRoleFactory_S.getInstance().INSTALLER, Self.userName_FileAuthenticationTag)
            Return JBoolean_S.jc().TRUE_.booleanValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isRoleValid()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method validRole:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Trying New login<p>")
            Return stringBuffer.toString()
        Catch e:Exception
            Local error:String = "Failed to set valid role"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "validRole()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method invalidRole:String()
        Try
            Self.weblisketSession_FileAuthenticationTag.setAuthenticated(False)
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Sorry your username and password is invalid on this page.")
            stringBuffer.append("Trying New login<p>")
            Return stringBuffer.toString()
        Catch e:Exception
            Local error:String = "Failed to set role invalid"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "invalidRole()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method isAuthenticationSessionValid:Int()
        Try
            If BooleanUtil_S.getInstance().getFromString(Self.authenticated_FileAuthenticationTag) Then
                Local size:Int = Self.roles_FileAuthenticationTag.size()
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local mustBeOfRole:BasicUserRole = BasicUserRole(Self.roles_FileAuthenticationTag.get(index))
                    If (Self.sessionUserName_FileAuthenticationTag <> Null) And Self.role_FileAuthenticationTag.equals(mustBeOfRole) Then
                        Return JBoolean_S.jc().TRUE_.booleanValue()
                    End If
                        index :+ 1
                    Wend
                End If
                Return JBoolean_S.jc().FALSE_.booleanValue()
            End If
            Return JBoolean_S.jc().FALSE_.booleanValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isAuthenticationSessionValid()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method processIfNewLogin:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.putF((("Starting for User: " + Self.userName_FileAuthenticationTag) + " Attempt: ") + JR.str(Self.weblisketSession_FileAuthenticationTag.getAttempts()), Self, "processIfNewLogin()")
            End If
            If (((Self.userName_FileAuthenticationTag <> Null) And ((Self.userName_FileAuthenticationTag).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0)) And (Self.password_FileAuthenticationTag <> Null)) And ((Self.password_FileAuthenticationTag).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0) Then
                Local login:String = ""
                Local installerInfo_l:InstallerInfo = New InstallerInfo.jinit_InstallerInfo()
                If installerInfo_l.isValid(Self.userName_FileAuthenticationTag, Self.password_FileAuthenticationTag) Then
                    login = GLOBALS2_S.jc().LOGINSUCCESS
                Else
                    login = GLOBALS2_S.jc().LOGINFAILED
                End If
                If (login).Compare(GLOBALS2_S.jc().LOGINSUCCESS) = 0 Then
                    Self.weblisketSession_FileAuthenticationTag.setAttempts(New JInteger.jinit_JInteger(0))
                    Return JBoolean_S.jc().TRUE_.booleanValue()
                End If
                Self.nextAttempt()
                Return JBoolean_S.jc().FALSE_.booleanValue()
            End If
            Self.nextAttempt()
            Return JBoolean_S.jc().FALSE_.booleanValue()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processIfNewLogin()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method processInvalidation:Int()
        Try
            If BooleanUtil_S.getInstance().getFromString(Self.timeout_FileAuthenticationTag) Then
                Self.invalidateSession()
                Return JBoolean_S.jc().TRUE_.booleanValue()
            End If
            If 1 Then
                Self.weblisketSession_FileAuthenticationTag.setTimeout(BooleanFactory_S.getInstance().TRUE_STRING)
                Return JBoolean_S.jc().FALSE_.booleanValue()
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isSetToInvalidate()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method doStartTag:Int()
        Try
            Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
            Self.request_FileAuthenticationTag = HttpServletRequest(Self.pageContext.getRequest())
            Self.weblisketSession_FileAuthenticationTag = New BasicWeblisketSession.jinit_BasicWeblisketSession(Self.pageContext)
            Self.getFormData()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Started", Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If Self.command_FileAuthenticationTag <> Null Then
                If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().CHANGEPASSWORD) = 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Self.logUtil_t.putF("Change Password", Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    If (Not Self.changePassword()) Then
                        Self.pageContext.getOut().print("Password Change Attempt Failed.<p>")
                        Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                    Else
                        Self.pageContext.getOut().print("Password Changed Successfully.<p>")
                        Return CustomTagSupport_S.jc().SKIP_BODY
                    End If
                ElseIf (Self.command_FileAuthenticationTag).Compare(WeblisketSessionData_S.jc().INVALIDATESESSION) = 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Self.logUtil_t.putF("INVALIDATESESSION", Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    Return Self.invalidateSession()
                Else
                    If Self.isSessionOld() Then
                        If Self.processInvalidation() Then
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Processing Invalidation", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            Self.pageContext.getOut().print("Please login again.<p>")
                            If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return TagSupport_S.jc().SKIP_BODY
                            Else
                                Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        Else
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Preparing session for invalidation", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return TagSupport_S.jc().SKIP_BODY
                            Else
                                Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        End If
                    End If
                    If ((((Self.userName_FileAuthenticationTag = Null) Or ((Self.userName_FileAuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) = 0)) And ((Self.password_FileAuthenticationTag = Null) Or ((Self.password_FileAuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) = 0))) And (Self.roles_FileAuthenticationTag <> Null)) And Self.isAuthenticationSessionValid() Then
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Authenticated session is valid", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                            Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                        Else
                            Return TagSupport_S.jc().SKIP_BODY
                        End If
                    End If
                    If ((Self.userName_FileAuthenticationTag <> Null) And (Self.password_FileAuthenticationTag <> Null)) And Self.processIfNewLogin() Then
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Processing new login.", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If Self.isRoleValid() Then
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Role is valid - Processing new login", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            Self.pageContext.getOut().print(Self.validRole())
                            If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                            Else
                                Return CustomTagSupport_S.jc().SKIP_BODY
                            End If
                        Else
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Role is not valid - Processing new login", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            Self.pageContext.getOut().print(Self.invalidRole())
                            If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return CustomTagSupport_S.jc().SKIP_BODY
                            Else
                                Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        End If
                    Else
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Invalid Login", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If (((Self.userName_FileAuthenticationTag <> Null) And ((Self.userName_FileAuthenticationTag).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0)) And (Self.password_FileAuthenticationTag <> Null)) And ((Self.password_FileAuthenticationTag).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0) Then
                            Self.pageContext.getOut().print("Sorry your username and/or password is invalid.<p>")
                        End If
                    End If
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                        stringBuffer.append("Major authentication error - userName: ")
                        stringBuffer.append(Self.userName_FileAuthenticationTag)
                        stringBuffer.append(" Password: ")
                        stringBuffer.append(Self.password_FileAuthenticationTag)
                        stringBuffer.append(" Command: ")
                        stringBuffer.append(Self.command_FileAuthenticationTag)
                        Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    If (Self.command_FileAuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                        Return TagSupport_S.jc().SKIP_BODY
                    Else
                        Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                    End If
                End If
            End If
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return CustomTagSupport_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type FileAuthenticationTag_S
    Global jinst:FileAuthenticationTag_S

    Function jc:FileAuthenticationTag_S()
        If jinst = Null Then
            jinst = New FileAuthenticationTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

