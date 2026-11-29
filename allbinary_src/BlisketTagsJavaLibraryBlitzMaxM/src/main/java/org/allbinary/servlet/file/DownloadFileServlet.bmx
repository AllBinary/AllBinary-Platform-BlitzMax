' Generated Code Do Not Modify
' package org.allbinary.servlet.file
' juses HttpServlet LogUtil CommonStrings InputStream StreamUtil BlisketServletUtil HttpServletResponse StringUtil AbFile URLGLOBALS StdUtil HashMap AuthenticationHelperFactory AuthenticationHelper AuthenticationHelperUtil CloudStreamUtil StringMaker CommonSeps LogConfigTypes LogConfigTypeFactory Exception HttpServletRequest ServletException IOException

Type DownloadFileServlet Extends HttpServlet
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field DOWNLOAD_DownloadFileServlet:String
    Field DEFAULT_BUFFER_SIZE_DownloadFileServlet:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DownloadFileServlet()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
        Self.DOWNLOAD_DownloadFileServlet = "download"
        Self.DEFAULT_BUFFER_SIZE_DownloadFileServlet = 16384
    End Method

    Method jinit_DownloadFileServlet:DownloadFileServlet()
        Self.jinit_HttpServlet()
        Self.jfields_DownloadFileServlet()
        Return Self
    End Method
    

    Method processRequest(request:HttpServletRequest, response:HttpServletResponse)
        Local inputStream_l:InputStream = Null
        Try
            BlisketServletUtil_S.getInstance().init(request)
            Local requestPath:String = request.getRequestURI()
            If requestPath = Null Then
                response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
                Return
            End If
            Local beginIndex:Int = JR.indexOf(requestPath, Self.DOWNLOAD_DownloadFileServlet)
            Local filePath:String = StringUtil_S.getInstance().EMPTY_STRING
            If beginIndex >= 0 Then
                filePath = (requestPath)[beginIndex + (Self.DOWNLOAD_DownloadFileServlet).Length..]
            Else
                response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
            End If
            Local file:AbFile = AbFile_S.createAbFile(URLGLOBALS_S.getWebappPath() + filePath)
            If (Not file.exists()) Then
                response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
                Return
            End If
            Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
            Local authenticationHelper_l:AuthenticationHelper = AuthenticationHelper(New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(hashMap_l, request))
            If authenticationHelper_l.isAuthenticated() Then
                If AuthenticationHelperUtil_S.getInstance().isAuthorized(authenticationHelper_l, filePath) Then
                    inputStream_l = CloudStreamUtil_S.getInstance().getFile(file)
                    Local contentType:String = Self.getServletContext().getMimeType(file.getName())
                    If contentType = Null Then
                        contentType = "application/octet-stream"
                    End If
                    response.reset()
                    response.setBufferSize(Self.DEFAULT_BUFFER_SIZE_DownloadFileServlet)
                    response.setContentType(contentType)
                    response.setHeader("Content-Length", String(file.length()))
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("attachment; filename=~q")
                    stringBuffer.append(file.getName())
                    stringBuffer.append(CommonSeps_S.getInstance().QUOTE)
                    response.setHeader("Content-Disposition", stringBuffer.toString())
                    StreamUtil_S.getInstance().get(inputStream_l, response.getOutputStream(), New Int[16348])
                Else
                    response.sendError(HttpServletResponse_S.jc().SC_UNAUTHORIZED, "You are not Authorized")
                End If
            Else
                response.sendError(HttpServletResponse_S.jc().SC_UNAUTHORIZED, "Please Login")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processRequest()", e)
            End If
            response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
        Finally
            StreamUtil_S.getInstance().close(response.getOutputStream())
            If (Not StreamUtil_S.getInstance().close(inputStream_l)) Then
            End If
        End Try
    End Method
    

    Method doGet(request:HttpServletRequest, response:HttpServletResponse)
        Self.processRequest(request, response)
    End Method
    

    Method doPost(request:HttpServletRequest, response:HttpServletResponse)
        Self.processRequest(request, response)
    End Method
    

    Method getServletInfo:String()
        Return "Serves Up Cloud Files"
    End Method
End Type

Type DownloadFileServlet_S
    Global jinst:DownloadFileServlet_S

    Function jc:DownloadFileServlet_S()
        If jinst = Null Then
            jinst = New DownloadFileServlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

