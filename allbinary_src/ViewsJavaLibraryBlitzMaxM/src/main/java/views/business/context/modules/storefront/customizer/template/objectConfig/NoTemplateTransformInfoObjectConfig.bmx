' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.template.objectConfig
' juses TransformInfoObjectConfig LogUtil TransformInfoInterface Exception Document XmlDocumentHelper LogConfigTypes LogConfigTypeFactory StdUtil HashMap TransformInfoObjectConfigData StoreFrontData TransformInfoData TransformTemplateCustomizerUtil Replace DomDocumentHelper

Type NoTemplateTransformInfoObjectConfig Extends TransformInfoObjectConfig
    ' logUtil is the field of TransformInfoObjectConfig

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoTemplateTransformInfoObjectConfig()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NoTemplateTransformInfoObjectConfig:NoTemplateTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l)
        Self.jfields_NoTemplateTransformInfoObjectConfig()
        Return Self
    End Method
    

    Method jinit_NoTemplateTransformInfoObjectConfig:NoTemplateTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l, document_l)
        Self.jfields_NoTemplateTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method jinit_NoTemplateTransformInfoObjectConfig:NoTemplateTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l, name, type_)
        Self.jfields_NoTemplateTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method generate:Document(objectConfigDocument:Document)
        Local docString:String = XmlDocumentHelper_S.toString(objectConfigDocument)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Initial ObjectConfig: " + docString, Self, "generate()")
        End If
        Local storeName:String = Self.getTransformInfoInterface().getStoreName()
        Local viewName:String = Self.getTransformInfoInterface().getName()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local VARKEY:String = TransformInfoObjectConfigData_S.getInstance().VARKEY
        hashMap_l.put(VARKEY + StoreFrontData_S.getInstance().NAME, storeName)
        hashMap_l.put(VARKEY + TransformInfoData_S.getInstance().OWNER, viewName)
        Local pageName:String = TransformTemplateCustomizerUtil_S.getInstance().getPageNameHack(Self.getTransformInfoInterface().getName(), Self.getTransformInfoInterface().getStoreName())
        hashMap_l.put(VARKEY + TransformInfoData_S.getInstance().PARTIAL, pageName)
        Local replace_l:Replace = New Replace.jinit_Replace(hashMap_l)
        Local newObjectConfigDocument:Document = DomDocumentHelper_S.create(replace_l.all(docString))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Final ObjectConfig: " + XmlDocumentHelper_S.toString(newObjectConfigDocument), Self, "generate()")
        End If
        Return newObjectConfigDocument
    End Method
End Type

Type NoTemplateTransformInfoObjectConfig_S
    Global jinst:NoTemplateTransformInfoObjectConfig_S

    Function jc:NoTemplateTransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New NoTemplateTransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

