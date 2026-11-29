' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses LogUtil AbFileUpload AbFileItemFactory FileItemIterator ArrayList JList FileItemStream HttpFileUploadUtil AbFileItem FileItemUtil LogConfigTypes LogConfigTypeFactory CommonStrings Exception HttpServletRequest

Type AbFileUploadFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbFileUploadFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_AbFileUploadFactory:AbFileUploadFactory()
        Self.jfields_AbFileUploadFactory()
        Return Self
    End Method
    

    Method getFileItemStreamList:JList(httpServletRequest_l:HttpServletRequest)
        Try
            Local fileUpload:AbFileUpload = New AbFileUpload.jinit_AbFileUpload(New AbFileItemFactory.jinit_AbFileItemFactory())
            Local iterator:FileItemIterator = fileUpload.getItemIterator(httpServletRequest_l)
            Local items:JList = New ArrayList.jinit_ArrayList()
            #jl1
            While iterator.hasNext()
                Local fileItemStream_l:FileItemStream = iterator.next_()
                HttpFileUploadUtil_S.log(fileItemStream_l)
                Local fileItem:AbFileItem = New AbFileItem.jinit_AbFileItem(fileItemStream_l.getName(), fileItemStream_l.getFieldName(), FileItemUtil_S.getInstance().getBytes(fileItemStream_l))
                items.add(fileItem)
            Wend
            Return items
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "get()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
    

    Method getFileItemList:JList(httpServletRequest_l:HttpServletRequest)
        Try
            Local abFileUpload_l:AbFileUpload = New AbFileUpload.jinit_AbFileUpload(New AbFileItemFactory.jinit_AbFileItemFactory())
            Return abFileUpload_l.parseRequest(httpServletRequest_l)
        Catch e:Exception
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().HTTPERROR) Then
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "get()", e)
            End If
            Throw e
        End Try
        Return Null
    End Method
End Type

Type AbFileUploadFactory_S
    Global jinst:AbFileUploadFactory_S
    Field instance:AbFileUploadFactory

    Function jc:AbFileUploadFactory_S()
        If jinst = Null Then
            jinst = New AbFileUploadFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AbFileUploadFactory.jinit_AbFileUploadFactory()
    End Method
    

    Function getInstance:AbFileUploadFactory()
        Return AbFileUploadFactory_S.jc().instance
    End Function
End Type

