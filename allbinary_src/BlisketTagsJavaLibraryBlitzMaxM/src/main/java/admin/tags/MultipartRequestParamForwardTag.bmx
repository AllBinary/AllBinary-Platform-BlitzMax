' Generated Code Do Not Modify
' package admin.tags
' juses CustomTagSupport BasicArrayList HelperTag ParentInventoryTagHelper StdUtil HashMap AbTagData MultipartRequestParamForwardHelper Tag AbResponseHandler LicensingException Exception JspTagException

Type MultipartRequestParamForwardTag Extends CustomTagSupport
    Field page_MultipartRequestParamForwardTag:String
    Field command_MultipartRequestParamForwardTag:String
    Field paramVector_MultipartRequestParamForwardTag:BasicArrayList

    Method jinit_MultipartRequestParamForwardTag:MultipartRequestParamForwardTag()
        Self.jinit_CustomTagSupport()
        Return Self
    End Method
    

    Method setPage(page:String)
        Self.page_MultipartRequestParamForwardTag = page
    End Method
    

    Method setCommand(command:String)
        Self.command_MultipartRequestParamForwardTag = command
    End Method
    

    Method setParamVector(paramVector:BasicArrayList)
        Self.paramVector_MultipartRequestParamForwardTag = paramVector
    End Method
    

    Method doStartTag:Int()
        Try
            Local parentTag:HelperTag = HelperTag(Self.getParent())
            ParentInventoryTagHelper_S.getInstance().isValid(Self, parentTag)
            Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
            hashMap_l.put(AbTagData_S.jc().PARENT, parentTag)
            Local multipartRequestParamForwardHelper_l:MultipartRequestParamForwardHelper = New MultipartRequestParamForwardHelper.jinit_MultipartRequestParamForwardHelper(parentTag, Self.page_MultipartRequestParamForwardTag, Self.command_MultipartRequestParamForwardTag, Self.paramVector_MultipartRequestParamForwardTag, Self.pageContext)
            multipartRequestParamForwardHelper_l.forward()
            Return Tag_S.jc().SKIP_BODY
        Catch e:LicensingException
            AbResponseHandler_S.sendJspTagLicensingRedirect(Self.pageContext, e)
            Return Tag_S.jc().SKIP_BODY
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return Tag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type MultipartRequestParamForwardTag_S
    Global jinst:MultipartRequestParamForwardTag_S

    Function jc:MultipartRequestParamForwardTag_S()
        If jinst = Null Then
            jinst = New MultipartRequestParamForwardTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

