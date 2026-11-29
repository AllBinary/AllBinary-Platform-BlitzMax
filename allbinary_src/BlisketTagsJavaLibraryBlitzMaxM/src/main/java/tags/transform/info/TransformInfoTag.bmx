' Generated Code Do Not Modify
' package tags.transform.info
' juses ModifyTag LogUtil TransformInfoRequestHelperFactory TagHelperFactoryInterface TransformInfoData StoreFrontData OutputTypeData LogConfigTypes LogConfigTypeFactory AbResponseHandler Exception JspTagException

Type TransformInfoTag Extends ModifyTag
    ' logUtil is the field of ModifyTag
    Field name_TransformInfoTag:String
    Field storeName_TransformInfoTag:String
    Field objectFile_TransformInfoTag:String
    Field anyType_TransformInfoTag:String
    Field objectConfigFile_TransformInfoTag:String
    Field objectConfig_TransformInfoTag:String
    Field templateFile_TransformInfoTag:String
    Field template_TransformInfoTag:String
    Field dataFile_TransformInfoTag:String
    Field data_TransformInfoTag:String
    Field type__TransformInfoTag:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoTag:TransformInfoTag()
        Self.jinit_ModifyTag(New TransformInfoRequestHelperFactory.jinit_TransformInfoRequestHelperFactory())
        Self.jfields_TransformInfoTag()
        Return Self
    End Method
    

    Method jinit_TransformInfoTag:TransformInfoTag(tagHelperFactoryInterface_l:TagHelperFactoryInterface)
        Self.jinit_ModifyTag(tagHelperFactoryInterface_l)
        Self.jfields_TransformInfoTag()
        Return Self
    End Method
    

    Method setName(value:String)
        Self.name_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().NAME, Self.name_TransformInfoTag)
    End Method
    

    Method setStoreName(value:String)
        Self.storeName_TransformInfoTag = value
        Self.getPropertiesHashMap().put(StoreFrontData_S.getInstance().NAME, Self.storeName_TransformInfoTag)
    End Method
    

    Method setObjectFile(value:String)
        Self.objectFile_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().OBJECTFILENAME, Self.objectFile_TransformInfoTag)
    End Method
    

    Method setObject(value:String)
        Self.anyType_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().OBJECT_, Self.anyType_TransformInfoTag)
    End Method
    

    Method setTemplateFile(value:String)
        Self.templateFile_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().TEMPLATEFILENAME, Self.templateFile_TransformInfoTag)
    End Method
    

    Method setTemplate(value:String)
        Self.template_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().TEMPLATE, Self.template_TransformInfoTag)
    End Method
    

    Method setDataFile(value:String)
        Self.dataFile_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().DATAFILENAME, Self.dataFile_TransformInfoTag)
    End Method
    

    Method setData(value:String)
        Self.data_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().DATA, Self.data_TransformInfoTag)
    End Method
    

    Method setObjectConfigFile(value:String)
        Self.objectConfigFile_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().OBJECTCONFIGFILENAME, Self.objectConfigFile_TransformInfoTag)
    End Method
    

    Method setObjectConfig(value:String)
        Self.objectConfig_TransformInfoTag = value
        Self.getPropertiesHashMap().put(TransformInfoData_S.getInstance().OBJECTCONFIG, Self.objectConfig_TransformInfoTag)
    End Method
    

    Method setType(value:String)
        Self.type__TransformInfoTag = value
        Self.getPropertiesHashMap().put(OutputTypeData_S.getInstance().NAME, Self.type__TransformInfoTag)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("TransformInfoTag type set: " + Self.type__TransformInfoTag, Self, "setType")
        End If
    End Method
    

    Method getName:String()
        Return Self.name_TransformInfoTag
    End Method
    

    Method getObjectFile:String()
        Return Self.objectFile_TransformInfoTag
    End Method
    

    Method doStartTag:Int()
        Try
            Return Super.doStartTag()
        Catch e:Exception
            AbResponseHandler_S.sendJspTagRedirect(Self.pageContext, e)
            Return ModifyTag_S.jc().SKIP_BODY
        End Try
        Return 0
    End Method
End Type

Type TransformInfoTag_S
    Global jinst:TransformInfoTag_S

    Function jc:TransformInfoTag_S()
        If jinst = Null Then
            jinst = New TransformInfoTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

