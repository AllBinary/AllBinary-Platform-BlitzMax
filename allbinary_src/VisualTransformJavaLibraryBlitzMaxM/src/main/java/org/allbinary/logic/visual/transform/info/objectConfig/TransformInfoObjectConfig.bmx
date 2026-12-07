' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses TransformInfoObjectConfigInterface LogUtil CommonStrings TransformInfoInterface Document LogConfigTypes LogConfigTypeFactory StringMaker Exception DomSearchHelper OutputTypeData Node DomNodeHelper TransformInfoObjectConfigData Attr DomDocumentHelper NodeList NamedNodeMap TransformInfoData BasicArrayList BasicArrayListD TransformInfoDomNode TransformInfosData InputOutputTypeData XslData XmlDocumentHelper

Type TransformInfoObjectConfig Extends JObject Implements TransformInfoObjectConfigInterface
    Field logUtil_t:LogUtil
    Field commonStrings_TransformInfoObjectConfig_t:CommonStrings
    Field ownerTransformInfoInterface_TransformInfoObjectConfig:TransformInfoInterface
    Field document_TransformInfoObjectConfig_t:Document
    Field outputTypeName_TransformInfoObjectConfig:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfig()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_TransformInfoObjectConfig_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransformInfoObjectConfig:TransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_TransformInfoObjectConfig()
        Self.ownerTransformInfoInterface_TransformInfoObjectConfig = transformInfoInterface_l
        Self.createDocument()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("TransformInfo: ")
            If Self.ownerTransformInfoInterface_TransformInfoObjectConfig <> Null Then
                stringBuffer.append(Self.ownerTransformInfoInterface_TransformInfoObjectConfig.getName())
            Else
                stringBuffer.append("No Owner!?#@")
            End If
            stringBuffer.append("~nConstructed with document: ")
            stringBuffer.append(Self.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "Constructor(TransformInfoInterface)")
        End If
        Return Self
    End Method
    

    Method jinit_TransformInfoObjectConfig:TransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jfields_TransformInfoObjectConfig()
        Self.ownerTransformInfoInterface_TransformInfoObjectConfig = transformInfoInterface_l
        Self.document_TransformInfoObjectConfig_t = document_l
        Local node_l:Node = DomSearchHelper_S.getNodeNoThrow(OutputTypeData_S.getInstance().NAME, Self.getRootNode().getChildNodes())
        If node_l <> Null Then
            Self.setOutputTypeName(DomNodeHelper_S.getTextNodeValue(node_l))
        End If
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("TransformInfo: ")
            If Self.ownerTransformInfoInterface_TransformInfoObjectConfig <> Null Then
                stringBuffer.append(Self.ownerTransformInfoInterface_TransformInfoObjectConfig.getName())
            Else
                stringBuffer.append("No Owner!?#@")
            End If
            stringBuffer.append("~nConstructed with document: ")
            stringBuffer.append(Self.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "Constructor(TransformInfoInterface, Document)")
        End If
        Return Self
    End Method
    

    Method jinit_TransformInfoObjectConfig:TransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jfields_TransformInfoObjectConfig()
        Self.ownerTransformInfoInterface_TransformInfoObjectConfig = transformInfoInterface_l
        Self.createDocument()
        Local configNameAttr:Attr = Self.document_TransformInfoObjectConfig_t.createAttribute(TransformInfoObjectConfigData_S.getInstance().NAME)
        configNameAttr.setValue(name)
        Local objectConfigNode:Node = Self.document_TransformInfoObjectConfig_t.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
        objectConfigNode.appendChild(configNameAttr)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("TransformInfo: ")
            If Self.ownerTransformInfoInterface_TransformInfoObjectConfig <> Null Then
                stringBuffer.append(Self.ownerTransformInfoInterface_TransformInfoObjectConfig.getName())
            Else
                stringBuffer.append("No Owner!?#@")
            End If
            stringBuffer.append("~nConstructed with document: ")
            stringBuffer.append(Self.toString())
            Self.logUtil_t.putF(stringBuffer.toString(), Self, "Constructor(TransformInfoInterface, name, type)")
        End If
        Return Self
    End Method
    

    Method createDocument()
        Self.document_TransformInfoObjectConfig_t = DomDocumentHelper_S.create()
        Local objectConfigNode:Node = Self.document_TransformInfoObjectConfig_t.createElement(TransformInfoObjectConfigData_S.getInstance().NAME)
        Self.document_TransformInfoObjectConfig_t.appendChild(objectConfigNode)
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.ownerTransformInfoInterface_TransformInfoObjectConfig
    End Method
    

    Method toXmlDoc:Document()
        Return Self.document_TransformInfoObjectConfig_t
    End Method
    

    Method setDocument(document_l:Document)
        Self.document_TransformInfoObjectConfig_t = document_l
    End Method
    

    Method containsView:Int(transformInfoInterface_l:TransformInfoInterface)
        Local objectConfigNode:Node = Self.document_TransformInfoObjectConfig_t.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
        Local viewNodeList:NodeList = objectConfigNode.getChildNodes()
        Local numberOfViews:Int = viewNodeList.getLength()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < numberOfViews
            Local viewNode:Node = viewNodeList.item(index)
            Local viewAttributes:NamedNodeMap = viewNode.getAttributes()
            Local attrNode:Attr = Attr(viewAttributes.getNamedItem(TransformInfoData_S.getInstance().NAME))
            If (transformInfoInterface_l.getName()).Compare(attrNode.getValue()) = 0 Then
                Return True
            End If
                index :+ 1
            Wend
        End If
        Return False
    End Method
    

    Method getTemplateAttributes:NamedNodeMap()
        Local componentNode:Node = Self.document_TransformInfoObjectConfig_t.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
        Return componentNode.getAttributes()
    End Method
    

    Method getName:String()
        Local attrNode:Attr = Attr(Self.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData_S.getInstance().NAME))
        Return attrNode.getValue()
    End Method
    

    Method setName(name:String)
        Local attrNode:Attr = Attr(Self.getTemplateAttributes().getNamedItem(TransformInfoObjectConfigData_S.getInstance().NAME))
        attrNode.setValue(name)
    End Method
    

    Method getNodeVector:BasicArrayList(nodeName:String)
        Local componentsNodeList:NodeList = Self.document_TransformInfoObjectConfig_t.getElementsByTagName(nodeName)
        If (componentsNodeList <> Null) And (componentsNodeList.getLength() > 0) Then
            Local viewNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(TransformInfoData_S.getInstance().NAME, componentsNodeList.item(0).getChildNodes())
            Local numberOfViews:Int = viewNodeVector.size()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Number Of ")
                stringBuffer.append(nodeName)
                stringBuffer.append(" Nodes: ")
                stringBuffer.appendint(numberOfViews)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "getNodeVector(nodename)")
            End If
            Return viewNodeVector
        End If
        Return New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method getTransformDomNodes:BasicArrayList(nodeName:String)
        Local viewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local viewNodeVector:BasicArrayList = Self.getNodeVector(nodeName)
        Local size:Int = viewNodeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl2
            While index < size
            Local viewNode:Node = Node(viewNodeVector.get(index))
            viewVector.add(New TransformInfoDomNode.jinit_TransformInfoDomNode(viewNode))
                index :+ 1
            Wend
        End If
        Return viewVector
    End Method
    

    Method getTransforms:BasicArrayList(nodeName:String)
        Local viewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local viewNodeVector:BasicArrayList = Self.getNodeVector(nodeName)
        Local size:Int = viewNodeVector.size()
        If 1 Then
            Local index:Int = 0
            #jl3
            While index < size
            Local viewNode:Node = Node(viewNodeVector.get(index))
            viewVector.add(New TransformInfoDomNode.jinit_TransformInfoDomNode(viewNode).getTransformInfoInterface())
                index :+ 1
            Wend
        End If
        Return viewVector
    End Method
    

    Method getTransformsGroup:BasicArrayList(group_u:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Started: " + group_u, Self, "getTransformsGroup()")
        End If
        Local viewVector:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local GROUP_uGROUP:String = TransformInfosData_S.getInstance().GROUP
        Local componentsNodeList:NodeList = Self.document_TransformInfoObjectConfig_t.getElementsByTagName(GROUP_uGROUP)
        If (componentsNodeList <> Null) And (componentsNodeList.getLength() > 0) Then
            Local componentsNode:Node = componentsNodeList.item(0)
            Local length:Int = componentsNodeList.getLength()
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < length
                Local node_l:Node = componentsNodeList.item(index)
                Local attributes:NamedNodeMap = node_l.getAttributes()
                Local attrNode:Attr = Attr(attributes.getNamedItem(GROUP_uGROUP))
                Local value:String = attrNode.getValue()
                If (value).Compare(group_u) = 0 Then
                    componentsNode = node_l
                    Exit jl4
                End If
                    index :+ 1
                Wend
            End If
            Local viewNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(TransformInfoData_S.getInstance().NAME, componentsNode.getChildNodes())
            Local numberOfViews:Int = viewNodeVector.size()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Number Of Nodes: " + String(numberOfViews), Self, "getTransformsGroup()")
            End If
            Local size:Int = viewNodeVector.size()
            If 1 Then
                Local index:Int = 0
                #jl5
                While index < size
                Local viewNode:Node = Node(viewNodeVector.get(index))
                viewVector.add(New TransformInfoDomNode.jinit_TransformInfoDomNode(viewNode))
                    index :+ 1
                Wend
            End If
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                If componentsNodeList = Null Then
                    Self.logUtil_t.putF("Number Of Nodes: NULL", Self, "getTransformsGroup()")
                Else
                    Self.logUtil_t.putF("Number Of Nodes: 0", Self, "getTransformsGroup()")
                End If
            End If
        End If
        Return viewVector
    End Method
    

    Method getTransformDomNodes:BasicArrayList()
        Return Self.getTransformDomNodes(TransformInfosData_S.getInstance().GROUP)
    End Method
    

    Method getTransforms:BasicArrayList()
        Return Self.getTransforms(TransformInfosData_S.getInstance().NAME)
    End Method
    

    Method getGroupTransforms:BasicArrayList()
        Return Self.getTransforms(TransformInfosData_S.getInstance().GROUP)
    End Method
    

    Method getParentTransforms:BasicArrayList()
        Return Self.getTransforms(TransformInfoData_S.getInstance().PARENT)
    End Method
    

    Method getRootNode:Node()
        Return Self.document_TransformInfoObjectConfig_t.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
    End Method
    

    Method setOutputTypeName(outputTypeName:String)
        Self.outputTypeName_TransformInfoObjectConfig = outputTypeName
    End Method
    

    Method getOutputTypeName:String()
        Return Self.outputTypeName_TransformInfoObjectConfig
    End Method
    

    Method getInputOutputTypeName:String()
        Local node_l:Node = DomSearchHelper_S.getNode(InputOutputTypeData_S.getInstance().NAME, Self.getRootNode().getChildNodes())
        Return DomNodeHelper_S.getTextNodeValue(node_l)
    End Method
    

    Method getInputOutputTypeFile:String()
        Local node_l:Node = DomSearchHelper_S.getNode(InputOutputTypeData_S.getInstance().FILE, Self.getRootNode().getChildNodes())
        Return DomNodeHelper_S.getTextNodeValue(node_l)
    End Method
    

    Method getImportUriPath:String()
        Local node_l:Node = DomSearchHelper_S.getNode(XslData_S.getInstance().ROOT_IMPORT_URI, Self.getRootNode().getChildNodes())
        Return DomNodeHelper_S.getTextNodeValue(node_l)
    End Method
    

    Method toString:String()
        Try
            If Self.document_TransformInfoObjectConfig_t <> Null Then
                Return XmlDocumentHelper_S.toString(Self.document_TransformInfoObjectConfig_t)
            Else
                Return ""
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.putF("DOM Document error", Self, Self.commonStrings_TransformInfoObjectConfig_t.TOSTRING)
            End If
            Return ""
        End Try
        Return ""
    End Method
End Type

Type TransformInfoObjectConfig_S
    Global jinst:TransformInfoObjectConfig_S

    Function jc:TransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

