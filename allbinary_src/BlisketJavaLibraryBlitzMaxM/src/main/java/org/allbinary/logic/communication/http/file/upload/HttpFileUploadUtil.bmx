' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses LogUtil FileItem Exception ClassUtil CommonSeps StringMaker LogConfigTypes LogConfigTypeFactory FileItemStream

Type HttpFileUploadUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HttpFileUploadUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HttpFileUploadUtil:HttpFileUploadUtil()
        Self.jfields_HttpFileUploadUtil()
        Return Self
    End Method
    

    Method isValid:Int(anyType:Object)
        If (anyType <> Null) And (Not ((String(anyType) <> Null))) Then
            If (FileItem(anyType) <> Null) Then
                Return True
            Else
                Throw New Exception.jinit_Exception("Object Not Instance Of FileItem but is: " + ClassUtil_S.viewAll(anyType, CommonSeps_S.getInstance().NEW_LINE))
            End If
        End If
        Return False
    End Method
End Type

Type HttpFileUploadUtil_S
    Global jinst:HttpFileUploadUtil_S
    Field instance:HttpFileUploadUtil

    Function jc:HttpFileUploadUtil_S()
        If jinst = Null Then
            jinst = New HttpFileUploadUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New HttpFileUploadUtil.jinit_HttpFileUploadUtil()
    End Method
    

    Function getInstance:HttpFileUploadUtil()
        Return HttpFileUploadUtil_S.jc().instance
    End Function
    

    Function log(fileItem_l:FileItemStream)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append("FileItem Log:")
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Content Type:")
        stringBuffer.append(fileItem_l.getContentType())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Field Name:")
        stringBuffer.append(fileItem_l.getFieldName())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Name:")
        stringBuffer.append(fileItem_l.getName())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Size:")
        stringBuffer.append(" Not Calculated Yet")
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTP) Then
            logUtil_l.putF(stringBuffer.toString(), HttpFileUploadUtil_S.getInstance(), "log()")
        End If
    End Function
    

    Function log(fileItem_l:FileItem)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        Local commonSeps_l:CommonSeps = CommonSeps_S.getInstance()
        stringBuffer.append("FileItem Log:")
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Content Type:")
        stringBuffer.append(fileItem_l.getContentType())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Field Name:")
        stringBuffer.append(fileItem_l.getFieldName())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Name:")
        stringBuffer.append(fileItem_l.getName())
        stringBuffer.append(commonSeps_l.NEW_LINE)
        stringBuffer.append("Size:")
        stringBuffer.appendlong(Long(fileItem_l.getSize()))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPREQUEST) Then
            logUtil_l.putF(stringBuffer.toString(), HttpFileUploadUtil_S.getInstance(), "log()")
        End If
    End Function
End Type

