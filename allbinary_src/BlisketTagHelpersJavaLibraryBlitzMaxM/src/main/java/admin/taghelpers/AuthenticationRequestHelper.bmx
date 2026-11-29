' Generated Code Do Not Modify
' package admin.taghelpers
' juses TagHelper LogUtil ServiceClientInformationInterfaceFactory AbeClientInformationInterface WeblisketSession HttpServletRequest HashMap PageContext Exception WeblisketSessionData UserData LogConfigTypes LogConfigTypeFactory UserEntityFactory UserEntityInterface UserInterface JBoolean NewPasswordEmail Password GLOBALS2 BasicUserRole WeblisketSessionInterface StringMaker BasicArrayList

Type AuthenticationRequestHelper Extends TagHelper
    Field logUtil_t:LogUtil
    Field abeClientInformation_AuthenticationRequestHelper:AbeClientInformationInterface
    Field weblisketSession_AuthenticationRequestHelper_t:WeblisketSession
    Field request_AuthenticationRequestHelper:HttpServletRequest

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.abeClientInformation_AuthenticationRequestHelper = ServiceClientInformationInterfaceFactory_S.getInstance()
    End Method
    

    Method jinit_AuthenticationRequestHelper:AuthenticationRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_TagHelper()
        Self.jfields_AuthenticationRequestHelper()
        Self.weblisketSession_AuthenticationRequestHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, pageContext_l)
        Self.request_AuthenticationRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Return Self
    End Method
    

    Method jinit_AuthenticationRequestHelper:AuthenticationRequestHelper(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Self.jinit_TagHelper()
        Self.jfields_AuthenticationRequestHelper()
        Self.weblisketSession_AuthenticationRequestHelper_t = New WeblisketSession.jinit_WeblisketSession(hashMap_l, httpServletRequest_l)
        Self.request_AuthenticationRequestHelper = httpServletRequest_l
        Return Self
    End Method
    

    Method generateNewPassword:String()
        If (Self.weblisketSession_AuthenticationRequestHelper_t <> Null) And (Self.weblisketSession_AuthenticationRequestHelper_t.getId() <> Null) Then
            Local startIndex:Int = (Self.weblisketSession_AuthenticationRequestHelper_t.getId()).Length
            If startIndex >= 8 Then
                Return (Self.weblisketSession_AuthenticationRequestHelper_t.getId())[startIndex - 8..]
            Else
                Throw New Exception.jinit_Exception("Error Generating New Password")
            End If
        Else
            Throw New Exception.jinit_Exception("No Session Available For Generating New Password")
        End If
        Return ""
    End Method
    

    Method newPassword:JBoolean()
        Try
            Local userName:String = Self.request_AuthenticationRequestHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
            Local email:String = Self.request_AuthenticationRequestHelper.getParameter(UserData_S.jc().MAINEMAIL)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Generating New Password For: " + userName, Self, "newPassword()")
            End If
            Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
            Local userInterface_l:UserInterface = userEntityInterface_l.getUser(userName)
            If (userInterface_l.getMainEmail()).Compare(email) <> 0 Then
                If (userInterface_l.getSecondaryEmail() <> Null) And ((userInterface_l.getSecondaryEmail()).Compare(email) <> 0) Then
                    If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                        Self.logUtil_t.putF("Requested Email Is Not In User Profile", Self, "newPassword()")
                    End If
                    Return JBoolean_S.jc().FALSE_
                End If
            End If
            Local newPassword:String = Self.generateNewPassword()
            userInterface_l.setPassword(newPassword)
            Local newPasswordHashMap:HashMap = userInterface_l.toPasswordHashMap()
            UserEntityFactory_S.getInstance().update(userName, newPasswordHashMap)
            New NewPasswordEmail.jinit_NewPasswordEmail(Self.abeClientInformation_AuthenticationRequestHelper, userInterface_l, newPassword).process()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Generated New Password For: " + userName, Self, "newPassword()")
            End If
            Return JBoolean_S.jc().TRUE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "newPassword()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method changePassword:JBoolean()
        Try
            Local userName:String = Self.request_AuthenticationRequestHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
            Local passwordString:String = Self.request_AuthenticationRequestHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEPASSWORD)
            Local newPassword:String = Self.request_AuthenticationRequestHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLENEWPASSWORD)
            Local newReenteredPassword:String = Self.request_AuthenticationRequestHelper.getParameter(WeblisketSessionData_S.jc().REMOVABLEREENTERNEWPASSWORD)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Changing Password For User: " + userName, Self, "changePassword()")
            End If
            Local password_l:Password = New Password.jinit_Password(newPassword)
            If (Not password_l.isValid().booleanValue()) Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF("New Password Is Not Valid", Self, "changePassword()")
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            If (newPassword).Compare(newReenteredPassword) <> 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF("New Password Fields Do Not Match", Self, "changePassword()")
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local sessionPassword:String = Self.weblisketSession_AuthenticationRequestHelper_t.getPassword()
            Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
            Local userInterface_l:UserInterface = userEntityInterface_l.getUser(userName)
            Local login:String = userEntityInterface_l.login(userName, passwordString)
            If (login).Compare(GLOBALS2_S.jc().LOGINSUCCESS) = 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF("Authentication Successful", Self, "changePassword()")
                End If
                Local newPasswordHashMap:HashMap = password_l.toHashMap("")
                UserEntityFactory_S.getInstance().update(userName, newPasswordHashMap)
                New NewPasswordEmail.jinit_NewPasswordEmail(Self.abeClientInformation_AuthenticationRequestHelper, userInterface_l, newPassword).process()
                Return JBoolean_S.jc().TRUE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF("Authentication Failed", Self, "changePassword()")
            End If
            Return JBoolean_S.jc().FALSE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put("Authentication Failed", Self, "changePassword()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method isRoleValid:JBoolean(userName:String, password_l:String, roles:BasicArrayList)
        Try
            Local userEntityInterface_l:UserEntityInterface = UserEntityFactory_S.getInstance()
            Local userInterface_l:UserInterface = userEntityInterface_l.getUser(userName)
            If userInterface_l.getRole() = Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                    Self.logUtil_t.putF((("Role is null: " + JR.str(userInterface_l.getRole())) + " Valid Roles: ") + roles.toString(), Self, "isRoleValid()")
                End If
                Return JBoolean_S.jc().FALSE_
            End If
            Local basicUserRoleArray:Object[] = roles.toArray()
            Local size:Int = basicUserRoleArray.Length
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                Local nextRole:BasicUserRole = BasicUserRole(basicUserRoleArray[index])
                If userInterface_l.getRole().getBasicUserRole().equals(nextRole) Then
                    userInterface_l.validateSession(WeblisketSessionInterface(Self.weblisketSession_AuthenticationRequestHelper_t))
                    Self.request_AuthenticationRequestHelper.removeAttribute(WeblisketSessionData_S.jc().REMOVABLEUSERNAME)
                    Self.request_AuthenticationRequestHelper.removeAttribute(WeblisketSessionData_S.jc().REMOVABLEPASSWORD)
                    Return JBoolean_S.jc().TRUE_
                End If
                    index :+ 1
                Wend
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Role is not valid: ")
                stringBuffer.append(userInterface_l.getRole().toString())
                stringBuffer.append(" Valid Roles: ")
                stringBuffer.append(roles.toString())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "isRoleValid()")
            End If
            Return JBoolean_S.jc().FALSE_
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "isRoleValid()", e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
End Type

Type AuthenticationRequestHelper_S
    Global jinst:AuthenticationRequestHelper_S

    Function jc:AuthenticationRequestHelper_S()
        If jinst = Null Then
            jinst = New AuthenticationRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

