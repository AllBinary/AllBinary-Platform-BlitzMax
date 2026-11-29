' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses LogUtil NodeList TransformInfoData NamedNodeMap Attr LogConfigTypes LogConfigTypeFactory CommonLabels DomSearchHelper Node DomNodeHelper TransformInfoProperties Exception

Type TransformInfoPropertiesFactory Extends JObject
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoPropertiesFactory()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoPropertiesFactory:TransformInfoPropertiesFactory()
        Self.jfields_TransformInfoPropertiesFactory()
        Return Self
    End Method
    

    Method getInstance:TransformInfoProperties(node_l:Node)
        Local transformInfoChildNodeList:NodeList = node_l.getChildNodes()
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local attributes:NamedNodeMap = node_l.getAttributes()
        Local attrNode:Attr = Attr(attributes.getNamedItem(transformInfoData_l.NAME))
        Local name:String = attrNode.getValue()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF((CommonLabels_S.getInstance().NEXT_ + " View Name: ") + name, Self, "toTransformInfoPropertiesHashMap()")
        End If
        Local labelNode:Node = DomSearchHelper_S.getNodeNoThrow(transformInfoData_l.LABEL, transformInfoChildNodeList)
        Local label:String = DomNodeHelper_S.getTextNodesValue(labelNode)
        If label = Null Then
            label = name
        End If
        Local descriptionNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.DESCRIPTION, transformInfoChildNodeList)
        Local description:String = DomNodeHelper_S.getTextNodesValue(descriptionNode)
        Local objectFileNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.OBJECTFILENAME, transformInfoChildNodeList)
        Local objectFileName:String = DomNodeHelper_S.getTextNodeValue(objectFileNode)
        Local objectConfigFileNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.OBJECTCONFIGFILENAME, transformInfoChildNodeList)
        Local objectConfigFileName:String = DomNodeHelper_S.getTextNodeValue(objectConfigFileNode)
        Local templateFileNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.TEMPLATEFILENAME, transformInfoChildNodeList)
        Local templateFileName:String = DomNodeHelper_S.getTextNodeValue(templateFileNode)
        Local transformInfoProperties_l:TransformInfoProperties = New TransformInfoProperties.jinit_TransformInfoProperties(name, label, description, objectFileName, objectConfigFileName, templateFileName)
        Return transformInfoProperties_l
    End Method
End Type

Type TransformInfoPropertiesFactory_S
    Global jinst:TransformInfoPropertiesFactory_S
    Field instance:TransformInfoPropertiesFactory

    Function jc:TransformInfoPropertiesFactory_S()
        If jinst = Null Then
            jinst = New TransformInfoPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoPropertiesFactory.jinit_TransformInfoPropertiesFactory()
    End Method
    

    Function getInstance:TransformInfoPropertiesFactory()
        Return TransformInfoPropertiesFactory_S.jc().instance
    End Function
End Type

