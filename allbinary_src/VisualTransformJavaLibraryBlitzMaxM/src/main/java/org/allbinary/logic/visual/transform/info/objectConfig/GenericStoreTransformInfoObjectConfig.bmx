' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses TransformInfoObjectConfig LogUtil AbeClientInformationInterface TransformInfoInterface Exception Document LogConfigTypes LogConfigTypeFactory StringMaker TransformInfoHttp XmlDocumentHelper HashMap TransformInfoObjectConfigData StoreFrontData TransformTemplateCustomizerUtil TransformInfoData StdUtil StringUtil CommonSeps RootTransformInfoData TransformTemplateFactory TransformTemplateInterface Replace DomDocumentHelper

Type GenericStoreTransformInfoObjectConfig Extends TransformInfoObjectConfig
    ' logUtil is the field of TransformInfoObjectConfig
    Field abeClientInformation:AbeClientInformationInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericStoreTransformInfoObjectConfig()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericStoreTransformInfoObjectConfig:GenericStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l)
        Self.jfields_GenericStoreTransformInfoObjectConfig()
        Self.abeClientInformation = abeClientInformation
        Return Self
    End Method
    

    Method jinit_GenericStoreTransformInfoObjectConfig:GenericStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l, document_l)
        Self.jfields_GenericStoreTransformInfoObjectConfig()
        Self.abeClientInformation = abeClientInformation
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method jinit_GenericStoreTransformInfoObjectConfig:GenericStoreTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jinit_TransformInfoObjectConfig(transformInfoInterface_l, name, type_)
        Self.jfields_GenericStoreTransformInfoObjectConfig()
        Self.abeClientInformation = abeClientInformation
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method generate:Document(objectConfigDocument:Document)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("TransformInfo: ")
            If Self.getTransformInfoInterface() <> Null Then
                stringBuffer.append(Self.getTransformInfoInterface().getName())
            Else
                stringBuffer.append("No Owner!?#@")
            End If
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "generate()")
        End If
        Local transformInfoHttpStoreInterface:TransformInfoHttp = TransformInfoHttp(Self.getTransformInfoInterface())
        Local objectConfigDocumentString:String = XmlDocumentHelper_S.toString(objectConfigDocument)
        Local replaceHashMap:HashMap = Self.createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
        Return Self.generate(objectConfigDocumentString, replaceHashMap)
    End Method
    

    Method createReplaceHashMap:HashMap(transformInfoHttpStoreInterface:TransformInfoHttp, objectConfigDocumentString:String)
        Local storeName:String = transformInfoHttpStoreInterface.getStoreName()
        Local hashMap_l:HashMap = Self.createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString)
        Local transformInfoObjectConfigData_l:TransformInfoObjectConfigData = TransformInfoObjectConfigData_S.getInstance()
        hashMap_l.put(transformInfoObjectConfigData_l.VARKEY + StoreFrontData_S.getInstance().NAME, storeName)
        Local pageName:String = TransformTemplateCustomizerUtil_S.getInstance().getPageNameHack(Self.getTransformInfoInterface().getName(), storeName)
        hashMap_l.put(transformInfoObjectConfigData_l.VARKEY + TransformInfoData_S.getInstance().PARTIAL, pageName)
        Return hashMap_l
    End Method
    

    Method createHashMap:HashMap(transformInfoHttpStoreInterface:TransformInfoHttp, objectConfigDocumentString:String)
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local storeName:String = transformInfoHttpStoreInterface.getStoreName()
        Local propertiesHashMap:HashMap = transformInfoHttpStoreInterface.getPropertiesHashMap()
        Local templateNameOverride:String = StringUtil_S.getInstance().getNonNull(String(propertiesHashMap.get(TransformInfoData_S.getInstance().PARTIAL)))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("TemplateNameOverride: " + templateNameOverride, Self, "generate()")
        End If
        Local templateNameStringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        templateNameStringBuffer.append(storeName)
        templateNameStringBuffer.append(templateNameOverride)
        templateNameStringBuffer.append(CommonSeps_S.getInstance().SPACE)
        templateNameStringBuffer.append(RootTransformInfoData_S.jc().NAME)
        Local templateNameKey:String = TransformInfoObjectConfigData_S.getInstance().VARKEY + TransformInfoData_S.getInstance().OWNER
        If JR.indexOf(objectConfigDocumentString, templateNameKey) <> -1 Then
            Local templateInterface:TransformTemplateInterface = TransformTemplateFactory_S.getInstance().getInstance(Self.abeClientInformation, templateNameStringBuffer.toString(), transformInfoHttpStoreInterface.getPropertiesHashMap(), transformInfoHttpStoreInterface.getPageContext())
            Local selectedTemplate:String = templateInterface.getName()
            hashMap_l.put(templateNameKey, selectedTemplate)
        End If
        Return hashMap_l
    End Method
    

    Method generate:Document(objectConfigDocumentString:String, hashMap_l:HashMap)
        Local replace_l:Replace = New Replace.jinit_Replace(hashMap_l)
        Local newObjectConfigDocument:Document = DomDocumentHelper_S.create(replace_l.all(objectConfigDocumentString))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Final ObjectConfig: " + XmlDocumentHelper_S.toString(newObjectConfigDocument), Self, "generate()")
        End If
        Return newObjectConfigDocument
    End Method
End Type

Type GenericStoreTransformInfoObjectConfig_S
    Global jinst:GenericStoreTransformInfoObjectConfig_S

    Function jc:GenericStoreTransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New GenericStoreTransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

