' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request.session
' juses WeblisketSessionInterface HttpSession HttpServletRequest HashMap PageContext StoreFrontData UserData PaymentGatewayData WeblisketSessionData BooleanFactory UserRoleData UserRole JInteger GLOBALS2 UserRoleB Exception StoreFrontFactory StoreFrontInterface StringValidationUtil OrderInterface Order Basket

Type WeblisketSession Extends JObject Implements WeblisketSessionInterface
    Field session_WeblisketSession:HttpSession
    

    Method jinit_WeblisketSession:WeblisketSession(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_WeblisketSession(hashMap_l, HttpServletRequest(pageContext_l.getRequest()))
        Return Self
    End Method
    

    Method jinit_WeblisketSession:WeblisketSession(hashMap_l:HashMap, httpServletRequest_l:HttpServletRequest)
        Local propertiesHashMap:HashMap = hashMap_l
        Local request:HttpServletRequest = httpServletRequest_l
        Self.session_WeblisketSession = request.getSession(True)
        If Self.getStoreName() = Null Then
            Self.setStoreName(String(propertiesHashMap.get(StoreFrontData_S.getInstance().NAME)))
        End If
        Return Self
    End Method
    

    Method getId:String()
        Return Self.session_WeblisketSession.getId()
    End Method
    

    Method setPassword(password:String)
        Self.session_WeblisketSession.setAttribute(UserData_S.jc().PASSWORD, password)
    End Method
    

    Method setUserName(userName:String)
        Self.session_WeblisketSession.setAttribute(UserData_S.jc().USERNAME, userName)
    End Method
    

    Method setPaymentMethod(value:String)
        Self.session_WeblisketSession.setAttribute(PaymentGatewayData_S.jc().NAME.toString(), value)
    End Method
    

    Method setAuthenticated()
        Self.session_WeblisketSession.setAttribute(WeblisketSessionData_S.jc().AUTHENTICATED, BooleanFactory_S.getInstance().TRUE_STRING)
    End Method
    

    Method setRole(aRole:UserRole)
        Self.session_WeblisketSession.setAttribute(UserRoleData_S.jc().NAME.toString(), aRole)
    End Method
    

    Method setAttempts(value:JInteger)
        Self.session_WeblisketSession.setAttribute(WeblisketSessionData_S.jc().ATTEMPTS, value)
    End Method
    

    Method setTimeout(value:String)
        Self.session_WeblisketSession.setAttribute(WeblisketSessionData_S.jc().TIMEOUT, value)
    End Method
    

    Method setStoreName(value:String)
        Self.session_WeblisketSession.setAttribute(StoreFrontData_S.getInstance().NAME, value)
    End Method
    

    Method getWebAppPath:String()
        Return String(Self.session_WeblisketSession.getAttribute(GLOBALS2_S.jc().WEBAPPPATH))
    End Method
    

    Method getUserName:String()
        Return String(Self.session_WeblisketSession.getAttribute(UserData_S.jc().USERNAME))
    End Method
    

    Method getPassword:String()
        Return String(Self.session_WeblisketSession.getAttribute(UserData_S.jc().PASSWORD))
    End Method
    

    Method getPaymentMethod:String()
        Return String(Self.session_WeblisketSession.getAttribute(PaymentGatewayData_S.jc().NAME.toString()))
    End Method
    

    Method getAuthentication:String()
        Return String(Self.session_WeblisketSession.getAttribute(WeblisketSessionData_S.jc().AUTHENTICATED))
    End Method
    

    Method getAttempts:JInteger()
        Return JInteger(Self.session_WeblisketSession.getAttribute(WeblisketSessionData_S.jc().ATTEMPTS))
    End Method
    

    Method getTimeout:String()
        Return String(Self.session_WeblisketSession.getAttribute(WeblisketSessionData_S.jc().TIMEOUT))
    End Method
    

    Method getStoreName:String()
        Return String(Self.session_WeblisketSession.getAttribute(StoreFrontData_S.getInstance().NAME))
    End Method
    

    Method getRole:UserRole()
        Local userRole_l:UserRole = UserRole(Self.session_WeblisketSession.getAttribute(UserRoleData_S.jc().NAME.toString()))
        If userRole_l <> Null Then
            Return UserRoleB_S.getRole(userRole_l.getBasicUserRole().getRole())
        Else
            Return Null
        End If
        Return Null
    End Method
    

    Method getOrder:OrderInterface()
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getStoreName())
        Local basketName:String = storeFrontInterface_l.getBasketName()
        If (Not StringValidationUtil_S.getInstance().isEmpty(basketName)) Then
            Local orderInterface_l:OrderInterface = OrderInterface(Self.session_WeblisketSession.getAttribute(basketName))
            If orderInterface_l = Null Then
                orderInterface_l = OrderInterface(New Order.jinit_Order(New Basket.jinit_Basket()))
            End If
            Self.session_WeblisketSession.setAttribute(basketName, orderInterface_l)
            Return orderInterface_l
        Else
            Throw New Exception.jinit_Exception("Basket Name Not Found")
        End If
        Return Null
    End Method
    

    Method setAuthenticated(value:Int)
        Self.session_WeblisketSession.setAttribute(WeblisketSessionData_S.jc().AUTHENTICATED, BooleanFactory_S.getInstance().FALSE_STRING)
    End Method
    

    Method clear()
        Self.session_WeblisketSession.removeAttribute(WeblisketSessionData_S.jc().AUTHENTICATED)
        Self.session_WeblisketSession.removeAttribute(WeblisketSessionData_S.jc().TIMEOUT)
        Self.session_WeblisketSession.removeAttribute(UserRoleData_S.jc().NAME.toString())
        Self.session_WeblisketSession.removeAttribute(UserData_S.jc().USERNAME)
    End Method
    

    Method getCreationTime:Long()
        Return Self.session_WeblisketSession.getCreationTime()
    End Method
    

    Method getLastAccessedTime:Long()
        Return Self.session_WeblisketSession.getLastAccessedTime()
    End Method
    

    Method removeBasket()
        Local storeFrontInterface_l:StoreFrontInterface = StoreFrontFactory_S.getInstance(Self.getStoreName())
        Local basketName:String = storeFrontInterface_l.getBasketName()
        If (Not StringValidationUtil_S.getInstance().isEmpty(basketName)) Then
            Self.session_WeblisketSession.removeAttribute(basketName)
        End If
    End Method
End Type

Type WeblisketSession_S
    Global jinst:WeblisketSession_S

    Function jc:WeblisketSession_S()
        If jinst = Null Then
            jinst = New WeblisketSession_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

