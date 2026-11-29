' Generated Code Do Not Modify
' package org.allbinary.servlet.file
' juses HttpServlet LogUtil CommonStrings HashMap InputStream StreamUtil BlisketServletUtil MultipartRequestParams FileUploadData HttpServletResponse StdUtil AuthenticationHelperFactory AuthenticationHelper AuthenticationHelperUtil LogConfigTypes LogConfigTypeFactory Exception HttpServletRequest ServletException IOException AbFileOutputStream FileItem HttpRequestUtil AbFile URLGLOBALS StringMaker HttpFileUploadUtil

Type UploadFileServlet Extends HttpServlet
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field requestHashMap:HashMap
    Field fileName_UploadFileServlet:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UploadFileServlet()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method

    Method jinit_UploadFileServlet:UploadFileServlet()
        Self.jinit_HttpServlet()
        Self.jfields_UploadFileServlet()
        Return Self
    End Method
    

    Method processRequest(request:HttpServletRequest, response:HttpServletResponse)
        Local isError:Int = False
        Local inputStream_l:InputStream = Null
        Try
            BlisketServletUtil_S.getInstance().init(request)
            Self.requestHashMap = New MultipartRequestParams.jinit_MultipartRequestParams(request).toHashMap()
            Local filePath:String = String(Self.requestHashMap.get(FileUploadData_S.getInstance().UPLOAD_TO_FILE_PATH))
            If filePath = Null Then
                isError = True
                response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
                Return
            End If
            Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
            Local authenticationHelper_l:AuthenticationHelper = AuthenticationHelper(New AuthenticationHelperFactory.jinit_AuthenticationHelperFactory().getInstance(hashMap_l, request))
            If authenticationHelper_l.isAuthenticated() Then
                If AuthenticationHelperUtil_S.getInstance().isAuthorized(authenticationHelper_l, filePath) Then
                    Self.saveFile(filePath)
                    response.setContentType("text/plain")
                    response.getOutputStream().write(JR.string_getBytes("OK!"))
                Else
                    isError = True
                    response.sendError(HttpServletResponse_S.jc().SC_UNAUTHORIZED, "You are not Authorized")
                End If
            Else
                isError = True
                response.sendError(HttpServletResponse_S.jc().SC_UNAUTHORIZED, "Please Login")
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "processRequest()", e)
            End If
            isError = True
            response.sendError(HttpServletResponse_S.jc().SC_NOT_FOUND)
        Finally
            If (Not isError) Then
                StreamUtil_S.getInstance().close(response.getOutputStream())
            End If
            If (Not StreamUtil_S.getInstance().close(inputStream_l)) Then
            End If
        End Try
    End Method
    

    Method saveFile(filePath:String)
        Local fileOutputStream:AbFileOutputStream = Null
        Try
            Local fileItem_l:FileItem = FileItem(Self.requestHashMap.get(FileUploadData_S.getInstance().FILE_DATA))
            If (fileItem_l <> Null) And (fileItem_l.getSize() > 1) Then
                Self.fileName_UploadFileServlet = HttpRequestUtil_S.getInstance().generateFileName(fileItem_l.getName())
                If (filePath).EndsWith("/") Or (filePath).EndsWith("\") Then
                    filePath = filePath + Self.fileName_UploadFileServlet
                End If
                Local file:AbFile = AbFile_S.createAbFile(URLGLOBALS_S.getWebappPath() + filePath)
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                    stringBuffer.append("Uploaded File: ")
                    stringBuffer.append(Self.fileName_UploadFileServlet)
                    stringBuffer.append(" New File: ")
                    stringBuffer.append(file.getPath())
                    Self.logUtil_t.putF(stringBuffer.toString(), Self, "saveFile()")
                End If
                HttpFileUploadUtil_S.log(fileItem_l)
                Local byteArray:Int[] = fileItem_l.get()
                If file.isFile() Then
                    file.delete_()
                    file.createNewFile()
                End If
                fileOutputStream = AbFileOutputStream_S.createFromAbFile(file)
                fileOutputStream.write(byteArray)
            End If
        Finally
            If fileOutputStream <> Null Then
                fileOutputStream.close()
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
        Return "Upload Cloud Files"
    End Method
End Type

Type UploadFileServlet_S
    Global jinst:UploadFileServlet_S

    Function jc:UploadFileServlet_S()
        If jinst = Null Then
            jinst = New UploadFileServlet_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

