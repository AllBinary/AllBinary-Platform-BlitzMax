' Generated Code Do Not Modify
' package views.compound.objectConfig
' juses GenericStoreTransformInfoObjectConfig LogUtil AbeClientInformationInterface TransformInfoInterface Exception Document TransformInfoHttpInterface StringUtil TransformInfoData StringMaker CommonSeps RootTransformInfoData TransformFactory TransformInterface BasicArrayList LogConfigTypes LogConfigTypeFactory TransformInfoDomNode DocumentToNode Replace ByteArrayInputStream InputStream

Type CompoundContextTransformInfoObjectConfig Extends GenericStoreTransformInfoObjectConfig
    ' logUtil is the field of GenericStoreTransformInfoObjectConfig

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CompoundContextTransformInfoObjectConfig()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CompoundContextTransformInfoObjectConfig:CompoundContextTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l)
        Self.jfields_CompoundContextTransformInfoObjectConfig()
        Return Self
    End Method
    

    Method jinit_CompoundContextTransformInfoObjectConfig:CompoundContextTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l, document_l)
        Self.jfields_CompoundContextTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method jinit_CompoundContextTransformInfoObjectConfig:CompoundContextTransformInfoObjectConfig(abeClientInformation:AbeClientInformationInterface, transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jinit_GenericStoreTransformInfoObjectConfig(abeClientInformation, transformInfoInterface_l, name, type_)
        Self.jfields_CompoundContextTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method get:String()
        Local storeName:String = Self.getTransformInfoInterface().getStoreName()
        Local httpTransformInfoInterface:TransformInfoHttpInterface = TransformInfoHttpInterface(Self.getTransformInfoInterface())
        Local templateNameOverride:String = StringUtil_S.getInstance().getNonNull(String(httpTransformInfoInterface.getPropertiesHashMap().get(TransformInfoData_S.getInstance().PARTIAL)))
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(storeName)
        stringBuffer.append(templateNameOverride)
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(RootTransformInfoData_S.jc().NAME)
        Local rootComponentInterface:TransformInterface = TransformFactory_S.getInstance().getInstance(Self.abeClientInformation, stringBuffer.toString(), Self.getTransformInfoInterface())
        Local viewVector:BasicArrayList = Self.getTransformDomNodes()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Root View Called with: " + String(viewVector.size()), Self, "get(transformInfoInterface)")
        End If
        Local rootView:String = rootComponentInterface.view()
        Local startXMLHeader:String = "<xsl:text disable-output-escaping=~qyes~q ><![CDATA["
        Local endXMLHeader:String = "]]></xsl:text>"
        Local size:Int = viewVector.size()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < size
            Local objectConfigTransformInfoDomNode:TransformInfoDomNode = TransformInfoDomNode(viewVector.get(index))
            Local templateKey:String = objectConfigTransformInfoDomNode.getReplaceKey()
            Local componentInterface:TransformInterface = TransformFactory_S.getInstance().getInstance(Self.abeClientInformation, objectConfigTransformInfoDomNode.getTransformInfoInterface().getName(), Self.getTransformInfoInterface())
            Local replacementViewString:String = componentInterface.view()
            replacementViewString = DocumentToNode_S.convertDocumentToNodeString(replacementViewString)
            stringBuffer.delete_(0, stringBuffer.length())
            stringBuffer.append(startXMLHeader)
            stringBuffer.append(replacementViewString)
            stringBuffer.append(endXMLHeader)
            Local templateValue:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                stringBuffer.delete_(0, stringBuffer.length())
                stringBuffer.append("Replacing: ")
                stringBuffer.append(templateKey)
                stringBuffer.append(" with ")
                stringBuffer.append(templateValue)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "get()")
            End If
            Local replace_l:Replace = New Replace.jinit_Replace(templateKey, templateValue)
            rootView = replace_l.all(rootView)
                index :+ 1
            Wend
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("End: Result of a compound view: " + rootView, Self, "get()")
        End If
        Return rootView
    End Method
    

    Method createInputStream:InputStream()
        Local completeTemplateViewBytes:Int[] = JR.string_getBytes(Self.get())
        Local bais:ByteArrayInputStream = New ByteArrayInputStream.jinit_ByteArrayInputStream(completeTemplateViewBytes)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Template: " + JR.newString(completeTemplateViewBytes), Self, "createInputStream()")
        End If
        Return bais
    End Method
End Type

Type CompoundContextTransformInfoObjectConfig_S
    Global jinst:CompoundContextTransformInfoObjectConfig_S

    Function jc:CompoundContextTransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New CompoundContextTransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

