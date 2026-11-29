' Generated Code Do Not Modify
' package servlet.request
' juses HttpServlet LogUtil ServletConfig ServletException PrintWriter RequestWorkFlowFactory ServletRequest ServletResponse WorkFlowInterface LogConfigTypes LogConfigTypeFactory LicensingException Exception HttpServletRequest HttpServletResponse IOException

Type RequestHandler Extends HttpServlet
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_RequestHandler()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_RequestHandler:RequestHandler()
        Self.jinit_HttpServlet()
        Self.jfields_RequestHandler()
        Return Self
    End Method
    

    Method init(config:ServletConfig)
        Super.init(config)
    End Method
    

    Method destroy()
    End Method
    

    Method processRequest(request:HttpServletRequest, response:HttpServletResponse)
        Try
            response.setContentType("text/html")
            Local out:PrintWriter = response.getWriter()
            Local workflowInterface_l:WorkFlowInterface = RequestWorkFlowFactory_S.getInstance(ServletRequest(request), ServletResponse(response), Self.getServletConfig(), Self.getServletContext())
            If workflowInterface_l <> Null Then
                out.print(workflowInterface_l.process())
            End If
            out.flush()
            out.close()
        Catch e:LicensingException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SERVLETERROR) Then
                Self.logUtil_t.put("Servlet LicensingException", Self, "processRequest()", e)
            End If
            response.sendRedirect(Self.abcs.globals.URLGLOBALS.LICENSEERRORPAGE)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SERVLETERROR) Then
                Self.logUtil_t.put("Servlet Exception", Self, "processRequest()", e)
            End If
            response.sendRedirect(Self.abcs.globals.URLGLOBALS.ERRORPAGE)
        End Try
    End Method
    

    Method doGet(request:HttpServletRequest, response:HttpServletResponse)
        Self.processRequest(request, response)
    End Method
    

    Method doPost(request:HttpServletRequest, response:HttpServletResponse)
        Self.processRequest(request, response)
    End Method
    

    Method getServletInfo:String()
        Return "WorkFlow Request Handler"
    End Method
End Type

Type RequestHandler_S
    Global jinst:RequestHandler_S

    Function jc:RequestHandler_S()
        If jinst = Null Then
            jinst = New RequestHandler_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

