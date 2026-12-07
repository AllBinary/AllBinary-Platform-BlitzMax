' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses LogUtil TransformInfoInterface LogConfigTypes LogConfigTypeFactory TransformInfoData NamedNodeMap Attr NodeList StringMaker TransformInfo DomSearchHelper Node DomNodeHelper Exception

Type TransformInfoDomNode Extends JObject
    Field logUtil_t:LogUtil
    Field transformInfoInterface_TransformInfoDomNode_t:TransformInfoInterface
    Field mappedName_TransformInfoDomNode:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoDomNode()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoDomNode:TransformInfoDomNode(node_l:Node)
        Self.jfields_TransformInfoDomNode()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Constructing TransformInfo From TransformInfoDomNode: " + JR.str(node_l.getNodeName()), Self, "TransformInfoDomNode(Node node)")
        End If
        Local transformInfoData_l:TransformInfoData = TransformInfoData_S.getInstance()
        Local attributes:NamedNodeMap = node_l.getAttributes()
        Local attrNode:Attr = Attr(attributes.getNamedItem(transformInfoData_l.NAME))
        Local name:String = attrNode.getValue()
        Local nodeList_l:NodeList = node_l.getChildNodes()
        If nodeList_l.getLength() > 1 Then
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Constructing Complete TransformInfo Node For: ")
                stringBuffer.append(name)
                stringBuffer.append(" with ")
                stringBuffer.appendint(Int(nodeList_l.getLength()))
                stringBuffer.append(" children")
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "TransformInfoObjectConfigComponent(Node node)")
            End If
            Local objectFileNameNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.OBJECTFILENAME, nodeList_l)
            Local objectFileName:String = DomNodeHelper_S.getTextNodeValue(objectFileNameNode)
            Local objectConfigFileNameNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.OBJECTCONFIGFILENAME, nodeList_l)
            Local objectConfigFileName:String = DomNodeHelper_S.getTextNodeValue(objectConfigFileNameNode)
            Local templateFileNameNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.TEMPLATEFILENAME, nodeList_l)
            Local templateFileName:String = DomNodeHelper_S.getTextNodeValue(templateFileNameNode)
            Local dataFileNameNode:Node = DomSearchHelper_S.getNode(transformInfoData_l.DATAFILENAME, nodeList_l)
            Local dataFileName:String = DomNodeHelper_S.getTextNodeValue(dataFileNameNode)
            Self.transformInfoInterface_TransformInfoDomNode_t = jcast_TransformInfoDomNode_transforminfointerface(New TransformInfo.jinit_TransformInfo(name, objectFileName, objectConfigFileName, templateFileName, dataFileName))
        Else
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Constructing Partial TransformInfo Node For: ")
                stringBuffer.append(name)
                stringBuffer.append(" with ")
                stringBuffer.appendint(Int(nodeList_l.getLength()))
                stringBuffer.append(" children")
                Self.logUtil_t.putF(stringBuffer.toString(), Self, "TransformInfoObjectConfigComponent(Node node)")
            End If
            Self.transformInfoInterface_TransformInfoDomNode_t = jcast_TransformInfoDomNode_transforminfointerface(New TransformInfo.jinit_TransformInfo(name))
        End If
        Local templateAttrNode:Attr = Attr(attributes.getNamedItem(transformInfoData_l.MAPPED))
        If templateAttrNode <> Null Then
            Self.mappedName_TransformInfoDomNode = templateAttrNode.getValue()
        Else
            Self.mappedName_TransformInfoDomNode = Self.getTransformInfoInterface().getName()
        End If
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNode:TransformInfoDomNode(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_TransformInfoDomNode()
        Self.transformInfoInterface_TransformInfoDomNode_t = transformInfoInterface_l
        Self.mappedName_TransformInfoDomNode = transformInfoInterface_l.getName()
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNode:TransformInfoDomNode(transformInfoInterface_l:TransformInfoInterface, mappedName:String)
        Self.jfields_TransformInfoDomNode()
        Self.transformInfoInterface_TransformInfoDomNode_t = transformInfoInterface_l
        Self.mappedName_TransformInfoDomNode = mappedName
        Return Self
    End Method
    

    Method jinit_TransformInfoDomNode:TransformInfoDomNode(name:String, mappedName:String)
        Self.jfields_TransformInfoDomNode()
        Self.transformInfoInterface_TransformInfoDomNode_t = New TransformInfo.jinit_TransformInfo(name)
        Self.mappedName_TransformInfoDomNode = mappedName
        Return Self
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_TransformInfoDomNode_t
    End Method
    

    Method getMappedName:String()
        Return Self.mappedName_TransformInfoDomNode
    End Method
    

    Method getReplaceKey:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append("<transform:component name=~q")
        stringBuffer.append("body")
        stringBuffer.append("~q/>")
        Local key:String = stringBuffer.toString()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Component Key: " + key, Self, "getReplaceKey()")
        End If
        Return key
    End Method
End Type

Type TransformInfoDomNode_S
    Global jinst:TransformInfoDomNode_S

    Function jc:TransformInfoDomNode_S()
        If jinst = Null Then
            jinst = New TransformInfoDomNode_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

Function jcast_TransformInfoDomNode_transforminfointerface:TransformInfoInterface(o:Object)
    Return TransformInfoInterface(o)
End Function

