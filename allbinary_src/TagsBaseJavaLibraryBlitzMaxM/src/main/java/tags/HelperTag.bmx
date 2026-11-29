' Generated Code Do Not Modify
' package tags
' juses PropertiesTag LogUtil TagHelperFactoryInterface LogConfigTypes LogConfigTypeFactory Exception

Type HelperTag Extends PropertiesTag
    ' logUtil is the field of PropertiesTag
    Field tagHelperFactoryInterface_HelperTag_t:TagHelperFactoryInterface
    Field anyType_HelperTag:Object

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HelperTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HelperTag:HelperTag(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.jinit_PropertiesTag()
        Self.jfields_HelperTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.tagHelperFactoryInterface_HelperTag_t = tagHelperFactoryInterface_l
        Return Self
    End Method
    

    Method setHelper()
        If Self.anyType_HelperTag = Null Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
                Self.logUtil_t.putF("Creating TagHelper with: ~n" + Self.getPropertiesHashMap().toString(), Self, "doStartTag")
            End If
            Self.anyType_HelperTag = Self.tagHelperFactoryInterface_HelperTag_t.getInstance(Self.getPropertiesHashMap(), Self.pageContext)
        End If
    End Method
    

    Method getHelper:Object()
        Return Self.anyType_HelperTag
    End Method
    

    Method doEndTag:Int()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("Tag Ended", Self, "doEndTag")
        End If
        Self.anyType_HelperTag = Null
        Return Super.doEndTag()
    End Method
End Type

Type HelperTag_S
    Global jinst:HelperTag_S

    Function jc:HelperTag_S()
        If jinst = Null Then
            jinst = New HelperTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

