' Generated Code Do Not Modify
' package org.apache.commons.fileupload
' juses LogUtil Exception FileItemStream StreamUtil InputStream ByteArrayOutputStream StringMaker AbFileNativeUtil FileItem AbFile

Type FileItemUtil Extends JObject
    Field logUtil_t:LogUtil
    Field DEFAULT_CHARSET:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileItemUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.DEFAULT_CHARSET = "ISO-8859-1"
    End Method

    Method jinit_FileItemUtil:FileItemUtil()
        Self.jfields_FileItemUtil()
        Return Self
    End Method
    

    Method getString:String(byteArray:Int[])
        Return JR.newString(byteArray, Self.DEFAULT_CHARSET)
    End Method
    

    Method getString:String(fileItem_l:FileItemStream)
        Return JR.newString(Self.getBytes(fileItem_l), Self.DEFAULT_CHARSET)
    End Method
    

    Method getBytes:Int[](fileItem_l:FileItemStream)
        Local streamUtil_l:StreamUtil = StreamUtil_S.getInstance()
        Local inputStream_l:InputStream = Null
        Local outputStream:ByteArrayOutputStream = Null
        Try
            inputStream_l = fileItem_l.openStream()
            outputStream = New ByteArrayOutputStream.jinit_ByteArrayOutputStream()
            If fileItem_l.isFormField() Then
                Self.logUtil_t.putF("FileItemStream FieldName: " + JR.str(fileItem_l.getFieldName()), Self, "write()")
            Else
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Uploaded File FieldName: ")
                stringBuffer.append(fileItem_l.getFieldName())
                stringBuffer.append(" name = ")
                stringBuffer.append(fileItem_l.getName())
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "write()")
            End If
            outputStream = ByteArrayOutputStream(streamUtil_l.get(inputStream_l, outputStream, New Int[16384]))
            Return outputStream.toByteArray()
        Finally
            streamUtil_l.close(outputStream)
            streamUtil_l.close(inputStream_l)
        End Try
        Return Null
    End Method
    

    Method write(fileItem_l:FileItem, file:AbFile)
        fileItem_l.write(AbFileNativeUtil_S.get(file))
    End Method
End Type

Type FileItemUtil_S
    Global jinst:FileItemUtil_S
    Field instance:FileItemUtil

    Function jc:FileItemUtil_S()
        If jinst = Null Then
            jinst = New FileItemUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileItemUtil.jinit_FileItemUtil()
    End Method
    

    Function getInstance:FileItemUtil()
        Return FileItemUtil_S.jc().instance
    End Function
End Type

