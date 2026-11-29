' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses FileItem LogUtil CommonStrings IOException InputStream UnsupportedEncodingException FileItemUtil LogConfigTypes LogConfigTypeFactory StringUtil Exception File AbFile ForcedLogUtil StringValidationUtil OutputStream RuntimeException FileItemHeaders

Type AbFileItem Extends JObject Implements FileItem
    Field logUtil_t:LogUtil
    Field commonStrings_AbFileItem_t:CommonStrings
    Field name_AbFileItem:String
    Field fieldName_AbFileItem:String
    Field byteArray_AbFileItem:Int[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbFileItem()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_AbFileItem_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AbFileItem:AbFileItem(name:String, fieldName:String, byteArray:Int[])
        Self.jfields_AbFileItem()
        Self.name_AbFileItem = name
        Self.fieldName_AbFileItem = fieldName
        Self.byteArray_AbFileItem = byteArray
        Return Self
    End Method
    

    Method getInputStream:InputStream()
        Throw New IOException.jinit_IOException(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
    

    Method getContentType:String()
        Return ""
    End Method
    

    Method getName:String()
        Return Self.name_AbFileItem
    End Method
    

    Method isInMemory:Int()
        Return True
    End Method
    

    Method getSize:Long()
        Return Long(Self.byteArray_AbFileItem.Length)
    End Method
    

    Method get:Int[]()
        Return Self.byteArray_AbFileItem
    End Method
    

    Method getString:String(encoding:String)
        Return JR.newString(Self.byteArray_AbFileItem, encoding)
    End Method
    

    Method getString:String()
        Try
            Return FileItemUtil_S.getInstance().getString(Self.byteArray_AbFileItem)
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPERROR) Then
                Self.logUtil_t.put(Self.commonStrings_AbFileItem_t.EXCEPTION, Self, "getString", e)
            End If
            Return StringUtil_S.getInstance().EMPTY_STRING
        End Try
        Return ""
    End Method
    

    Method write(file_l:File)
        Throw New Exception.jinit_Exception(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
    

    Method write(file_l:AbFile)
        Throw New Exception.jinit_Exception(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
    

    Method delete_()
        ForcedLogUtil_S.log(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED, "delete()")
    End Method
    

    Method getFieldName:String()
        Return Self.fieldName_AbFileItem
    End Method
    

    Method setFieldName(name:String)
        Self.fieldName_AbFileItem = name
    End Method
    

    Method isFormField:Int()
        If StringValidationUtil_S.getInstance().isEmpty(Self.fieldName_AbFileItem) Then
            Return False
        Else
            Return True
        End If
        Return False
    End Method
    

    Method setFormField(state:Int)
    End Method
    

    Method getOutputStream:OutputStream()
        Throw New IOException.jinit_IOException(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
    

    Method getHeaders:FileItemHeaders()
        Throw New RuntimeException.jinit_RuntimeException(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
    

    Method setHeaders(fih:FileItemHeaders)
        Throw New RuntimeException.jinit_RuntimeException(Self.commonStrings_AbFileItem_t.NOT_IMPLEMENTED)
    End Method
End Type

Type AbFileItem_S
    Global jinst:AbFileItem_S

    Function jc:AbFileItem_S()
        If jinst = Null Then
            jinst = New AbFileItem_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

