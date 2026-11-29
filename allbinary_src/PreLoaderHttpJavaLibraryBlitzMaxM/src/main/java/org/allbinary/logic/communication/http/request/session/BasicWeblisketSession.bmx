' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request.session
' juses HttpSession PageContext HttpServletRequest BasicUserRoleData BasicUserRole UserData PaymentGatewayData WeblisketSessionData BooleanFactory JInteger StoreFrontData GLOBALS2

Type BasicWeblisketSession Extends JObject
    Field session_BasicWeblisketSession:HttpSession
    Field pageContext_BasicWeblisketSession_t:PageContext
    

    Method jinit_BasicWeblisketSession:BasicWeblisketSession(pageContext_l:PageContext)
        Self.pageContext_BasicWeblisketSession_t = pageContext_l
        Local request:HttpServletRequest = HttpServletRequest(pageContext_l.getRequest())
        Self.session_BasicWeblisketSession = request.getSession(True)
        Return Self
    End Method
    

    Method setRole(aRole:BasicUserRole)
        Self.session_BasicWeblisketSession.setAttribute(BasicUserRoleData_S.jc().NAME.toString(), aRole)
    End Method
    

    Method getRole:BasicUserRole()
        Return BasicUserRole(Self.session_BasicWeblisketSession.getAttribute(BasicUserRoleData_S.jc().NAME.toString()))
    End Method
    

    Method setPassword(password:String)
        Self.session_BasicWeblisketSession.setAttribute(UserData_S.jc().PASSWORD, password)
    End Method
    

    Method setUserName(userName:String)
        Self.session_BasicWeblisketSession.setAttribute(UserData_S.jc().USERNAME, userName)
    End Method
    

    Method setPaymentMethod(value:String)
        Self.session_BasicWeblisketSession.setAttribute(PaymentGatewayData_S.jc().NAME.toString(), value)
    End Method
    

    Method setAuthenticated()
        Self.session_BasicWeblisketSession.setAttribute(WeblisketSessionData_S.jc().AUTHENTICATED, BooleanFactory_S.getInstance().TRUE_STRING)
    End Method
    

    Method setAttempts(value:JInteger)
        Self.session_BasicWeblisketSession.setAttribute(WeblisketSessionData_S.jc().ATTEMPTS, value)
    End Method
    

    Method setTimeout(value:String)
        Self.session_BasicWeblisketSession.setAttribute(WeblisketSessionData_S.jc().TIMEOUT, value)
    End Method
    

    Method setStoreName(value:String)
        Self.session_BasicWeblisketSession.setAttribute(StoreFrontData_S.getInstance().NAME, value)
    End Method
    

    Method getWebAppPath:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(GLOBALS2_S.jc().WEBAPPPATH))
    End Method
    

    Method getUserName:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(UserData_S.jc().USERNAME))
    End Method
    

    Method getPassword:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(UserData_S.jc().PASSWORD))
    End Method
    

    Method getPaymentMethod:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(PaymentGatewayData_S.jc().NAME.toString()))
    End Method
    

    Method getAuthentication:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(WeblisketSessionData_S.jc().AUTHENTICATED))
    End Method
    

    Method getAttempts:JInteger()
        Return JInteger(Self.session_BasicWeblisketSession.getAttribute(WeblisketSessionData_S.jc().ATTEMPTS))
    End Method
    

    Method getTimeout:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(WeblisketSessionData_S.jc().TIMEOUT))
    End Method
    

    Method getStoreName:String()
        Return String(Self.session_BasicWeblisketSession.getAttribute(StoreFrontData_S.getInstance().NAME))
    End Method
    

    Method setAuthenticated(value:Int)
        Self.session_BasicWeblisketSession.setAttribute(WeblisketSessionData_S.jc().AUTHENTICATED, BooleanFactory_S.getInstance().FALSE_STRING)
    End Method
    

    Method clear()
        Self.session_BasicWeblisketSession.removeAttribute(WeblisketSessionData_S.jc().AUTHENTICATED)
        Self.session_BasicWeblisketSession.removeAttribute(WeblisketSessionData_S.jc().TIMEOUT)
        Self.session_BasicWeblisketSession.removeAttribute(BasicUserRoleData_S.jc().NAME.toString())
        Self.session_BasicWeblisketSession.removeAttribute(UserData_S.jc().USERNAME)
    End Method
    

    Method getCreationTime:Long()
        Return Self.session_BasicWeblisketSession.getCreationTime()
    End Method
    

    Method getLastAccessedTime:Long()
        Local lastAccessedTime:Long = Self.session_BasicWeblisketSession.getLastAccessedTime()
        Return lastAccessedTime
    End Method
End Type

Type BasicWeblisketSession_S
    Global jinst:BasicWeblisketSession_S

    Function jc:BasicWeblisketSession_S()
        If jinst = Null Then
            jinst = New BasicWeblisketSession_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

