' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport LogUtil BasicArrayList HashMap StringUtil AuthenticationRequestHelperFactory Method_ JBoolean LicensingException LogConfigTypes LogConfigTypeFactory Exception AuthenticationHelperFactory JInteger TagSupport HttpServletRequest StringMaker StdUtil GLOBALS2 WeblisketSessionData AbResponseHandler JspTagException

Type AuthenticationTag Extends CustomTagSupport
    Field logUtil_t:LogUtil
    Field command_AuthenticationTag:String
    Field userName_AuthenticationTag:String
    Field password_AuthenticationTag:String
    Field newPassword_AuthenticationTag_f:String
    Field roles_AuthenticationTag:BasicArrayList
    Field propertiesHashMap_AuthenticationTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AuthenticationTag:AuthenticationTag()
        Self.jinit_CustomTagSupport()
        Self.jfields_AuthenticationTag()
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.userName_AuthenticationTag = stringUtil_l.EMPTY_STRING
        Self.password_AuthenticationTag = stringUtil_l.EMPTY_STRING
        Return Self
    End Method
    

    Method setCommand(command:String)
        Self.command_AuthenticationTag = command
    End Method
    

    Method setUserName(userName:String)
        Self.userName_AuthenticationTag = userName
    End Method
    

    Method setPassword(value:String)
        Self.password_AuthenticationTag = value
    End Method
    

    Method setNewPassword(value:String)
        Self.newPassword_AuthenticationTag_f = value
    End Method
    

    Method setRoles(values:BasicArrayList)
        Self.roles_AuthenticationTag = values
    End Method
    

    Method changePassword:Int()
        Try
            Local anyType:Object = New AuthenticationRequestHelperFactory.jinit_AuthenticationRequestHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("changePassword", Null)
            Local result:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return result.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "changePassword()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method newPassword:Int()
        Try
            Local anyType:Object = New AuthenticationRequestHelperFactory.jinit_AuthenticationRequestHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("newPassword", Null)
            Local result:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return result.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "newPassword()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method invalidateSession:Int()
        Try
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("invalidateSession", Null)
            Local resultInteger:JInteger = JInteger(method__l.invoke(anyType, Null))
            Return resultInteger.intValue()
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local method__l:Method_ = helperClass.getMethod("isSessionOld", Null)
            Local resultBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return resultBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isSessionOld()", e)
            End If
            Return False
        End Try
        Return False
    End Method
    

    Method isRoleValid:Int()
        Try
            Local anyType:Object = New AuthenticationRequestHelperFactory.jinit_AuthenticationRequestHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local methodParams:String[] = [String(JR.className(Self.userName_AuthenticationTag)), String(JR.className(Self.password_AuthenticationTag)), String(JR.className(Self.roles_AuthenticationTag))]
            Local method__l:Method_ = addressHelperClass.getMethod("isRoleValid", methodParams)
            Local methodArgs:Object[] = [Object(Self.userName_AuthenticationTag), Object(Self.password_AuthenticationTag), Object(Self.roles_AuthenticationTag)]
            Local resultBoolean:JBoolean = JBoolean(method__l.invoke(anyType, methodArgs))
            Return resultBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("validRole", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("invalidRole", Null)
            Local result:String = String(method__l.invoke(anyType, Null))
            Return result
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local methodParams:String[] = [String(JR.className(Self.roles_AuthenticationTag))]
            Local method__l:Method_ = addressHelperClass.getMethod("isAuthenticationSessionValid", methodParams)
            Local methodArgs:Object[] = [Object(Self.roles_AuthenticationTag)]
            Local resultBoolean:JBoolean = JBoolean(method__l.invoke(anyType, methodArgs))
            Return resultBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local helperClass:String = JR.className(anyType)
            Local methodParams:String[] = [String(JR.className(Self.userName_AuthenticationTag)), String(JR.className(Self.password_AuthenticationTag))]
            Local method__l:Method_ = helperClass.getMethod("processIfNewLogin", methodParams)
            Local methodArgs:Object[] = [Object(Self.userName_AuthenticationTag), Object(Self.password_AuthenticationTag)]
            Local resultBoolean:JBoolean = JBoolean(method__l.invoke(anyType, methodArgs))
            Return resultBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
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
            Local anyType:Object = New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(Self.propertiesHashMap_AuthenticationTag, Self.pageContext)
            Local addressHelperClass:String = JR.className(anyType)
            Local method__l:Method_ = addressHelperClass.getMethod("processInvalidation", Null)
            Local resultBoolean:JBoolean = JBoolean(method__l.invoke(anyType, Null))
            Return resultBoolean.booleanValue()
        Catch e:LicensingException
            Throw e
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
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Local request:HttpServletRequest = HttpServletRequest(Self.pageContext.getRequest())
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append(" Request URI: ")
                stringBuffer.append(request.getRequestURI())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.tagStrings_t.DO_START_TAG)
            End If
            If Self.command_AuthenticationTag <> Null Then
                Self.propertiesHashMap_AuthenticationTag = StdUtil_S.getInstance().createHashMap()
                If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().NEWPASSWORD) = 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Self.logUtil_t.putF("New Password", Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    If (Not Self.newPassword()) Then
                        Self.pageContext.getOut().print("New Password Request Failed.<p/>")
                        Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                    Else
                        Self.pageContext.getOut().print("New Password Was Sent.<p/>")
                        Return CustomTagSupport_S.jc().SKIP_BODY
                    End If
                ElseIf (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().CHANGEPASSWORD) = 0 Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Self.logUtil_t.putF("Change Password", Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    If (Not Self.changePassword()) Then
                        Self.pageContext.getOut().print("Password Change Attempt Failed.<p/>")
                        Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                    Else
                        Self.pageContext.getOut().print("Password Changed Successfully.<p/>")
                        Return CustomTagSupport_S.jc().SKIP_BODY
                    End If
                ElseIf (Self.command_AuthenticationTag).Compare(WeblisketSessionData_S.jc().INVALIDATESESSION) = 0 Then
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
                            If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return TagSupport_S.jc().SKIP_BODY
                            Else
                                Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        Else
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Preparing session for invalidation", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return TagSupport_S.jc().SKIP_BODY
                            Else
                                Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        End If
                    End If
                    If ((((Self.userName_AuthenticationTag = Null) Or ((Self.userName_AuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) = 0)) And ((Self.password_AuthenticationTag = Null) Or ((Self.password_AuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) = 0))) And (Self.roles_AuthenticationTag <> Null)) And Self.isAuthenticationSessionValid() Then
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Authenticated session is valid", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                            Return TagSupport_S.jc().EVAL_BODY_INCLUDE
                        Else
                            Return TagSupport_S.jc().SKIP_BODY
                        End If
                    End If
                    If ((Self.userName_AuthenticationTag <> Null) And (Self.password_AuthenticationTag <> Null)) And Self.processIfNewLogin() Then
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Processing new login.", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If Self.isRoleValid() Then
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Role is valid - Processing new login", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            Self.pageContext.getOut().print(Self.validRole())
                            If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                            Else
                                Return CustomTagSupport_S.jc().SKIP_BODY
                            End If
                        Else
                            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                                Self.logUtil_t.putF("Role is not valid - Processing new login", Self, Self.tagStrings_t.DO_START_TAG)
                            End If
                            Self.pageContext.getOut().print(Self.invalidRole())
                            If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
                                Return CustomTagSupport_S.jc().SKIP_BODY
                            Else
                                Return CustomTagSupport_S.jc().EVAL_BODY_INCLUDE
                            End If
                        End If
                    Else
                        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                            Self.logUtil_t.putF("Invalid Login", Self, Self.tagStrings_t.DO_START_TAG)
                        End If
                        If (((Self.userName_AuthenticationTag <> Null) And ((Self.userName_AuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) <> 0)) And (Self.password_AuthenticationTag <> Null)) And ((Self.password_AuthenticationTag).Compare(stringUtil_l.EMPTY_STRING) <> 0) Then
                            Self.pageContext.getOut().print("Sorry your username and/or password is invalid.<p/>")
                        End If
                    End If
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                        Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append("Major authentication error - userName: ").append(Self.userName_AuthenticationTag).append(" Password: ").append(Self.password_AuthenticationTag).append(" Command: ").append(Self.command_AuthenticationTag).toString(), Self, Self.tagStrings_t.DO_START_TAG)
                    End If
                    If (Self.command_AuthenticationTag).Compare(GLOBALS2_S.jc().PROCESSBODYIFAUTHENTICATED) = 0 Then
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

Type AuthenticationTag_S
    Global jinst:AuthenticationTag_S

    Function jc:AuthenticationTag_S()
        If jinst = Null Then
            jinst = New AuthenticationTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

