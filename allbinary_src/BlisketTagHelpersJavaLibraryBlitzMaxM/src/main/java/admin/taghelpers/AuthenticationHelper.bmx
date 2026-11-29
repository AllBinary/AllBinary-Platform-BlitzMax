' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil WeblisketSession UserRole JInteger HttpServletRequest HashMap PageContext Exception LogConfigTypes LogConfigTypeFactory TagSupport Calendar StringMaker JBoolean BooleanUtil BasicUserRole UserRoleFactory UserEntityFactory UserEntityInterface UserInterface BasicArrayList StringUtil GLOBALS2 BooleanFactory

Type AuthenticationHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field weblisketSession_AuthenticationHelper_t:WeblisketSession
    Field authenticated_AuthenticationHelper:String
    Field sessionUserName_AuthenticationHelper:String
    Field role_AuthenticationHelper:UserRole
    Field timeout_AuthenticationHelper:String
    Field attemptsInteger_AuthenticationHelper:JInteger

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AuthenticationHelper:AuthenticationHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_AuthenticationHelper(hashMap_l, HttpServletRequest(pageContext_l.getRequest()))
        Return Self
    End Method
    

    Method jinit_AuthenticationHelper:AuthenticationHelper(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Self.jinit_TagHelper()
        Self.jfields_AuthenticationHelper()
        Self.weblisketSession_AuthenticationHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, httpServletRequest_l)
        Self.getFormData()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
            Self.logUtil_t.putF(Self.outputSessionInfo(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method getFormData()
        Self.authenticated_AuthenticationHelper = Self.weblisketSession_AuthenticationHelper_t.getAuthentication()
        Self.sessionUserName_AuthenticationHelper = Self.weblisketSession_AuthenticationHelper_t.getUserName()
        Self.role_AuthenticationHelper = Self.weblisketSession_AuthenticationHelper_t.getRole()
        Self.attemptsInteger_AuthenticationHelper = Self.weblisketSession_AuthenticationHelper_t.getAttempts()
        Self.timeout_AuthenticationHelper = Self.weblisketSession_AuthenticationHelper_t.getTimeout()
    End Method
    

    Method invalidateSession:JInteger()
        Try
            Self.weblisketSession_AuthenticationHelper_t.clear()
            Return New JInteger.jinit_JInteger(TagSupport_S.jc().EVAL_BODY_INCLUDE)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "invalidateSession()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method isSessionOld:JBoolean()
        If Self.role_AuthenticationHelper <> Null Then
            Local timeCreated:Long = Self.weblisketSession_AuthenticationHelper_t.getCreationTime()
            Local sessionTimout:Long = Self.role_AuthenticationHelper.getSessionTimeout()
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
                Return JBoolean_S.jc().TRUE_
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                Self.logUtil_t.putF("Role Is Not In Session", Self, "isSessionOld()")
            End If
        End If
        Return Self.isRarelyUsedSession()
    End Method
    

    Method isRarelyUsedSession:JBoolean()
        If Self.role_AuthenticationHelper <> Null Then
            Local timeCreated:Long = Self.weblisketSession_AuthenticationHelper_t.getCreationTime()
            Local lastAccess:Long = Self.weblisketSession_AuthenticationHelper_t.getLastAccessedTime()
            Local inactivityAllowed:Long = Self.role_AuthenticationHelper.getSessionInactivityTimeout()
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local timeFirst:Long = calendar_l.getTimeInMillis() - lastAccess
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Session Is Rarely Used - Timeout: ")
                stringBuffer.appendlong(lastAccess)
                stringBuffer.append(" Eval: ")
                stringBuffer.appendlong(timeFirst)
                stringBuffer.append(" > ")
                stringBuffer.appendlong(inactivityAllowed)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "isRarelyUsedSession()")
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                Self.logUtil_t.putF("Role Is Not In Session", Self, "isRarelyUsedSession()")
            End If
        End If
        Return JBoolean_S.jc().FALSE_
    End Method
    

    Method validRole:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Trying New login<p/>")
            Return stringBuffer.toString()
        Catch e:Exception
            Local error:String = "Failed to set valid role"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "validRole()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method invalidRole:String()
        Try
            Self.weblisketSession_AuthenticationHelper_t.setAuthenticated(False)
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Sorry your username and password is invalid on this page. ")
            stringBuffer.append("Trying New login<p/>")
            Return stringBuffer.toString()
        Catch e:Exception
            Local error:String = "Failed to set role invalid"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "invalidRole()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method isAuthenticated:Int()
        If BooleanUtil_S.getInstance().getFromString(Self.authenticated_AuthenticationHelper) Then
            Return True
        Else
            Return False
        End If
        Return False
    End Method
    

    Method isAuthenticationSessionValid:JBoolean(roles:BasicArrayList)
        Try
            If Self.role_AuthenticationHelper <> Null Then
                If Self.isAuthenticated() Then
                    If Self.sessionUserName_AuthenticationHelper <> Null Then
                        Local basicUserRole_l:BasicUserRole = Self.role_AuthenticationHelper.getBasicUserRole()
                        Local basicUserRoleArray:Object[] = roles.toArray()
                        Local size:Int = basicUserRoleArray.Length
                        If 1 Then
                            Local index:Int = 0
                            #jl1
                            While index < size
                            Local mustBeOfRole:BasicUserRole = BasicUserRole(basicUserRoleArray[index])
                            If basicUserRole_l.equals(mustBeOfRole) Then
                                If basicUserRole_l.equals(UserRoleFactory_S.getInstance().CUSTOMER) Then
                                    Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
                                    Local userInterface_l:UserInterface = userEntityInterface_l.getUser(Self.sessionUserName_AuthenticationHelper)
                                    If (Not userInterface_l.isSessionValid().booleanValue()) Then
                                        Return JBoolean_S.jc().FALSE_
                                    End If
                                End If
                                Return JBoolean_S.jc().TRUE_
                            End If
                                index :+ 1
                            Wend
                        End If
                    End If
                    Return JBoolean_S.jc().FALSE_
                End If
            Else
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATION) Then
                    Self.logUtil_t.putF("Role Is Not In Session", Self, "isAuthenticationSessionValid()")
                End If
            End If
            Return JBoolean_S.jc().FALSE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isAuthenticatedSessionValid()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method nextAttempt()
        If (Self.attemptsInteger_AuthenticationHelper <> Null) And (Self.attemptsInteger_AuthenticationHelper.intValue() > 0) Then
            Self.weblisketSession_AuthenticationHelper_t.setAttempts(New JInteger.jinit_JInteger(Self.attemptsInteger_AuthenticationHelper.intValue() + 1))
        Else
            Self.weblisketSession_AuthenticationHelper_t.setAttempts(New JInteger.jinit_JInteger(1))
        End If
    End Method
    

    Method processIfNewLogin:JBoolean(userName:String, password:String)
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.putF("Starting: " + userName, Self, "processIfNewLogin()")
            End If
            If (((userName <> Null) And ((userName).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0)) And (password <> Null)) And ((password).Compare(StringUtil_S.getInstance().EMPTY_STRING) <> 0) Then
                Local login:String = ""
                Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
                login = userEntityInterface_l.login(userName, password)
                If (login).Compare(GLOBALS2_S.jc().LOGINSUCCESS) = 0 Then
                    Local userInterface_l:UserInterface = userEntityInterface_l.getUser(userName)
                    If userInterface_l.isSessionValid().booleanValue() Then
                        Self.weblisketSession_AuthenticationHelper_t.setAttempts(New JInteger.jinit_JInteger(0))
                        Return JBoolean_S.jc().TRUE_
                    End If
                End If
                Self.nextAttempt()
                Return JBoolean_S.jc().FALSE_
            End If
            Self.nextAttempt()
            Return JBoolean_S.jc().FALSE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processIfNewLogin()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method processInvalidation:JBoolean()
        Try
            If BooleanUtil_S.getInstance().getFromString(Self.timeout_AuthenticationHelper) Then
                Self.invalidateSession()
                Return JBoolean_S.jc().TRUE_
            End If
            If 1 Then
                Self.weblisketSession_AuthenticationHelper_t.setTimeout(BooleanFactory_S.getInstance().TRUE_STRING)
                Return JBoolean_S.jc().FALSE_
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().AUTHENTICATIONERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processInvalidation()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method outputSessionInfo:String()
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local timeCreated:Long = Self.weblisketSession_AuthenticationHelper_t.getCreationTime()
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Local lastAccess:Long = Self.weblisketSession_AuthenticationHelper_t.getLastAccessedTime()
            stringBuffer.append(("Time Since Last Access: " + String((calendar_l.getTimeInMillis() - lastAccess))) + "<br/>~n")
            If Self.role_AuthenticationHelper <> Null Then
                stringBuffer.append("Auth: ")
                stringBuffer.append(Self.authenticated_AuthenticationHelper)
                stringBuffer.append(" UserName: ")
                stringBuffer.append(Self.sessionUserName_AuthenticationHelper)
                stringBuffer.append(" Role: ")
                stringBuffer.append(Self.role_AuthenticationHelper.toString())
                stringBuffer.append("<br/>~n")
                stringBuffer.append("Time Left: ")
                stringBuffer.appendlong((Self.role_AuthenticationHelper.getSessionTimeout() - (calendar_l.getTimeInMillis() - timeCreated)))
                stringBuffer.append("<br/>~n")
                stringBuffer.append("Inactivity Time Allowed: ")
                stringBuffer.appendlong(Self.role_AuthenticationHelper.getSessionTimeout())
                stringBuffer.append("<br/>~n")
                stringBuffer.append("Inactivity Time Allowed: ")
                stringBuffer.appendlong(Self.role_AuthenticationHelper.getSessionInactivityTimeout())
                stringBuffer.append("<br/>~n")
            Else
                stringBuffer.append("Role Is Not Set<br/>~n")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            Return "Error"
        End Try
        Return ""
    End Method
    

    Method getRole:UserRole()
        Return Self.role_AuthenticationHelper
    End Method
End Type

Type AuthenticationHelper_S
    Global jinst:AuthenticationHelper_S

    Function jc:AuthenticationHelper_S()
        If jinst = Null Then
            jinst = New AuthenticationHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

