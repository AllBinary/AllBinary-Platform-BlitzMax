' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.request
' juses RequestParams LogUtil HttpServletRequest PageContext StdUtil HashMap AbFileUploadFactory JList LogConfigTypes LogConfigTypeFactory FileItem StringValidationUtil FileUploadBase_InvalidContentTypeException Exception

Type MultipartRequestParams Extends RequestParams
    ' logUtil is the field of RequestParams
    Field special_MultipartRequestParams:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MultipartRequestParams()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.special_MultipartRequestParams = False
    End Method
    

    Method jinit_MultipartRequestParams:MultipartRequestParams(request:HttpServletRequest)
        Self.jinit_RequestParams()
        Self.jfields_MultipartRequestParams()
        Self.processMultipartRequest(request)
        Return Self
    End Method
    

    Method jinit_MultipartRequestParams:MultipartRequestParams(pageContext_l:PageContext)
        Self.jinit_RequestParams()
        Self.jfields_MultipartRequestParams()
        Self.processMultipartRequest(HttpServletRequest(pageContext_l.getRequest()))
        Return Self
    End Method
    

    Method setSpecial()
        Self.special_MultipartRequestParams = True
    End Method
    

    Method processMultipartRequest(request:HttpServletRequest)
        Try
            Local specialRequest:HashMap = StdUtil_S.getInstance().createHashMap()
            Local multipartRequestList:JList = AbFileUploadFactory_S.getInstance().getFileItemStreamList(request)
            If multipartRequestList <> Null Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("FileItem List Size: " + String(multipartRequestList.size()), Self, "processMultipartRequest()")
                End If
                Local fileItemArray:Object[] = multipartRequestList.toArray()
                Local size:Int = fileItemArray.Length
                If 1 Then
                    Local index:Int = 0
                    #jl1
                    While index < size
                    Local fileItem_l:FileItem = FileItem(fileItemArray[index])
                    Local name:String = fileItem_l.getName()
                    If StringValidationUtil_S.getInstance().isEmpty(name) Then
                        specialRequest.put(fileItem_l.getFieldName(), fileItem_l.getString())
                    Else
                        specialRequest.put(fileItem_l.getFieldName(), fileItem_l)
                    End If
                        index :+ 1
                    Wend
                End If
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                    Self.logUtil_t.putF("Special Request Data: " + specialRequest.toString(), Self, "processMultipartRequest()")
                End If
                Self.setSpecial()
                Self.setMap(specialRequest)
            End If
        Catch e:FileUploadBase_InvalidContentTypeException
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
                Self.logUtil_t.putF("Using Normal RequestParams", Self, "processMultipartRequest()")
            End If
            Super.setMap(request.getParameterMap())
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUESTERROR) Then
                Self.logUtil_t.putF("Should Not Occur", Self, "processMultipartRequest()")
            End If
            Super.setMap(request.getParameterMap())
        End Try
    End Method
    

    Method toHashMap:HashMap()
        If Self.special_MultipartRequestParams Then
            Return HashMap(Self.getMap())
        Else
            Return Super.toHashMap()
        End If
        Return Null
    End Method
End Type

Type MultipartRequestParams_S
    Global jinst:MultipartRequestParams_S

    Function jc:MultipartRequestParams_S()
        If jinst = Null Then
            jinst = New MultipartRequestParams_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

