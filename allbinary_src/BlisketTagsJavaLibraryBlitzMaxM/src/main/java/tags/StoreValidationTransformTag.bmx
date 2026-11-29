' Generated Code Do Not Modify
' package tags
' juses ValidationTransformTag LogUtil StoreFrontData LogConfigTypes LogConfigTypeFactory AbResponseHandler Exception JspTagException

Type StoreValidationTransformTag Extends ValidationTransformTag
    ' logUtil is the field of ValidationTransformTag
    Field storeName_StoreValidationTransformTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_StoreValidationTransformTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_StoreValidationTransformTag:StoreValidationTransformTag()
        Self.jinit_ValidationTransformTag()
        Self.jfields_StoreValidationTransformTag()
        Return Self
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_StoreValidationTransformTag = value
        Self.getPropertiesHashMap().put(StoreFrontData_S.getInstance().NAME, Self.storeName_StoreValidationTransformTag)
    End Method
    

    Method doStartTag:Int()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Tag Start", Self, Self.tagStrings_t.DO_START_TAG)
            End If
            Return Super.doStartTag()
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return ValidationTransformTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type StoreValidationTransformTag_S
    Global jinst:StoreValidationTransformTag_S

    Function jc:StoreValidationTransformTag_S()
        If jinst = Null Then
            jinst = New StoreValidationTransformTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

