' Generated Code Do Not Modify
' package org.allbinary.logic.io
' juses LogUtil AbFileInputStream InputStream LogConfigTypes LogConfigTypeFactory AbFile Exception AbFileLocalInputStream

Type CloudStreamUtil Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CloudStreamUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method

    Method jinit_CloudStreamUtil:CloudStreamUtil()
        Self.jfields_CloudStreamUtil()
        Return Self
    End Method
    

    Method getFile:InputStream(file:AbFile)
        Local inputStream_l:InputStream = AbFileInputStream_S.createFromAbFile(file)
        Local available:Int = inputStream_l.available()
        If available > 0 Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Cloud File Bytes: " + String(available), Self, "processRequest()")
            End If
        End If
        Return inputStream_l
    End Method
    

    Method getFileAnyWhere:InputStream(file:AbFile)
        Local inputStream_l:InputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file)
        Local available:Int = inputStream_l.available()
        If available > 0 Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Local File Bytes: " + String(available), Self, "processRequest()")
            End If
        Else
            inputStream_l = AbFileInputStream_S.createFromAbFile(file)
            available = inputStream_l.available()
            If available > 0 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                    Self.logUtil_t.putF("Cloud File Bytes: " + String(available), Self, "processRequest()")
                End If
            End If
        End If
        Return inputStream_l
    End Method
    

    Method getFileLocal:InputStream(file:AbFile)
        Local inputStream_l:InputStream = New AbFileLocalInputStream.jinit_AbFileLocalInputStream(file)
        Local available:Int = inputStream_l.available()
        If available > 0 Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Local File Bytes: " + String(available), Self, "processRequest()")
            End If
        End If
        Return inputStream_l
    End Method
End Type

Type CloudStreamUtil_S
    Global jinst:CloudStreamUtil_S
    Field instance:CloudStreamUtil

    Function jc:CloudStreamUtil_S()
        If jinst = Null Then
            jinst = New CloudStreamUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CloudStreamUtil.jinit_CloudStreamUtil()
    End Method
    

    Function getInstance:CloudStreamUtil()
        Return CloudStreamUtil_S.jc().instance
    End Function
End Type

