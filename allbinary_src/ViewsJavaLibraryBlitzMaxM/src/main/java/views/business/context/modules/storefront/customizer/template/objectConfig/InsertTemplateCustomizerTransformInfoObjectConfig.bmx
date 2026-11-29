' Generated Code Do Not Modify
' package views.business.context.modules.storefront.customizer.template.objectConfig
' juses NoTemplateTransformInfoObjectConfig LogUtil TransformInfoInterface Exception Document LogConfigTypes LogConfigTypeFactory TransformInfosData NodeList TransformInfoObjectConfigData Node TransformInfoDomNodeView

Type InsertTemplateCustomizerTransformInfoObjectConfig Extends NoTemplateTransformInfoObjectConfig
    ' logUtil is the field of NoTemplateTransformInfoObjectConfig

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_InsertTemplateCustomizerTransformInfoObjectConfig:InsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_NoTemplateTransformInfoObjectConfig(transformInfoInterface_l)
        Self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
        Return Self
    End Method
    

    Method jinit_InsertTemplateCustomizerTransformInfoObjectConfig:InsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, document_l:Document)
        Self.jinit_NoTemplateTransformInfoObjectConfig(transformInfoInterface_l, document_l)
        Self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method jinit_InsertTemplateCustomizerTransformInfoObjectConfig:InsertTemplateCustomizerTransformInfoObjectConfig(transformInfoInterface_l:TransformInfoInterface, name:String, type_:String)
        Self.jinit_NoTemplateTransformInfoObjectConfig(transformInfoInterface_l, name, type_)
        Self.jfields_InsertTemplateCustomizerTransformInfoObjectConfig()
        Self.setDocument(Self.generate(Self.toXmlDoc()))
        Return Self
    End Method
    

    Method set(aParentViewName:String)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Setting: " + aParentViewName, Self, "set()")
        End If
        Local document_l:Document = Self.toXmlDoc()
        Local parentComponentsNodeList:NodeList = document_l.getElementsByTagName(TransformInfosData_S.getInstance().NAME)
        If (parentComponentsNodeList <> Null) And (parentComponentsNodeList.getLength() > 0) Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Replacing", Self, "set()")
            End If
            Local componentNode:Node = parentComponentsNodeList.item(0).getChildNodes().item(0)
            If componentNode <> Null Then
                document_l.removeChild(componentNode)
            End If
            parentComponentsNodeList.item(0).appendChild(New TransformInfoDomNodeView.jinit_TransformInfoDomNodeView(aParentViewName).toXmlNode(document_l))
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Setting", Self, "set()")
            End If
            Local objectConfigNode:Node = document_l.getElementsByTagName(TransformInfoObjectConfigData_S.getInstance().NAME).item(0)
            Local parentComponentsNode:Node = document_l.createElement(TransformInfosData_S.getInstance().NAME)
            objectConfigNode.appendChild(parentComponentsNode)
            Local transformInfoDomNodeView_l:TransformInfoDomNodeView = New TransformInfoDomNodeView.jinit_TransformInfoDomNodeView(aParentViewName)
            parentComponentsNode.appendChild(transformInfoDomNodeView_l.toXmlNode(document_l))
        End If
    End Method
End Type

Type InsertTemplateCustomizerTransformInfoObjectConfig_S
    Global jinst:InsertTemplateCustomizerTransformInfoObjectConfig_S

    Function jc:InsertTemplateCustomizerTransformInfoObjectConfig_S()
        If jinst = Null Then
            jinst = New InsertTemplateCustomizerTransformInfoObjectConfig_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

