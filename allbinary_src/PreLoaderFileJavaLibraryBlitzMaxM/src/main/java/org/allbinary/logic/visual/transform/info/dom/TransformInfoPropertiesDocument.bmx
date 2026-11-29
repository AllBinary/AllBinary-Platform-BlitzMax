' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.dom
' juses LogUtil Document AbFile DomDocumentFileHelper Exception StdUtil HashMap TransformInfosData Node NodeList DomSearchHelper TransformInfoData BasicArrayList LogConfigTypes LogConfigTypeFactory TransformInfoProperties TransformInfoPropertiesFactory CommonStrings

Type TransformInfoPropertiesDocument Extends JObject
    Field logUtil_t:LogUtil
    Field document_TransformInfoPropertiesDocument_t:Document

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoPropertiesDocument()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformInfoPropertiesDocument:TransformInfoPropertiesDocument(filePath:String)
        Self.jfields_TransformInfoPropertiesDocument()
        Local xmlFile:AbFile = AbFile_S.createAbFile(filePath)
        Self.document_TransformInfoPropertiesDocument_t = DomDocumentFileHelper_S.createDocument(xmlFile)
        Return Self
    End Method
    

    Method toTransformInfoPropertiesHashMap:HashMap()
        Try
            Local transformInfoPropertiesHashMap:HashMap = StdUtil_S.getInstance().createHashMap()
            Local transformInfosNode:Node = Self.document_TransformInfoPropertiesDocument_t.getElementsByTagName(TransformInfosData_S.getInstance().NAME).item(0)
            Local transformInfosChildNodeList:NodeList = transformInfosNode.getChildNodes()
            Local transformInfoNodeVector:BasicArrayList = DomSearchHelper_S.getAllNodes(TransformInfoData_S.getInstance().NAME, transformInfosChildNodeList)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("Size: " + String(transformInfoNodeVector.size()), Self, "toTransformInfoPropertiesHashMap()")
            End If
            Local size:Int = transformInfoNodeVector.size()
            Local node_l:Node
            Local transformInfoProperties_l:TransformInfoProperties
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < size
                node_l = Node(transformInfoNodeVector.get(index))
                transformInfoProperties_l = TransformInfoPropertiesFactory_S.getInstance().getInstance(node_l)
                transformInfoPropertiesHashMap.put(transformInfoProperties_l.getName(), transformInfoProperties_l)
                    index :+ 1
                Wend
            End If
            Return transformInfoPropertiesHashMap
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
                Self.logUtil_t.put(commonStrings_l.EXCEPTION, Self, "toTransformInfoPropertiesHashMap()", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
End Type

Type TransformInfoPropertiesDocument_S
    Global jinst:TransformInfoPropertiesDocument_S

    Function jc:TransformInfoPropertiesDocument_S()
        If jinst = Null Then
            jinst = New TransformInfoPropertiesDocument_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

