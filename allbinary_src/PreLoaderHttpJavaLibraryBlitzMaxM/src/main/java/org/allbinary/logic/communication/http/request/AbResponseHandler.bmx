' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses LogUtil LogConfigTypes LogConfigTypeFactory FREEBLISKET_PATH_GLOBALS JspTagException Exception PageContext ServletException HttpServletRequest HttpServletResponse RequestDispatcher

Type AbResponseHandler Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbResponseHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AbResponseHandler:AbResponseHandler()
        Self.jfields_AbResponseHandler()
        Return Self
    End Method
End Type

Type AbResponseHandler_S
    Global jinst:AbResponseHandler_S

    Function jc:AbResponseHandler_S()
        If jinst = Null Then
            jinst = New AbResponseHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function sendJspTagRedirect(pageContext_l:PageContext, e:Exception)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                logUtil_l.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            End If
            AbResponseHandler_S.sendRedirect(pageContext_l, FREEBLISKET_PATH_GLOBALS_S.getInstance().ERRORPAGE)
        Catch e2:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                logUtil_l.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            End If
            Throw New JspTagException.jinit_JspTagException()
        End Try
    End Function
    

    Function sendServletRedirect(pageContext_l:PageContext, e:Exception)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                logUtil_l.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e)
            End If
            AbResponseHandler_S.sendRedirect(pageContext_l, FREEBLISKET_PATH_GLOBALS_S.getInstance().ERRORPAGE)
        Catch e2:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                logUtil_l.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e)
            End If
            Throw New ServletException.jinit_ServletException()
        End Try
    End Function
    

    Function sendJspTagLicensingRedirect(pageContext_l:PageContext, e:Exception)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                logUtil_l.put("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e)
            End If
            AbResponseHandler_S.sendRedirect(pageContext_l, FREEBLISKET_PATH_GLOBALS_S.getInstance().LICENSEERRORPAGE)
        Catch e2:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                logUtil_l.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e)
            End If
            Throw New JspTagException.jinit_JspTagException()
        End Try
    End Function
    

    Function sendServletLicensingRedirect(pageContext_l:PageContext, e:Exception)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAGERROR) Then
                logUtil_l.put("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e)
            End If
            AbResponseHandler_S.sendRedirect(pageContext_l, FREEBLISKET_PATH_GLOBALS_S.getInstance().LICENSEERRORPAGE)
        Catch e2:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().LICENSINGERROR) Then
                logUtil_l.put("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e)
            End If
            Throw New ServletException.jinit_ServletException()
        End Try
    End Function
    

    Function sendRedirect(pageContext_l:PageContext, page:String)
        Local request:HttpServletRequest = HttpServletRequest(pageContext_l.getRequest())
        Local response:HttpServletResponse = HttpServletResponse(pageContext_l.getResponse())
        Local requestDispatcher_l:RequestDispatcher = request.getRequestDispatcher(page)
        If response.isCommitted() Then
            response.sendRedirect(page)
        Else
            Try
                requestDispatcher_l.forward(request, response)
            Catch e:Exception
                pageContext_l.getOut().print("Error: " + page)
            End Try
        End If
    End Function
End Type

