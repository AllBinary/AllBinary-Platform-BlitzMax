' Generated Code Do Not Modify
' package admin.taghelpers
' juses LogUtil LogConfigTypes LogConfigTypeFactory CommonLabels HttpRequestUtil AbPath URLGLOBALS StringUtil HttpFilePermissions BasicArrayList UserRole BasicUserRole AuthenticationHelper Exception

Type AuthenticationHelperUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AuthenticationHelperUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_AuthenticationHelperUtil:AuthenticationHelperUtil()
        Self.jfields_AuthenticationHelperUtil()
        Return Self
    End Method
    

    Method isAuthorized:Int(authenticationHelper_l:AuthenticationHelper, filePath:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
            Self.logUtil_t.putF(CommonLabels_S.getInstance().START + filePath, Self, "isAuthorized()")
        End If
        Local endIndex:Int = HttpRequestUtil_S.getInstance().getLastSeparatorIndex(filePath)
        Local fullPath:AbPath = New AbPath.jinit_AbPath(URLGLOBALS_S.getWebappPath() + (filePath)[0..endIndex], StringUtil_S.getInstance().EMPTY_STRING)
        Local downloadFilePermissions:HttpFilePermissions = New HttpFilePermissions.jinit_HttpFilePermissions(fullPath)
        Local userRoles:BasicArrayList = downloadFilePermissions.getUserRoles()
        Local userRole_l:UserRole = authenticationHelper_l.getRole()
        Local basicUserRole_l:BasicUserRole = userRole_l.getBasicUserRole()
        If userRoles.contains(basicUserRole_l) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Authorized", Self, "isAuthorized()")
            End If
            Return True
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Not Authorized: " + basicUserRole_l.toString(), Self, "isAuthorized()")
            End If
            Return False
        End If
        Return False
    End Method
End Type

Type AuthenticationHelperUtil_S
    Global jinst:AuthenticationHelperUtil_S
    Field instance:AuthenticationHelperUtil

    Function jc:AuthenticationHelperUtil_S()
        If jinst = Null Then
            jinst = New AuthenticationHelperUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AuthenticationHelperUtil.jinit_AuthenticationHelperUtil()
    End Method
    

    Function getInstance:AuthenticationHelperUtil()
        Return AuthenticationHelperUtil_S.jc().instance
    End Function
End Type

