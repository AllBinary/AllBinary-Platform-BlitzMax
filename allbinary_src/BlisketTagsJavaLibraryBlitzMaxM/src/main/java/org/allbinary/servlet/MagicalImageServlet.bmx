' Generated Code Do Not Modify
' package org.allbinary.servlet
' juses HttpServlet LogUtil CommonStrings InputStream StreamUtil HttpServletResponse BlisketServletUtil AbFile URLGLOBALS CloudStreamUtil ByteArrayOutputStream LogConfigTypes LogConfigTypeFactory Exception HttpServletRequest ServletException IOException

Type MagicalImageServlet Extends HttpServlet
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MagicalImageServlet()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_MagicalImageServlet:MagicalImageServlet()
        Self.jinit_HttpServlet()
        Self.jfields_MagicalImageServlet()
        Return Self
    End Method
    

    Method processRequest(request:HttpServletRequest, response:HttpServletResponse)
        Local inputStream_l:InputStream = Null
        Try
            BlisketServletUtil_S.getInstance().init(request)
            Local requestURI:String = request.getRequestURI()
            Local file:AbFile = AbFile_S.createAbFile(URLGLOBALS_S.getWebappPath() + requestURI)
            inputStream_l = CloudStreamUtil_S.getInstance().getFileAnyWhere(file)
            Local outputStream:ByteArrayOutputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream(8000)
            Local byteArray:Int[] = StreamUtil_S.getInstance().getByteArray(inputStream_l, outputStream, New Int[16384])
            response.setContentType("image/jpeg;charset=utf-8")
            response.getOutputStream().write(byteArray)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processRequest()", e)
            End If
        Finally
            StreamUtil_S.getInstance().close(response.getOutputStream())
            If (Not StreamUtil_S.getInstance().close(inputStream_l)) Then
                response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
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
        Return "Serves Up Image From Local or Cloud"
    End Method
End Type

Type MagicalImageServlet_S
    Global jinst:MagicalImageServlet_S

    Function jc:MagicalImageServlet_S()
        If jinst = Null Then
            jinst = New MagicalImageServlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

